import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../data/preferences.dart';
import '../product/release_config.dart';

/// What the free tier includes. One place to change the business rules.
abstract final class FreeTier {
  /// Lessons of every course that anyone can read (the first N in course order).
  static const freeLessonsPerCourse = 3;

  /// Flashcards and interview questions per course available without premium.
  static const freeCardsPerCourse = 10;

  /// Testing switch: every lesson and card open. Store v1: `--dart-define=UNLOCK_ALL=false`.
  static const unlockAll = bool.fromEnvironment('UNLOCK_ALL', defaultValue: true);
}

/// Where the premium state comes from. A real store implementation (RevenueCat or in_app_purchase)
/// replaces [LocalEntitlements] once the Apple and Google accounts and products exist.
abstract class Entitlements {
  bool get isPremium;
  Future<void> setPremium(bool value);
}

/// Stores the premium flag on the device. Used until real billing is wired, and in tests.
/// It is NOT a purchase: do not ship a build where this can be switched on by the user.
class LocalEntitlements implements Entitlements {
  LocalEntitlements(this._read, this._write);

  final bool Function() _read;
  final Future<void> Function(bool) _write;

  @override
  bool get isPremium => _read();

  @override
  Future<void> setPremium(bool value) => _write(value);
}

final entitlementsProvider = Provider<Entitlements>((ref) {
  final prefs = ref.watch(sharedPreferencesProvider);
  return LocalEntitlements(() => prefs.getBool('premium') ?? false, (v) => prefs.setBool('premium', v));
});

/// Premium state the UI watches.
class PremiumStore extends Notifier<bool> {
  @override
  bool build() => FreeTier.unlockAll || ref.read(entitlementsProvider).isPremium;

  Future<void> set(bool value) async {
    await ref.read(entitlementsProvider).setPremium(value);
    state = value;
  }
}

final premiumProvider = NotifierProvider<PremiumStore, bool>(PremiumStore.new);

/// True when [lessonIndex] (0-based, in course order) can be opened.
bool lessonUnlocked({required bool premium, required bool courseFree, required int lessonIndex}) {
  if (premium || FreeTier.unlockAll) return true;
  if (ReleaseConfig.allCoursesFree) return true;
  if (courseFree) {
    return ReleaseConfig.freeCatalogFullyUnlocked ||
        lessonIndex < FreeTier.freeLessonsPerCourse;
  }
  return lessonIndex < FreeTier.freeLessonsPerCourse;
}

/// True when flashcard / interview [cardIndex] (0-based) can be opened.
bool cardUnlocked({required bool premium, required bool courseFree, required int cardIndex}) {
  if (premium || FreeTier.unlockAll) return true;
  if (ReleaseConfig.allCoursesFree) return true;
  if (courseFree) {
    return ReleaseConfig.freeCatalogFullyUnlocked ||
        cardIndex < FreeTier.freeCardsPerCourse;
  }
  return cardIndex < FreeTier.freeCardsPerCourse;
}
