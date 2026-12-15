import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'preferences.dart';

/// One-time UX flags (onboarding, home tips). Bump the `_v1` suffix to re-show
/// a flow after a redesign. Stored on device via [SharedPreferences].
class AppFlags {
  AppFlags(this._prefs);

  final SharedPreferences _prefs;

  static const _onboarding = 'onboarding_seen_v1';
  static const _homeTips = 'home_tips_seen_v1';

  bool get onboardingSeen => _prefs.getBool(_onboarding) ?? false;
  Future<void> setOnboardingSeen() => _prefs.setBool(_onboarding, true);

  bool get homeTipsSeen => _prefs.getBool(_homeTips) ?? false;
  Future<void> setHomeTipsSeen() => _prefs.setBool(_homeTips, true);
}

final appFlagsProvider = Provider<AppFlags>((ref) => AppFlags(ref.watch(sharedPreferencesProvider)));
