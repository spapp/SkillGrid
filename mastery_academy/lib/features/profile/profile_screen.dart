import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mastery_ui/mastery_ui.dart';

import '../../core/data/preferences.dart';
import '../../core/data/annotation_store.dart';
import '../../core/data/progress_store.dart';
import '../../core/networking/account.dart';
import '../../core/networking/api_client.dart';
import '../../core/models/progress.dart';
import '../../core/product/release_config.dart';
import '../lesson/reading_settings_sheet.dart';

class ProfileScreen extends ConsumerStatefulWidget {
  const ProfileScreen({super.key});

  @override
  ConsumerState<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends ConsumerState<ProfileScreen> {
  late final server = TextEditingController(
    text:
        ref.read(sharedPreferencesProvider).getString(ApiClient.serverUrlKey) ??
        ApiClient.defaultServerUrl,
  );
  final email = TextEditingController();
  final password = TextEditingController();
  final name = TextEditingController();
  bool creating = false;

  @override
  void dispose() {
    server.dispose();
    email.dispose();
    password.dispose();
    name.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final t = MasteryTheme.of(context);
    final account = ref.watch(accountProvider);
    final progress = ref.watch(progressProvider);
    final store = ref.read(accountProvider.notifier);
    final totalLessons = progress.records.values
        .where((r) => r.kind == ProgressKind.lesson && r.done)
        .length;

    Widget field(
      TextEditingController c,
      String label, {
      bool secret = false,
    }) => Padding(
      padding: const EdgeInsets.only(bottom: MasterySpace.sm),
      child: TextField(
        controller: c,
        obscureText: secret,
        decoration: InputDecoration(
          labelText: label,
          border: const OutlineInputBorder(),
        ),
      ),
    );

    Future<void> confirmReset() async {
      final ok = await showDialog<bool>(
        context: context,
        builder: (dialog) => AlertDialog(
          title: const Text('Reset all progress?'),
          content: const Text('Completed lessons, quiz results, known cards, bookmarks, reading positions, highlights and notes are removed from this device. This cannot be undone.'),
          actions: [
            TextButton(onPressed: () => Navigator.pop(dialog, false), child: const Text('Cancel')),
            TextButton(
              onPressed: () => Navigator.pop(dialog, true),
              style: TextButton.styleFrom(foregroundColor: t.danger),
              child: const Text('Reset'),
            ),
          ],
        ),
      );
      if (ok != true) return;
      final prefs = ref.read(sharedPreferencesProvider);
      for (final key in prefs.getKeys().where((k) => k.startsWith('reading.position.')).toList()) {
        await prefs.remove(key);
      }
      ref.read(progressProvider.notifier).resetAll();
      ref.read(annotationProvider.notifier).resetAll();
    }

    return Scaffold(
      appBar: AppBar(title: const Text('Profile')),
      body: ListView(
        padding: const EdgeInsets.all(MasterySpace.lg),
        children: [
          MasteryCard(
            child: Row(
              children: [
                _Stat('$totalLessons', 'lessons done'),
                _Stat('${progress.streak(DateTime.now())}', 'day streak'),
                _Stat(
                  '${progress.records.values.where((r) => r.kind == ProgressKind.card && r.done).length}',
                  'cards known',
                ),
              ],
            ),
          ),
          const SizedBox(height: MasterySpace.lg),
          MasteryCard(
            child: Column(
              children: [
                MasteryListRow(
                  title: 'Reading settings',
                  subtitle: 'Text size, line spacing, width and theme',
                  leading: Icon(Icons.text_fields, color: t.accent),
                  trailing: Icon(Icons.chevron_right, color: t.textSecondary),
                  onTap: () => showReadingSettings(context),
                ),
                MasteryListRow(
                  title: 'Reset all progress',
                  leading: Icon(Icons.restart_alt, color: t.danger),
                  onTap: confirmReset,
                ),
              ],
            ),
          ),
          if (ReleaseConfig.accountsEnabled) ...[
            const SizedBox(height: MasterySpace.lg),
            Text(
              'Account',
              style: TextStyle(
                color: t.textPrimary,
                fontSize: 18,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: MasterySpace.sm),
            if (account.isSignedIn) ...[
              MasteryCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      account.user!.displayName.isEmpty
                          ? account.user!.email
                          : account.user!.displayName,
                      style: TextStyle(
                        color: t.textPrimary,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    Text(
                      account.user!.email,
                      style: TextStyle(color: t.textSecondary),
                    ),
                    const SizedBox(height: MasterySpace.sm),
                    Text(
                      switch (account.sync) {
                        SyncIdle() => 'Not synced yet',
                        Syncing() => 'Syncing…',
                        Synced(:final at) =>
                          'Synced at ${at.hour.toString().padLeft(2, '0')}:${at.minute.toString().padLeft(2, '0')}',
                        SyncFailed(:final message) => message,
                      },
                      style: TextStyle(
                        color: account.sync is SyncFailed
                            ? t.danger
                            : t.textSecondary,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: MasterySpace.sm),
              Row(
                children: [
                  Expanded(
                    child: MasteryButton(
                      label: 'Sync now',
                      icon: Icons.sync,
                      onPressed: account.sync is Syncing ? null : store.sync,
                    ),
                  ),
                  const SizedBox(width: MasterySpace.sm),
                  Expanded(
                    child: MasteryButton(
                      label: 'Sign out',
                      variant: MasteryButtonVariant.secondary,
                      onPressed: store.signOut,
                    ),
                  ),
                ],
              ),
            ] else ...[
              if (creating) field(name, 'Name'),
              field(email, 'Email'),
              field(password, 'Password', secret: true),
              if (account.error != null)
                Padding(
                  padding: const EdgeInsets.only(bottom: MasterySpace.sm),
                  child: Text(
                    account.error!,
                    style: TextStyle(color: t.danger),
                  ),
                ),
              MasteryButton(
                label: creating ? 'Create account' : 'Sign in',
                onPressed: account.working
                    ? null
                    : () => creating
                          ? store.register(
                              email.text.trim(),
                              password.text,
                              name.text.trim(),
                            )
                          : store.signIn(
                              email.text.trim(),
                              password.text,
                              'Flutter app',
                            ),
              ),
              TextButton(
                onPressed: () => setState(() => creating = !creating),
                child: Text(
                  creating ? 'I already have an account' : 'Create an account',
                ),
              ),
              Text(
                'The app works fully without an account; an account only syncs progress between devices.',
                style: TextStyle(color: t.textSecondary, fontSize: 12),
              ),
            ],
            const SizedBox(height: MasterySpace.xl),
            Text(
              'Server',
              style: TextStyle(
                color: t.textPrimary,
                fontSize: 18,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: MasterySpace.sm),
            field(server, 'Server address'),
            MasteryButton(
              label: 'Save address',
              variant: MasteryButtonVariant.secondary,
              onPressed: () => ref
                  .read(sharedPreferencesProvider)
                  .setString(ApiClient.serverUrlKey, server.text.trim()),
            ),
            const SizedBox(height: MasterySpace.xs),
            Text(
              'A simulator reaches the Mac at http://localhost:8000. A phone needs the Mac\'s Wi-Fi address.',
              style: TextStyle(color: t.textSecondary, fontSize: 12),
            ),
          ],
        ],
      ),
    );
  }
}

class _Stat extends StatelessWidget {
  const _Stat(this.value, this.label);
  final String value;
  final String label;

  @override
  Widget build(BuildContext context) {
    final t = MasteryTheme.of(context);
    return Expanded(
      child: Column(
        children: [
          Text(
            value,
            style: TextStyle(
              color: t.textPrimary,
              fontSize: 26,
              fontWeight: FontWeight.w700,
            ),
          ),
          Text(label, style: TextStyle(color: t.textSecondary, fontSize: 12)),
        ],
      ),
    );
  }
}
