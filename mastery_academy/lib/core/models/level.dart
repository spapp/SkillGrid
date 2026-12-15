/// Three learning levels. Every lesson is tagged with one (see tool/prepare_content.py and assets/content/levels.json).
enum Level {
  beginner(1, 'Beginner'),
  intermediate(2, 'Intermediate'),
  advanced(3, 'Advanced');

  const Level(this.tier, this.label);
  final int tier;
  final String label;

  static Level fromTier(int? t) => values.firstWhere((l) => l.tier == t, orElse: () => Level.beginner);
}
