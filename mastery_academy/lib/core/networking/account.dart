import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../data/preferences.dart';
import '../data/progress_store.dart';
import '../models/progress.dart';
import 'api_client.dart';
import 'api_error.dart';

class UserAccount {
  const UserAccount(this.id, this.email, this.displayName);
  final String id;
  final String email;
  final String displayName;

  factory UserAccount.fromJson(Map<String, dynamic> j) =>
      UserAccount(j['id'] as String, j['email'] as String, j['displayName'] as String? ?? '');
}

sealed class SyncState {
  const SyncState();
}

class SyncIdle extends SyncState {
  const SyncIdle();
}

class Syncing extends SyncState {
  const Syncing();
}

class Synced extends SyncState {
  const Synced(this.at);
  final DateTime at;
}

class SyncFailed extends SyncState {
  const SyncFailed(this.message);
  final String message;
}

class AccountState {
  const AccountState({this.user, this.sync = const SyncIdle(), this.working = false, this.error});

  final UserAccount? user;
  final SyncState sync;
  final bool working;
  final String? error;

  bool get isSignedIn => user != null;

  AccountState copyWith({UserAccount? user, bool clearUser = false, SyncState? sync, bool? working, String? error, bool clearError = false}) =>
      AccountState(
        user: clearUser ? null : (user ?? this.user),
        sync: sync ?? this.sync,
        working: working ?? this.working,
        error: clearError ? null : (error ?? this.error),
      );
}

final tokenStoreProvider = Provider<TokenStore>((ref) => SecureTokenStore());

final apiClientProvider = Provider<ApiClient>((ref) {
  final prefs = ref.watch(sharedPreferencesProvider);
  return ApiClient(
    tokens: ref.watch(tokenStoreProvider),
    baseUrl: () => prefs.getString(ApiClient.serverUrlKey) ?? ApiClient.defaultServerUrl,
  );
});

/// Sign-in state and progress sync. The app is fully usable signed out; an account only adds sync.
/// Port of ios/.../Core/Networking/AccountModel.swift.
class AccountStore extends Notifier<AccountState> {
  static const _userKey = 'signedInUser';

  ApiClient get _client => ref.read(apiClientProvider);

  @override
  AccountState build() {
    final raw = ref.read(sharedPreferencesProvider).getString(_userKey);
    if (raw == null) return const AccountState();
    final parts = raw.split('\u0001');
    return parts.length == 3 ? AccountState(user: UserAccount(parts[0], parts[1], parts[2])) : const AccountState();
  }

  Future<void> register(String email, String password, String displayName) =>
      _authenticate(() => _client.send('POST', '/auth/users', body: {'email': email, 'password': password, 'displayName': displayName}));

  Future<void> signIn(String email, String password, String deviceName) => _authenticate(
      () => _client.send('POST', '/auth/sessions', body: {'email': email, 'password': password, 'deviceName': deviceName}));

  Future<void> _authenticate(Future<dynamic> Function() call) async {
    state = state.copyWith(working: true, clearError: true);
    try {
      final data = (await call() as Map)['data'] as Map<String, dynamic>;
      await _client.tokens.write(Tokens.fromJson(data['tokens'] as Map<String, dynamic>));
      final user = UserAccount.fromJson(data['user'] as Map<String, dynamic>);
      _setUser(user);
      ref.read(progressProvider.notifier).prepareForAccount(user.id);
      state = state.copyWith(working: false);
      await sync();
    } on ApiError catch (e) {
      state = state.copyWith(working: false, error: e.message);
    }
  }

  Future<void> signOut() async {
    try {
      await _client.send('DELETE', '/auth/sessions/current', auth: true);
    } catch (_) {/* signing out locally is enough */}
    await _client.tokens.write(null);
    _setUser(null);
    state = state.copyWith(sync: const SyncIdle());
  }

  Future<void> deleteAccount() async {
    state = state.copyWith(working: true);
    try {
      await _client.send('DELETE', '/me', auth: true);
      await _client.tokens.write(null);
      _setUser(null);
      state = state.copyWith(working: false, sync: const SyncIdle());
    } on ApiError catch (e) {
      state = state.copyWith(working: false, error: e.message);
    }
  }

  /// Push local changes, then pull everything after the stored cursor. Safe to call often.
  Future<void> sync() async {
    final user = state.user;
    if (user == null || state.sync is Syncing) return;
    state = state.copyWith(sync: const Syncing());
    final store = ref.read(progressProvider.notifier);
    try {
      final dirty = ref.read(progressProvider).dirtyRecords;
      for (var i = 0; i < dirty.length; i += 400) {
        final batch = dirty.sublist(i, i + 400 > dirty.length ? dirty.length : i + 400);
        await _client.send('PUT', '/progress', auth: true, body: {'records': [for (final r in batch) r.toWire()]});
        store.markSynced(batch);
      }
      var cursor = ref.read(progressProvider).cursorFor(user.id);
      while (true) {
        final res = await _client.send('GET', '/progress', auth: true, query: {'since': cursor, 'limit': 500}) as Map;
        final page = res['page'] as Map;
        store.merge(
          [for (final r in (res['data'] as List)) ProgressRecord.fromJson({...(r as Map<String, dynamic>), 'dirty': false})],
          cursor: (page['cursor'] as num).toInt(),
          userId: user.id,
        );
        final next = page['nextCursor'];
        if (next == null) break;
        cursor = (next as num).toInt();
      }
      state = state.copyWith(sync: Synced(DateTime.now()));
    } on ApiError catch (e) {
      if (e.status == 401) {
        _setUser(null);
        state = state.copyWith(sync: const SyncFailed('Your session ended. Sign in again.'));
      } else {
        state = state.copyWith(sync: SyncFailed(e.message));
      }
    }
  }

  void _setUser(UserAccount? u) {
    final prefs = ref.read(sharedPreferencesProvider);
    if (u == null) {
      prefs.remove(_userKey);
      state = state.copyWith(clearUser: true);
    } else {
      prefs.setString(_userKey, [u.id, u.email, u.displayName].join('\u0001'));
      state = state.copyWith(user: u);
    }
  }
}

final accountProvider = NotifierProvider<AccountStore, AccountState>(AccountStore.new);
