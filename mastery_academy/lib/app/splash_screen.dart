import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_native_splash/flutter_native_splash.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../core/data/app_flags.dart';
import '../shared/widgets/skillgrid_splash_logo.dart';
import 'app_info.dart';

/// Same grid icon as native splash — one mark, text below (no rings / no duplicate logo).
class SplashScreen extends ConsumerStatefulWidget {
  const SplashScreen({super.key});

  static const holdAfterAnim = Duration(milliseconds: 280);

  /// Matches `flutter_native_splash` color in pubspec.yaml.
  static const brandColor = Color(0xFF3B4CCA);

  @override
  ConsumerState<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends ConsumerState<SplashScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _motion = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1200),
  );

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      FlutterNativeSplash.remove();
      _run();
    });
  }

  Future<void> _run() async {
    final reduce = MediaQuery.disableAnimationsOf(context);
    if (reduce) {
      _motion.value = 1;
      await Future<void>.delayed(const Duration(milliseconds: 320));
    } else {
      await _motion.forward();
      await Future<void>.delayed(SplashScreen.holdAfterAnim);
    }
    if (!mounted) return;
    final seen = ref.read(appFlagsProvider).onboardingSeen;
    context.go(seen ? '/' : '/welcome');
  }

  @override
  void dispose() {
    _motion.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final settle = CurvedAnimation(
      parent: _motion,
      curve: const Interval(0, 0.5, curve: Curves.easeOutCubic),
    );
    final text = CurvedAnimation(
      parent: _motion,
      curve: const Interval(0.35, 0.95, curve: Curves.easeOut),
    );

    // Native splash centres the 768px mark in the full screen: 192pt on iOS / older Android, 288dp on Android 12+.
    final size = defaultTargetPlatform == TargetPlatform.android
        ? 288.0
        : 192.0;
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light.copyWith(
        statusBarColor: Colors.transparent,
        systemNavigationBarColor: SplashScreen.brandColor,
        systemNavigationBarContrastEnforced: false,
      ),
      child: Scaffold(
        backgroundColor: SplashScreen.brandColor,
        body: LayoutBuilder(
          builder: (context, box) => Stack(
            children: [
              Center(
                child: ScaleTransition(
                  scale: Tween(begin: 1.0, end: 0.96).animate(settle),
                  child: SkillGridSplashLogo.image(size: size),
                ),
              ),
              Positioned(
                left: 24,
                right: 24,
                top: box.maxHeight / 2 + size * 0.3 + 24,
                child: FadeTransition(
                  opacity: text,
                  child: SlideTransition(
                    position: Tween(
                      begin: const Offset(0, 0.2),
                      end: Offset.zero,
                    ).animate(text),
                    child: const Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          AppInfo.name,
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 34,
                            fontWeight: FontWeight.w800,
                            letterSpacing: -0.6,
                          ),
                        ),
                        SizedBox(height: 8),
                        Text(
                          AppInfo.tagline,
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: Colors.white70,
                            fontSize: 15,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
