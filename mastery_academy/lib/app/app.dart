import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mastery_ui/mastery_ui.dart';

import '../core/networking/account.dart';
import '../core/product/release_config.dart';
import '../core/reading/reading_settings.dart';
import 'app_info.dart';
import 'router.dart';

class MasteryApp extends ConsumerStatefulWidget {
  const MasteryApp({super.key});

  @override
  ConsumerState<MasteryApp> createState() => _MasteryAppState();
}

class _MasteryAppState extends ConsumerState<MasteryApp> with WidgetsBindingObserver {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    if (ReleaseConfig.accountsEnabled) {
      WidgetsBinding.instance.addPostFrameCallback((_) => ref.read(accountProvider.notifier).sync());
    }
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  /// Push what was learned in this visit when the app goes to the background.
  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (ReleaseConfig.accountsEnabled && state == AppLifecycleState.paused) ref.read(accountProvider.notifier).sync();
  }

  @override
  Widget build(BuildContext context) {
    final settings = ref.watch(readingSettingsProvider);
    final platformDark = MediaQuery.platformBrightnessOf(context) == Brightness.dark;
    final mode = settings.resolveMode(platformDark);
    return MaterialApp.router(
      title: AppInfo.name,
      debugShowCheckedModeBanner: false,
      theme: MasteryTheme.materialData(mode),
      routerConfig: router,
      builder: (context, child) => MasteryTheme(mode: mode, child: child ?? const SizedBox.shrink()),
    );
  }
}
