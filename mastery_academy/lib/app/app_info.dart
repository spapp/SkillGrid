/// App name and tagline shown on the splash, the Learn header and the paywall. Change the name here,
/// in AndroidManifest.xml (android:label), ios/Runner/Info.plist and web/manifest.json.
abstract final class AppInfo {
  static const name = 'SkillGrid';
  static const tagline = 'Learn to code, step by step';

  /// Store listing title. Both stores cap the app name at 30 characters, so this one (37) needs shortening there.
  static const storeTitle = 'SkillGrid: Learn Coding & All Courses';
}
