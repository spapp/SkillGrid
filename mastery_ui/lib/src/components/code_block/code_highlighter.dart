import 'package:flutter/painting.dart';

/// Colour classes a token can have.
enum CodeTokenKind { plain, comment, string, number, keyword, type, attribute, variable }

typedef CodeToken = ({CodeTokenKind kind, String text});

class _Lang {
  const _Lang({
    this.lineComments = const ['//'],
    this.blockComment = true,
    this.quotes = '"\'',
    this.tripleQuotes = false,
    this.keywords = const {},
    this.caseInsensitive = false,
    this.types = true,
    this.attributePrefixes = '@',
    this.variablePrefix = false,
    this.firstWordIsCommand = false,
    this.hashCommentNeedsSpace = false,
  });

  final List<String> lineComments;
  final bool blockComment;
  final String quotes;
  final bool tripleQuotes;
  final Set<String> keywords;
  final bool caseInsensitive;
  final bool types;
  final String attributePrefixes;
  final bool variablePrefix;
  final bool firstWordIsCommand;
  final bool hashCommentNeedsSpace;
}

/// A small reading-only tokenizer for lesson code: comments, strings, numbers, keywords, types and annotations.
class CodeHighlighter {
  const CodeHighlighter._();

  static const _cCommon = {
    'break', 'case', 'catch', 'class', 'const', 'continue', 'default', 'do', 'else', 'enum', 'extends', 'false', 'final',
    'finally', 'for', 'if', 'import', 'in', 'interface', 'new', 'null', 'private', 'protected', 'public', 'return', 'static',
    'super', 'switch', 'this', 'throw', 'true', 'try', 'void', 'while',
  };

  static final Map<String, _Lang> _langs = {
    'swift': const _Lang(attributePrefixes: '@#', keywords: {
      'actor', 'any', 'as', 'async', 'await', 'break', 'case', 'catch', 'class', 'continue', 'default', 'defer', 'deinit', 'do',
      'else', 'enum', 'extension', 'fallthrough', 'false', 'fileprivate', 'final', 'for', 'func', 'guard', 'if', 'import', 'in',
      'init', 'inout', 'internal', 'is', 'lazy', 'let', 'mutating', 'nil', 'open', 'override', 'private', 'protocol', 'public',
      'repeat', 'rethrows', 'return', 'self', 'Self', 'some', 'static', 'struct', 'subscript', 'super', 'switch', 'throw',
      'throws', 'true', 'try', 'typealias', 'var', 'weak', 'unowned', 'where', 'while',
    }),
    'kotlin': _Lang(keywords: {
      ..._cCommon, 'as', 'by', 'companion', 'data', 'fun', 'init', 'is', 'lateinit', 'object', 'open', 'override', 'package',
      'sealed', 'suspend', 'val', 'var', 'when', 'internal', 'inline', 'reified', 'typealias', 'it',
    }),
    'java': _Lang(keywords: {
      ..._cCommon, 'abstract', 'boolean', 'byte', 'char', 'double', 'float', 'implements', 'instanceof', 'int', 'long',
      'package', 'record', 'short', 'synchronized', 'throws', 'var', 'yield',
    }),
    'groovy': _Lang(keywords: {..._cCommon, 'def', 'as', 'it', 'package', 'implements'}),
    'csharp': _Lang(keywords: {
      ..._cCommon, 'abstract', 'as', 'async', 'await', 'bool', 'decimal', 'double', 'foreach', 'get', 'int', 'is', 'namespace',
      'object', 'out', 'override', 'readonly', 'record', 'ref', 'set', 'string', 'struct', 'using', 'var', 'virtual',
    }),
    'dart': _Lang(keywords: {
      ..._cCommon, 'abstract', 'as', 'async', 'await', 'base', 'dynamic', 'factory', 'get', 'implements', 'is', 'late', 'library',
      'mixin', 'on', 'part', 'required', 'sealed', 'set', 'var', 'with', 'yield',
    }),
    'javascript': _Lang(quotes: '"\'`', keywords: {
      ..._cCommon, 'async', 'await', 'delete', 'export', 'from', 'function', 'instanceof', 'let', 'of', 'typeof', 'undefined',
      'var', 'yield', 'type', 'as', 'implements', 'readonly', 'number', 'string', 'boolean',
    }),
    'c': _Lang(attributePrefixes: '#', keywords: {
      ..._cCommon, 'auto', 'bool', 'char', 'double', 'float', 'int', 'long', 'nullptr', 'sizeof', 'struct', 'typedef', 'union',
      'unsigned', 'signed', 'NULL', 'namespace', 'using', 'template', 'typename', 'std', 'virtual', 'override', 'delete',
      'constexpr', 'inline', 'size_t',
    }),
    'php': _Lang(lineComments: const ['//', '#'], variablePrefix: true, keywords: {
      ..._cCommon, 'as', 'echo', 'fn', 'foreach', 'function', 'namespace', 'use', 'array', 'match',
    }),
    'python': const _Lang(lineComments: ['#'], blockComment: false, tripleQuotes: true, keywords: {
      'and', 'as', 'assert', 'async', 'await', 'break', 'class', 'continue', 'def', 'del', 'elif', 'else', 'except', 'False',
      'finally', 'for', 'from', 'global', 'if', 'import', 'in', 'is', 'lambda', 'None', 'nonlocal', 'not', 'or', 'pass',
      'raise', 'return', 'True', 'try', 'while', 'with', 'yield', 'self', 'match', 'case',
    }),
    'sql': const _Lang(lineComments: ['--'], quotes: '\'', caseInsensitive: true, types: false, attributePrefixes: '', keywords: {
      'select', 'from', 'where', 'and', 'or', 'not', 'insert', 'into', 'values', 'update', 'set', 'delete', 'create', 'table',
      'index', 'view', 'drop', 'alter', 'add', 'primary', 'key', 'foreign', 'references', 'join', 'left', 'right', 'inner',
      'outer', 'full', 'on', 'group', 'by', 'order', 'having', 'limit', 'offset', 'as', 'distinct', 'null', 'is', 'in',
      'between', 'like', 'ilike', 'exists', 'case', 'when', 'then', 'else', 'end', 'union', 'all', 'with', 'returning',
      'default', 'unique', 'check', 'constraint', 'begin', 'commit', 'rollback', 'transaction', 'over', 'partition', 'asc',
      'desc', 'count', 'sum', 'avg', 'min', 'max', 'coalesce', 'int', 'integer', 'bigint', 'serial', 'text', 'varchar',
      'boolean', 'numeric', 'timestamp', 'date', 'true', 'false', 'cascade', 'explain', 'analyze', 'grant', 'revoke', 'if',
    }),
    'sh': const _Lang(lineComments: ['#'], blockComment: false, types: false, attributePrefixes: '', variablePrefix: true,
        firstWordIsCommand: true, hashCommentNeedsSpace: true, keywords: {
      'if', 'then', 'else', 'elif', 'fi', 'for', 'while', 'until', 'do', 'done', 'case', 'esac', 'in', 'function', 'return',
      'export', 'local', 'sudo',
    }),
    'yaml': const _Lang(lineComments: ['#'], blockComment: false, types: false, attributePrefixes: '', hashCommentNeedsSpace: true,
        keywords: {'true', 'false', 'null', 'yes', 'no'}),
    'json': const _Lang(lineComments: [], blockComment: false, quotes: '"', types: false, attributePrefixes: '',
        keywords: {'true', 'false', 'null'}),
  };

  static const _aliases = {
    'bash': 'sh', 'shell': 'sh', 'zsh': 'sh', 'console': 'sh', 'dockerfile': 'sh',
    'js': 'javascript', 'ts': 'javascript', 'typescript': 'javascript', 'jsx': 'javascript', 'tsx': 'javascript',
    'cpp': 'c', 'c++': 'c', 'cs': 'csharp', 'kt': 'kotlin', 'py': 'python', 'yml': 'yaml', 'gradle': 'groovy',
  };

  static final _word = RegExp(r'[A-Za-z0-9_]');
  static final _digit = RegExp(r'[0-9]');
  static final _identStart = RegExp(r'[A-Za-z_]');
  static final _letter = RegExp(r'[A-Za-z]');
  static final _upper = RegExp(r'[A-Z]');
  static final _yamlKeyPrefix = RegExp(r'^\s*(- )?$');

  static _Lang? _langFor(String language) {
    final key = language.trim().toLowerCase();
    return _langs[_aliases[key] ?? key];
  }

  /// Whether [language] gets colours; `text`, `output` and unknown languages stay plain.
  static bool supports(String language) => _langFor(language) != null;

  static List<CodeToken> tokenize(String code, String language) {
    final lang = _langFor(language);
    if (lang == null) return [(kind: CodeTokenKind.plain, text: code)];

    final tokens = <CodeToken>[];
    final plain = StringBuffer();
    var i = 0;
    var lineStart = true;

    void flush() {
      if (plain.isNotEmpty) {
        tokens.add((kind: CodeTokenKind.plain, text: plain.toString()));
        plain.clear();
      }
    }

    void emit(CodeTokenKind kind, int end) {
      flush();
      tokens.add((kind: kind, text: code.substring(i, end)));
      i = end;
    }

    bool isWord(String c) => _word.hasMatch(c);
    bool startsAt(String s) => code.startsWith(s, i);
    int lineEnd(int from) {
      final n = code.indexOf('\n', from);
      return n < 0 ? code.length : n;
    }

    while (i < code.length) {
      final c = code[i];
      if (c == '\n') {
        plain.write(c);
        i++;
        lineStart = true;
        continue;
      }
      if (c == ' ' || c == '\t') {
        plain.write(c);
        i++;
        continue;
      }
      final atLineStart = lineStart;
      lineStart = false;

      final lc = lang.lineComments.where(startsAt).firstOrNull;
      if (lc != null && (!lang.hashCommentNeedsSpace || lc != '#' || i == 0 || ' \t\n'.contains(code[i - 1]))) {
        emit(CodeTokenKind.comment, lineEnd(i));
        continue;
      }
      if (lang.blockComment && startsAt('/*')) {
        final end = code.indexOf('*/', i + 2);
        emit(CodeTokenKind.comment, end < 0 ? code.length : end + 2);
        continue;
      }
      if (lang.quotes.contains(c)) {
        if (lang.tripleQuotes && startsAt(c * 3)) {
          final end = code.indexOf(c * 3, i + 3);
          emit(CodeTokenKind.string, end < 0 ? code.length : end + 3);
          continue;
        }
        var j = i + 1;
        final multiline = c == '`';
        while (j < code.length && code[j] != c && (multiline || code[j] != '\n')) {
          if (code[j] == '\\') j++;
          j++;
        }
        emit(CodeTokenKind.string, j >= code.length ? code.length : (code[j] == c ? j + 1 : j));
        continue;
      }
      if (lang.variablePrefix && c == r'$' && i + 1 < code.length && RegExp(r'[A-Za-z_{(0-9?@#]').hasMatch(code[i + 1])) {
        var j = i + 1;
        if (code[j] == '{') {
          final close = code.indexOf('}', j);
          j = close < 0 ? lineEnd(j) : close + 1;
        } else if (code[j] == '(') {
          j++;
        } else {
          while (j < code.length && isWord(code[j])) {
            j++;
          }
          if (j == i + 1) j++;
        }
        emit(CodeTokenKind.variable, j);
        continue;
      }
      if (lang.attributePrefixes.contains(c) && i + 1 < code.length && _letter.hasMatch(code[i + 1])) {
        var j = i + 1;
        while (j < code.length && isWord(code[j])) {
          j++;
        }
        emit(CodeTokenKind.attribute, j);
        continue;
      }
      if (_digit.hasMatch(c) && (i == 0 || !isWord(code[i - 1]))) {
        var j = i;
        while (j < code.length &&
            (isWord(code[j]) || (code[j] == '.' && j + 1 < code.length && _digit.hasMatch(code[j + 1])))) {
          j++;
        }
        emit(CodeTokenKind.number, j);
        continue;
      }
      if (_identStart.hasMatch(c)) {
        var j = i;
        final yaml = identical(lang, _langs['yaml']);
        while (j < code.length && (isWord(code[j]) || ((lang.firstWordIsCommand || yaml) && code[j] == '-'))) {
          j++;
        }
        final word = code.substring(i, j);
        final key = lang.caseInsensitive ? word.toLowerCase() : word;
        if (lang.keywords.contains(key)) {
          emit(CodeTokenKind.keyword, j);
        } else if (lang.variablePrefix && lang.firstWordIsCommand && atLineStart && code.startsWith('=', j)) {
          emit(CodeTokenKind.variable, j);
        } else if (lang.firstWordIsCommand && atLineStart) {
          emit(CodeTokenKind.type, j);
        } else if (lang.types && _upper.hasMatch(word[0])) {
          emit(CodeTokenKind.type, j);
        } else if (yaml && code.startsWith(':', j) && _yamlKeyPrefix.hasMatch(code.substring(code.lastIndexOf('\n', i) + 1, i))) {
          emit(CodeTokenKind.keyword, j);
        } else {
          plain.write(word);
          i = j;
        }
        continue;
      }
      if (lang.firstWordIsCommand && c == '-' && (i == 0 || ' \t'.contains(code[i - 1]))) {
        var j = i;
        while (j < code.length && (isWord(code[j]) || code[j] == '-')) {
          j++;
        }
        if (j > i + 1) {
          emit(CodeTokenKind.attribute, j);
          continue;
        }
      }
      plain.write(c);
      i++;
    }
    flush();
    return tokens;
  }

  static Color colorFor(CodeTokenKind kind, {required bool dark, required Color plain}) => switch (kind) {
        CodeTokenKind.plain => plain,
        CodeTokenKind.comment => dark ? const Color(0xFF8B949E) : const Color(0xFF6A737D),
        CodeTokenKind.string => dark ? const Color(0xFFA5D6FF) : const Color(0xFF0A6B2E),
        CodeTokenKind.number => dark ? const Color(0xFF79C0FF) : const Color(0xFF005CC5),
        CodeTokenKind.keyword => dark ? const Color(0xFFFF7B72) : const Color(0xFFC2185B),
        CodeTokenKind.type => dark ? const Color(0xFFD2A8FF) : const Color(0xFF6F42C1),
        CodeTokenKind.attribute => dark ? const Color(0xFFFFA657) : const Color(0xFFB35900),
        CodeTokenKind.variable => dark ? const Color(0xFFFFA657) : const Color(0xFFB35900),
      };

  /// Coloured spans for [code]; comments are italic.
  static TextSpan span(String code, String language, {required bool dark, required TextStyle base}) {
    final plainColor = base.color ?? const Color(0xFF000000);
    return TextSpan(style: base, children: [
      for (final t in tokenize(code, language))
        TextSpan(
          text: t.text,
          style: t.kind == CodeTokenKind.plain
              ? null
              : TextStyle(
                  color: colorFor(t.kind, dark: dark, plain: plainColor),
                  fontStyle: t.kind == CodeTokenKind.comment ? FontStyle.italic : null),
        ),
    ]);
  }
}
