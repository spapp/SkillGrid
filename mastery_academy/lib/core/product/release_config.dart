/// Store generations v1–v10. Bump [version] when business rules change; keep checks here.
abstract final class ReleaseConfig {
  /// `1` = first public release: all catalog `free` courses fully open; paid courses still use [FreeTier.freeLessonsPerCourse].
  /// Level-based (intermediate/advanced) subscription is intentionally **off** until a later version.
  static const int version = int.fromEnvironment('RELEASE_VERSION', defaultValue: 1);

  /// v1+: every course flagged `free` in the catalog — all lessons and cards, no per-course cap.
  static bool get freeCatalogFullyUnlocked => version >= 1;

  /// v3+: real store billing (RevenueCat / in_app_purchase). Before that the paywall says "coming soon".
  static bool get billingEnabled => version >= 3;

  /// v7+: optional sign-in and progress sync (needs the parent-consent flow for under-18s).
  static bool get accountsEnabled => version >= 7;

  /// Future v2+: when true, lessons with level 2/3 require premium (not implemented yet).
  static bool get levelGatedSubscriptionEnabled => false;
}