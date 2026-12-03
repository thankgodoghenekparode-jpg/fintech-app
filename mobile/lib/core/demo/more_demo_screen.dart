import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class MoreDemoScreen extends StatelessWidget {
  const MoreDemoScreen({super.key});

  static const _sections = <({String title, String screenId, IconData icon})>[
    (
      title: 'Agent Network',
      screenId: 'S-AGT-001',
      icon: Icons.storefront_outlined
    ),
    (title: 'Ajo / Esusu', screenId: 'S-AJO-001', icon: Icons.groups_outlined),
    (
      title: 'Cooperatives',
      screenId: 'S-COOP-001',
      icon: Icons.account_balance_outlined
    ),
    (
      title: 'Revenue',
      screenId: 'S-REV-001',
      icon: Icons.receipt_long_outlined
    ),
    (
      title: 'Target Savings',
      screenId: 'S-TGT-001',
      icon: Icons.savings_outlined
    ),
  ];

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: const Text('More services')),
        body: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 560),
            child: ListView(
              padding: const EdgeInsets.all(16),
              children: [
                const Card(
                  child: Padding(
                    padding: EdgeInsets.all(16),
                    child: Text(
                      'Explore the sections included in this sample demo. Content is supplied design data; no account actions are sent.',
                    ),
                  ),
                ),
                const Padding(
                  padding: EdgeInsets.fromLTRB(8, 20, 8, 8),
                  child: Text(
                    'Available sections',
                    style: TextStyle(fontWeight: FontWeight.w600),
                  ),
                ),
                for (final section in _sections)
                  Card(
                    child: ListTile(
                      leading: Icon(section.icon),
                      title: Text(section.title),
                      subtitle:
                          Text('Supplied demo screen · ${section.screenId}'),
                      trailing: const Icon(Icons.chevron_right),
                      onTap: () =>
                          context.push('/design-preview/${section.screenId}'),
                    ),
                  ),
                const Padding(
                  padding: EdgeInsets.fromLTRB(8, 20, 8, 8),
                  child: Text(
                    'Commerce and financial services',
                    style: TextStyle(fontWeight: FontWeight.w600),
                  ),
                ),
                for (final service in <(String, String, IconData)>[
                  ('Escrow', 'escrow', Icons.handshake_outlined),
                  (
                    'Instant loan',
                    'instant-loan',
                    Icons.account_balance_outlined
                  ),
                  ('Pay Am Small', 'pay-am-small', Icons.shopping_bag_outlined),
                  (
                    'Spending insights',
                    'spending-insights',
                    Icons.insights_outlined
                  ),
                  (
                    'Merchant tools',
                    'merchant-tools',
                    Icons.storefront_outlined
                  ),
                ])
                  Card(
                    child: ListTile(
                      leading: Icon(service.$3),
                      title: Text(service.$1),
                      subtitle:
                          const Text('Preview; account connection pending'),
                      trailing: const Icon(Icons.chevron_right),
                      onTap: () => context.push('/services/${service.$2}'),
                    ),
                  ),
              ],
            ),
          ),
        ),
        bottomNavigationBar: NavigationBar(
          selectedIndex: 4,
          onDestinationSelected: (index) {
            switch (index) {
              case 0:
                context.go('/demo');
              case 1:
                context.go('/demo/payments');
              case 2:
                context.go('/demo?tab=cards');
              case 3:
                context.go('/demo?tab=savings');
              case 4:
                context.go('/group/more');
            }
          },
          destinations: const [
            NavigationDestination(
              icon: Icon(Icons.home_outlined),
              label: 'Home',
            ),
            NavigationDestination(
              icon: Icon(Icons.send_outlined),
              label: 'Payments',
            ),
            NavigationDestination(
              icon: Icon(Icons.credit_card_outlined),
              label: 'Cards',
            ),
            NavigationDestination(
              icon: Icon(Icons.savings_outlined),
              label: 'Save & Borrow',
            ),
            NavigationDestination(
              icon: Icon(Icons.more_horiz),
              label: 'More',
            ),
          ],
        ),
      );
}
