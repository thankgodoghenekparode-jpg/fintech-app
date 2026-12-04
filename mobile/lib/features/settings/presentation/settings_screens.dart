import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../data/app_preferences.dart';

class SettingsHomeScreen extends StatelessWidget {
  const SettingsHomeScreen({this.demo = false, super.key});

  final bool demo;

  String _route(String actual, String preview) => demo ? preview : actual;

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(
          leading: IconButton(
            tooltip: 'Back',
            onPressed: () => context.pop(),
            icon: const Icon(Icons.arrow_back),
          ),
          title: const Text('Settings'),
        ),
        body: ListView(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 28),
          children: [
            _SettingsSection(
              title: 'Account',
              children: [
                _SettingsTile(
                  icon: Icons.person_outline,
                  title: 'Personal profile',
                  subtitle: 'View your profile and available KYC details',
                  onTap: () => context.push(_route('/more/profile', '/demo/profile')),
                ),
                _SettingsTile(
                  icon: Icons.account_balance_outlined,
                  title: 'Account details',
                  subtitle: 'Account number and account information',
                  onTap: () => context.push(_route('/account-details', '/demo/account-details')),
                ),
                _SettingsTile(
                  icon: Icons.tune_outlined,
                  title: 'Limits and allowances',
                  subtitle: 'Review your transfer and balance limits',
                  onTap: () => context.push(_route('/more/limits', '/demo/limits')),
                ),
                _SettingsTile(
                  icon: Icons.receipt_long_outlined,
                  title: 'Statements',
                  subtitle: 'View or request account statements',
                  onTap: () => context.push(
                    _route('/more/statements', '/demo/screens'),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),
            _SettingsSection(
              title: 'Security and privacy',
              children: [
                _SettingsTile(
                  icon: Icons.shield_outlined,
                  title: 'Security and privacy',
                  subtitle: 'Protect your account and review access controls',
                  onTap: () => context.push(_route('/more/security', '/demo/security')),
                ),
                _SettingsTile(
                  icon: Icons.devices_outlined,
                  title: 'Linked devices',
                  subtitle: 'Review devices that can access your account',
                  onTap: () => context.push(_route('/more/devices', '/demo/devices')),
                ),
                _SettingsTile(
                  icon: Icons.credit_card_outlined,
                  title: 'Card controls',
                  subtitle: 'Manage your cards and card security',
                  onTap: () => context.go(demo ? '/demo?tab=cards' : '/cards'),
                ),
                _SettingsTile(
                  icon: Icons.policy_outlined,
                  title: 'Legal and privacy',
                  subtitle: 'Review notices and consent information',
                  onTap: () => context.push(_route('/more/legal', '/demo/legal')),
                ),
              ],
            ),
            const SizedBox(height: 20),
            _SettingsSection(
              title: 'App preferences',
              children: [
                _SettingsTile(
                  icon: Icons.palette_outlined,
                  title: 'Appearance and language',
                  subtitle: 'Choose a theme and view available languages',
                  onTap: () => context.push(demo ? '/demo/settings/app' : '/settings/app'),
                ),
                _SettingsTile(
                  icon: Icons.notifications_outlined,
                  title: 'Notification preferences',
                  subtitle: 'Review alert controls and open your inbox',
                  onTap: () => context.push(
                    demo ? '/demo/settings/notifications' : '/settings/notifications',
                  ),
                ),
                _SettingsTile(
                  icon: Icons.notifications_active_outlined,
                  title: 'Notifications inbox',
                  subtitle: 'View account and transaction updates',
                  onTap: () => context.push(demo ? '/demo/screens' : '/notifications'),
                ),
              ],
            ),
            const SizedBox(height: 20),
            _SettingsSection(
              title: 'Help',
              children: [
                _SettingsTile(
                  icon: Icons.support_agent_outlined,
                  title: 'Help and support',
                  subtitle: 'Get help with your account or a transaction',
                  onTap: () => context.push(demo ? '/demo/help' : '/help'),
                ),
              ],
            ),
          ],
        ),
      );
}

class AppPreferencesScreen extends ConsumerWidget {
  const AppPreferencesScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final mode = ref.watch(appThemeModeProvider);
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          tooltip: 'Back',
          onPressed: () => context.pop(),
          icon: const Icon(Icons.arrow_back),
        ),
        title: const Text('Appearance and language'),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 28),
        children: [
          Text('Appearance', style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 8),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('Theme'),
                  const SizedBox(height: 12),
                  SegmentedButton<ThemeMode>(
                    segments: const [
                      ButtonSegment(
                        value: ThemeMode.system,
                        icon: Icon(Icons.brightness_auto_outlined),
                        label: Text('System'),
                      ),
                      ButtonSegment(
                        value: ThemeMode.light,
                        icon: Icon(Icons.light_mode_outlined),
                        label: Text('Light'),
                      ),
                      ButtonSegment(
                        value: ThemeMode.dark,
                        icon: Icon(Icons.dark_mode_outlined),
                        label: Text('Dark'),
                      ),
                    ],
                    selected: {mode},
                    showSelectedIcon: false,
                    onSelectionChanged: (selection) async {
                      try {
                        await ref
                            .read(appThemeModeProvider.notifier)
                            .setThemeMode(selection.first);
                      } catch (_) {
                        if (!context.mounted) return;
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('We could not save that theme choice.'),
                          ),
                        );
                      }
                    },
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Your choice is saved on this device.',
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 20),
          Text('Language and region',
              style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 8),
          Card(
            child: Column(
              children: const [
                ListTile(
                  leading: Icon(Icons.language_outlined),
                  title: Text('App language'),
                  subtitle: Text('English · Currently the only available language'),
                  trailing: Icon(Icons.lock_outline),
                ),
                Divider(height: 1),
                ListTile(
                  leading: Icon(Icons.payments_outlined),
                  title: Text('Currency'),
                  subtitle: Text('Nigerian naira (NGN) · Set by your account'),
                  trailing: Icon(Icons.lock_outline),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class NotificationPreferencesScreen extends StatelessWidget {
  const NotificationPreferencesScreen({this.demo = false, super.key});

  final bool demo;

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(
          leading: IconButton(
            tooltip: 'Back',
            onPressed: () => context.pop(),
            icon: const Icon(Icons.arrow_back),
          ),
          title: const Text('Notification preferences'),
        ),
        body: ListView(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 28),
          children: [
            Card(
              color: Theme.of(context).colorScheme.secondaryContainer,
              child: const ListTile(
                leading: Icon(Icons.info_outline),
                title: Text('Alert controls are not connected yet'),
                subtitle: Text(
                  'This app can display account notifications, but the bank service does not yet provide settings for changing alert delivery. No alert preferences are changed here.',
                ),
              ),
            ),
            const SizedBox(height: 16),
            Card(
              child: Column(
                children: const [
                  SwitchListTile(
                    value: true,
                    onChanged: null,
                    title: Text('Transaction alerts'),
                    subtitle: Text('Transfers, payments, and account activity'),
                  ),
                  Divider(height: 1),
                  SwitchListTile(
                    value: true,
                    onChanged: null,
                    title: Text('Security alerts'),
                    subtitle: Text('Sign-ins and important account changes'),
                  ),
                  Divider(height: 1),
                  SwitchListTile(
                    value: true,
                    onChanged: null,
                    title: Text('Service updates'),
                    subtitle: Text('Maintenance and product information'),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 18),
            FilledButton.icon(
              onPressed: () => context.push(demo ? '/demo/screens' : '/notifications'),
              icon: const Icon(Icons.inbox_outlined),
              label: const Text('Open notifications inbox'),
            ),
          ],
        ),
      );
}

class _SettingsSection extends StatelessWidget {
  const _SettingsSection({required this.title, required this.children});

  final String title;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) => Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(4, 0, 4, 8),
            child: Text(
              title.toUpperCase(),
              style: Theme.of(context).textTheme.labelLarge?.copyWith(
                    color: Theme.of(context).colorScheme.onSurfaceVariant,
                    letterSpacing: .7,
                  ),
            ),
          ),
          Card(
            clipBehavior: Clip.antiAlias,
            child: Column(
              children: [
                for (var i = 0; i < children.length; i++) ...[
                  if (i > 0) const Divider(height: 1, indent: 56),
                  children[i],
                ],
              ],
            ),
          ),
        ],
      );
}

class _SettingsTile extends StatelessWidget {
  const _SettingsTile({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => ListTile(
        minVerticalPadding: 10,
        leading: CircleAvatar(
          backgroundColor:
              Theme.of(context).colorScheme.primaryContainer.withValues(alpha: .3),
          child: Icon(icon, color: Theme.of(context).colorScheme.primary),
        ),
        title: Text(title),
        subtitle: Text(subtitle),
        trailing: const Icon(Icons.chevron_right),
        onTap: onTap,
      );
}
