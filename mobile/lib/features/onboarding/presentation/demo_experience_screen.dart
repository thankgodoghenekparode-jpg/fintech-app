import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';

class DemoExperienceScreen extends StatefulWidget {
  const DemoExperienceScreen({super.key, this.initialTab = 0});

  final int initialTab;

  @override
  State<DemoExperienceScreen> createState() => _DemoExperienceScreenState();
}

class _DemoExperienceScreenState extends State<DemoExperienceScreen> {
  late int _tab = widget.initialTab;

  @override
  Widget build(BuildContext context) {
    if (_tab == 0) {
      return _ReferenceHomeScreen(onTabSelected: (tab) {
        if (tab == 1) {
          context.go('/demo/payments');
        } else {
          setState(() => _tab = tab);
        }
      });
    }
    final colors = Theme.of(context).colorScheme;
    return Scaffold(
      appBar: AppBar(
        title: Text(switch (_tab) {
          0 => 'Good morning, Ada',
          1 => 'Payments',
          2 => 'Your cards',
          3 => 'Save & Borrow',
          _ => 'More',
        }),
        actions: [
          IconButton(
            tooltip: 'Exit demo',
            onPressed: () => Navigator.of(context).maybePop(),
            icon: const Icon(Icons.close),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: colors.tertiaryContainer,
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Row(
              children: [
                Icon(Icons.info_outline),
                SizedBox(width: 8),
                Expanded(
                  child: Text(
                    'Demo account · Sample data only. No real account, card, or transactions.',
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          OutlinedButton.icon(
            onPressed: () => context.push('/demo/screens'),
            icon: const Icon(Icons.grid_view_outlined),
            label: const Text('Browse implemented screens'),
          ),
          const SizedBox(height: 16),
          if (_tab == 0) ...[
            _BalancePanel(color: colors.primaryContainer),
            Align(
              alignment: Alignment.centerRight,
              child: TextButton.icon(
                onPressed: () => context.push('/demo/account-details'),
                icon: const Icon(Icons.account_balance_outlined),
                label: const Text('Account details'),
              ),
            ),
            Align(
              alignment: Alignment.centerRight,
              child: TextButton.icon(
                onPressed: () => context.push('/demo/profile'),
                icon: const Icon(Icons.person_outline),
                label: const Text('Profile preview'),
              ),
            ),
            Align(
              alignment: Alignment.centerRight,
              child: TextButton.icon(
                onPressed: () => context.push('/demo/payments'),
                icon: const Icon(Icons.payments_outlined),
                label: const Text('Payments hub'),
              ),
            ),
            Align(
              alignment: Alignment.centerRight,
              child: TextButton.icon(
                onPressed: () => context.push('/demo/report-problem'),
                icon: const Icon(Icons.report_problem_outlined),
                label: const Text('Preview report a problem'),
              ),
            ),
            const SizedBox(height: 24),
            Text('Quick actions',
                style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: 12),
            Wrap(
              spacing: 12,
              runSpacing: 12,
              children: [
                _DemoAction(Icons.swap_horiz, 'Send',
                    onTap: () => context.push('/demo/payments')),
                _DemoAction(Icons.receipt_long_outlined, 'Pay bills',
                    onTap: () => context.push('/demo/payments')),
                _DemoAction(
                  Icons.add_circle_outline,
                  'Add money',
                  onTap: () => context.push('/demo/add-money'),
                ),
                _DemoAction(Icons.credit_card_outlined, 'Cards',
                    onTap: () => setState(() => _tab = 2)),
                _DemoAction(Icons.savings_outlined, 'Savings',
                    onTap: () => setState(() => _tab = 3)),
              ],
            ),
            const SizedBox(height: 24),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('My cards', style: Theme.of(context).textTheme.titleLarge),
                TextButton(
                  onPressed: () => setState(() => _tab = 1),
                  child: const Text('Manage'),
                ),
              ],
            ),
            const _DemoCard(label: 'Everyday', last4: '6194', berry: true),
            const SizedBox(height: 12),
            const _DemoCard(label: 'Travel', last4: '2841', frozen: true),
            const SizedBox(height: 24),
            Text('Recent activity',
                style: Theme.of(context).textTheme.titleLarge),
            const _DemoTransaction(
              icon: Icons.shopping_bag_outlined,
              title: 'Market groceries',
              detail: 'Today · Completed',
              amount: '−₦18,500.00',
            ),
            const _DemoTransaction(
              icon: Icons.account_balance_wallet_outlined,
              title: 'Salary',
              detail: 'Yesterday · Completed',
              amount: '+₦250,000.00',
              credit: true,
            ),
          ] else if (_tab == 2) ...[
            Text('Virtual naira cards',
                style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: 8),
            const Text('Sample cards shown for visual demonstration.'),
            const SizedBox(height: 16),
            const _DemoCard(label: 'Everyday', last4: '6194', berry: true),
            const SizedBox(height: 16),
            const _DemoCard(label: 'Travel', last4: '2841', frozen: true),
            const SizedBox(height: 16),
            const Card(
              child: ListTile(
                leading: Icon(Icons.add_card_outlined),
                title: Text('Create a card'),
                subtitle: Text('Card creation is unavailable in demo mode.'),
                enabled: false,
              ),
            ),
          ] else if (_tab == 3) ...[
            Text('Save & Borrow',
                style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: 8),
            const Text(
                'Explore the product previews included with this app. Sample screens are read-only.'),
            const SizedBox(height: 16),
            _DemoServiceLink('Target Savings', Icons.savings_outlined,
                '/design-preview/S-TGT-001'),
            _DemoServiceLink('Cooperatives', Icons.groups_outlined,
                '/design-preview/S-COOP-001'),
            _DemoServiceLink('Ajo / Esusu', Icons.cyclone_outlined,
                '/design-preview/S-AJO-001'),
            _DemoServiceLink('Pay Am Small', Icons.shopping_bag_outlined,
                '/services/pay-am-small'),
            _DemoServiceLink('Instant loan', Icons.account_balance_outlined,
                '/services/instant-loan'),
            _DemoServiceLink(
                'Escrow', Icons.handshake_outlined, '/services/escrow'),
          ] else ...[
            Text('More', style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: 12),
            _DemoServiceLink(
                'Settings', Icons.settings_outlined, '/demo/settings'),
            _DemoServiceLink(
                'More services', Icons.grid_view_outlined, '/group/more'),
            _DemoServiceLink(
                'Profile preview', Icons.person_outline, '/demo/profile'),
            _DemoServiceLink('Security and devices', Icons.security_outlined,
                '/demo/security'),
            _DemoServiceLink(
                'Help and support', Icons.help_outline, '/demo/help'),
            _DemoServiceLink('Branch and agent locator', Icons.place_outlined,
                '/demo/locator'),
            OutlinedButton.icon(
              onPressed: () => context.push('/demo/screens'),
              icon: const Icon(Icons.grid_view_outlined),
              label: const Text('Browse implemented screens'),
            ),
          ],
        ],
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _tab,
        onDestinationSelected: (value) {
          switch (value) {
            case 1:
              context.go('/demo/payments');
            case 4:
              context.go('/group/more');
            default:
              setState(() => _tab = value);
          }
        },
        destinations: const [
          NavigationDestination(icon: Icon(Icons.home_outlined), label: 'Home'),
          NavigationDestination(
            icon: Icon(Icons.payments_outlined),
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
}

class _ReferenceHomeScreen extends StatelessWidget {
  const _ReferenceHomeScreen({required this.onTabSelected});

  final ValueChanged<int> onTabSelected;

  static const _background = Color(0xFFFAFBF8);
  static const _surface = Color(0xFFFFFFFF);
  static const _mint = Color(0xFF087F69);
  static const _text = Color(0xFF182824);
  static const _mutedText = Color(0xFF52645F);

  @override
  Widget build(BuildContext context) => Scaffold(
        backgroundColor: _background,
        appBar: AppBar(
          backgroundColor: _background,
          foregroundColor: _text,
          title: const Text('Good morning, Ada',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500)),
          actions: [
            IconButton(
              tooltip: 'Notifications',
              onPressed: () => context.push('/demo/screens'),
              icon: const Icon(Icons.notifications_none_rounded),
            ),
            const SizedBox(width: 8),
          ],
        ),
        body: ListView(
          padding: const EdgeInsets.fromLTRB(18, 8, 18, 24),
          children: [
            Row(children: [
              Container(
                width: 38,
                height: 38,
                decoration: BoxDecoration(
                  color: _mint.withValues(alpha: .15),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(Icons.account_balance_wallet_outlined,
                    color: _mint),
              ),
              const SizedBox(width: 10),
              const Expanded(
                child: Text('Your everyday account',
                    style: TextStyle(color: _mutedText, fontSize: 13)),
              ),
              TextButton(
                onPressed: () => context.push('/demo/account-details'),
                child: const Text('USD  ⌄',
                    style: TextStyle(color: _text)),
              ),
            ]),
            const SizedBox(height: 14),
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFFE7F6F1), Color(0xFFD8F1EA)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(24),
                border: Border.all(color: _mint.withValues(alpha: .18)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('Total balance',
                      style: TextStyle(color: _text, fontSize: 13)),
                  const SizedBox(height: 6),
                  const Text('₦4,286,500.20',
                      style: TextStyle(
                          color: _text,
                          fontSize: 30,
                          fontWeight: FontWeight.w600,
                          letterSpacing: -.7)),
                  const SizedBox(height: 18),
                  Row(children: [
                    Expanded(
                      child: _HomePrimaryAction(
                        icon: Icons.south_west_rounded,
                        label: 'Request',
                        filled: false,
                        onTap: () => context.push('/demo/payments'),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: _HomePrimaryAction(
                        icon: Icons.north_east_rounded,
                        label: 'Transfer',
                        filled: true,
                        onTap: () => context.push('/demo/payments'),
                      ),
                    ),
                    const SizedBox(width: 10),
                    IconButton.filledTonal(
                      onPressed: () => context.push('/demo/screens'),
                      icon: const Icon(Icons.more_horiz),
                      style: IconButton.styleFrom(
                        foregroundColor: _text,
                        backgroundColor: _mint.withValues(alpha: .12),
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14)),
                      ),
                    ),
                  ]),
                ],
              ),
            ),
            const SizedBox(height: 26),
            const Text('Categories',
                style: TextStyle(
                    color: _text,
                    fontSize: 17,
                    fontWeight: FontWeight.w600)),
            const SizedBox(height: 12),
            Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 680),
                child: LayoutBuilder(
                  builder: (context, constraints) {
                    final columns = constraints.maxWidth < 340
                        ? 2
                        : constraints.maxWidth < 540
                            ? 3
                            : 4;
                    return GridView.count(
                      crossAxisCount: columns,
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      mainAxisSpacing: 10,
                      crossAxisSpacing: 10,
                      childAspectRatio: 1,
                      children: [
                        _HomeCategory(Icons.storefront_outlined, 'Agent Network',
                            () => context.push('/design-preview/S-AGT-001')),
                        _HomeCategory(Icons.groups_outlined, 'Ajo / Osusu',
                            () => context.push('/ajo')),
                        _HomeCategory(Icons.account_balance_outlined, 'Cooperatives',
                            () => context.push('/coop')),
                        _HomeCategory(Icons.receipt_long_outlined, 'Revenue',
                            () => context.push('/dues')),
                        _HomeCategory(Icons.savings_outlined, 'Target Savings',
                            () => context.push('/targets')),
                        _HomeCategory(Icons.handshake_outlined, 'Escrow',
                            () => context.push('/services/escrow')),
                        _HomeCategory(Icons.shopping_bag_outlined, 'Pay Small Small',
                            () => context.push('/services/pay-am-small')),
                      ],
                    );
                  },
                ),
              ),
            ),
            const SizedBox(height: 20),
            Row(children: [
              const Expanded(
                child: Text('Great deals',
                    style: TextStyle(
                        color: _text,
                        fontSize: 17,
                        fontWeight: FontWeight.w600)),
              ),
              TextButton(
                onPressed: () => context.push('/design-preview/S-TGT-001'),
                child: const Text('See all', style: TextStyle(color: _mint)),
              ),
            ]),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: _surface,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: const Color(0xFFDDE8E3)),
              ),
              child: Row(children: [
                Container(
                  width: 46,
                  height: 46,
                  decoration: BoxDecoration(
                    color: _mint.withValues(alpha: .13),
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: const Icon(Icons.trending_up_rounded, color: _mint),
                ),
                const SizedBox(width: 12),
                const Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Long-term earning',
                          style: TextStyle(
                              color: _text,
                              fontWeight: FontWeight.w600)),
                      SizedBox(height: 4),
                      Text('10 months · Investment · From ₦5,000',
                          style: TextStyle(color: _mutedText, fontSize: 11)),
                    ],
                  ),
                ),
                const Icon(Icons.arrow_outward_rounded, color: _mint),
              ]),
            ),
          ],
        ),
        bottomNavigationBar: NavigationBar(
          backgroundColor: _surface,
          indicatorColor: _mint.withValues(alpha: .16),
          selectedIndex: 0,
          onDestinationSelected: onTabSelected,
          destinations: const [
            NavigationDestination(
                icon: Icon(Icons.home_outlined), label: 'Home'),
            NavigationDestination(
                icon: Icon(Icons.payments_outlined), label: 'Payments'),
            NavigationDestination(
                icon: Icon(Icons.credit_card_outlined), label: 'Cards'),
            NavigationDestination(
                icon: Icon(Icons.savings_outlined), label: 'Savings'),
            NavigationDestination(
                icon: Icon(Icons.more_horiz_rounded), label: 'More'),
          ],
        ),
      );
}

class _HomePrimaryAction extends StatelessWidget {
  const _HomePrimaryAction({
    required this.icon,
    required this.label,
    required this.filled,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final bool filled;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => FilledButton.icon(
        onPressed: onTap,
        icon: Icon(icon, size: 17),
        label: Text(label),
        style: FilledButton.styleFrom(
          foregroundColor: filled ? Colors.white : const Color(0xFF087F69),
          backgroundColor:
              filled ? const Color(0xFF087F69) : const Color(0xFFE7F6F1),
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 13),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
        ),
      );
}

class _HomeCategory extends StatelessWidget {
  const _HomeCategory(this.icon, this.label, this.onTap);

  final IconData icon;
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 10),
          decoration: BoxDecoration(
            color: const Color(0xFFEAF5F1),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: const Color(0xFFDDE8E3)),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, color: const Color(0xFF087F69), size: 21),
              const SizedBox(height: 7),
              Text(label,
                  textAlign: TextAlign.center,
                  maxLines: 2,
                  style: const TextStyle(color: Color(0xFF344B44), fontSize: 10)),
            ],
          ),
        ),
      );
}

class _DemoServiceLink extends StatelessWidget {
  const _DemoServiceLink(this.title, this.icon, this.route);

  final String title;
  final IconData icon;
  final String route;

  @override
  Widget build(BuildContext context) => Card(
        child: ListTile(
          leading: Icon(icon),
          title: Text(title),
          trailing: const Icon(Icons.chevron_right),
          onTap: () => context.push(route),
        ),
      );
}

class _BalancePanel extends StatelessWidget {
  const _BalancePanel({required this.color});
  final Color color;

  @override
  Widget build(BuildContext context) => Card(
        color: color,
        child: const Padding(
          padding: EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Available balance'),
              SizedBox(height: 8),
              Text('₦428,650.00',
                  style: TextStyle(fontSize: 30, fontWeight: FontWeight.w700)),
              SizedBox(height: 8),
              Text('Demo account · 0123 456 789'),
            ],
          ),
        ),
      );
}

class _DemoAction extends StatelessWidget {
  const _DemoAction(this.icon, this.label, {this.onTap});
  final IconData icon;
  final String label;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) => SizedBox(
        width: 76,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(16),
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 4),
            child: Column(
              children: [
                CircleAvatar(child: Icon(icon)),
                const SizedBox(height: 6),
                Text(label, textAlign: TextAlign.center),
              ],
            ),
          ),
        ),
      );
}

class _DemoCard extends StatelessWidget {
  const _DemoCard({
    required this.label,
    required this.last4,
    this.berry = false,
    this.frozen = false,
  });
  final String label;
  final String last4;
  final bool berry;
  final bool frozen;

  @override
  Widget build(BuildContext context) {
    final gradient = berry
        ? const [Color(0xff8A1B4B), Color(0xff541235)]
        : const [Color(0xff35445B), Color(0xff151C2B)];
    return AspectRatio(
      aspectRatio: 1.586,
      child: DecoratedBox(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(24),
          gradient: LinearGradient(colors: gradient),
        ),
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(label,
                        style: const TextStyle(
                            color: Colors.white, fontWeight: FontWeight.w700)),
                  ),
                  if (frozen)
                    const Chip(
                      avatar: Icon(Icons.lock_outline, size: 16),
                      label: Text('Frozen'),
                    ),
                ],
              ),
              const Spacer(),
              Text('••••  ••••  ••••  $last4',
                  style:
                      const TextStyle(color: Colors.white, letterSpacing: 1.4)),
              const SizedBox(height: 8),
              const Text('VIRTUAL NAIRA',
                  style: TextStyle(color: Colors.white70)),
            ],
          ),
        ),
      ),
    );
  }
}

class _DemoTransaction extends StatelessWidget {
  const _DemoTransaction({
    required this.icon,
    required this.title,
    required this.detail,
    required this.amount,
    this.credit = false,
  });
  final IconData icon;
  final String title;
  final String detail;
  final String amount;
  final bool credit;

  @override
  Widget build(BuildContext context) => ListTile(
        contentPadding: EdgeInsets.zero,
        leading: CircleAvatar(child: Icon(icon)),
        title: Text(title),
        subtitle: Text(detail),
        trailing: Text(amount,
            style: TextStyle(
              fontWeight: FontWeight.w600,
              color: credit ? Colors.green.shade700 : null,
            )),
      );
}
