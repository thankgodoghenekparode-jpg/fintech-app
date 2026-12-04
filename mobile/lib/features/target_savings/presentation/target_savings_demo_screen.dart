import 'package:flutter/material.dart';

import '../../../core/i18n/app_text.dart';

class TargetSavingsDemoScreen extends StatefulWidget {
  const TargetSavingsDemoScreen({super.key});

  @override
  State<TargetSavingsDemoScreen> createState() =>
      _TargetSavingsDemoScreenState();
}

class _TargetSavingsDemoScreenState extends State<TargetSavingsDemoScreen> {

  final List<_DemoGoal> _goals = [
    _DemoGoal(
      name: 'December Rent in Lekki',
      category: 'Housing & Living',
      savedKobo: 24000000,
      targetKobo: 35000000,
      progress: 68,
      daysLeft: 42,
      mode: 'Locked',
      icon: Icons.apartment_outlined,
      note:
          'Auto-save: ₦25,000 on 1st Nov · Strict lock: 2.5% penalty applies on early emergency withdrawal',
    ),
    _DemoGoal(
      name: 'Emergency Buffer Fund',
      category: 'Safety Net',
      savedKobo: 8000000,
      targetKobo: 10000000,
      progress: 80,
      daysLeft: 18,
      mode: 'Flexible',
      icon: Icons.health_and_safety_outlined,
      note: 'Auto-save paused · Free withdrawal anytime · 0 penalty',
    ),
    _DemoGoal(
      name: 'New Laptop for Coding',
      category: 'Work & Tech Equipment',
      savedKobo: 2000000,
      targetKobo: 10000000,
      progress: 20,
      daysLeft: 75,
      mode: 'Locked',
      icon: Icons.laptop_mac_outlined,
      note: 'Next auto-save: ₦10,000 on 5th Nov',
    ),
  ];

  String _formatNaira(int kobo) {
    final naira = (kobo / 100).toStringAsFixed(2).split('.');
    final whole = naira.first.replaceAllMapped(
      RegExp(r'\B(?=(\d{3})+(?!\d))'),
      (_) => ',',
    );
    return '${AppText.currencySymbol}$whole.${naira.last}';
  }

  Future<void> _addSavings(_DemoGoal goal) async {
    final controller = TextEditingController();
    final amount = await showDialog<int>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text('Add to ${goal.name}'),
        content: TextField(
          controller: controller,
          keyboardType: TextInputType.number,
          decoration: const InputDecoration(labelText: 'Amount (₦)'),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () {
              final value = int.tryParse(controller.text.replaceAll(',', ''));
              if (value == null || value <= 0) return;
              Navigator.pop(dialogContext, value);
            },
            child: const Text('Add demo amount'),
          ),
        ],
      ),
    );
    controller.dispose();
    if (amount == null || !mounted) return;
    setState(() {
      final index = _goals.indexOf(goal);
      final saved = goal.savedKobo + amount * 100;
      final progress = ((saved * 100) ~/ goal.targetKobo).clamp(0, 100).toInt();
      _goals[index] = goal.copyWith(savedKobo: saved, progress: progress);
    });
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Demo savings updated. No money was moved.')),
    );
  }

  Future<void> _createGoal() async {
    final name = TextEditingController();
    final target = TextEditingController();
    final result = await showDialog<({String name, int targetKobo})>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Create savings goal'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: name,
              decoration: const InputDecoration(labelText: 'Goal name'),
            ),
            TextField(
              controller: target,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(labelText: 'Target amount (₦)'),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () {
              final value = int.tryParse(target.text.replaceAll(',', ''));
              if (name.text.trim().isEmpty || value == null || value <= 0) return;
              Navigator.pop(dialogContext,
                  (name: name.text.trim(), targetKobo: value * 100));
            },
            child: const Text('Create'),
          ),
        ],
      ),
    );
    name.dispose();
    target.dispose();
    if (result == null || !mounted) return;
    setState(() => _goals.insert(
          0,
          _DemoGoal(
            name: result.name,
            category: 'Personal goal',
            savedKobo: 0,
            targetKobo: result.targetKobo,
            progress: 0,
            daysLeft: 30,
            mode: 'Flexible',
            icon: Icons.flag_outlined,
            note: 'Demo goal. No real funds are deposited.',
          ),
        ));
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Demo goal created on this device.')),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final savedTotal = _goals.fold<int>(0, (total, goal) => total + goal.savedKobo);
    return Scaffold(
      appBar: AppBar(title: const Text(AppText.targetSavings)),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Text(AppText.targetSavingsIntro,
              style: theme.textTheme.headlineSmall),
          const SizedBox(height: 8),
          Text(AppText.targetSavingsDescription,
              style: theme.textTheme.bodyLarge),
          const SizedBox(height: 16),
          Card(
            color: theme.colorScheme.tertiaryContainer,
            child: const ListTile(
              leading: Icon(Icons.info_outline),
              title: Text('Design sample — not account data'),
              subtitle: Text(
                'Sample data only. You can create goals and add sample savings; no money is moved.',
              ),
            ),
          ),
          const SizedBox(height: 12),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(AppText.targetSavingsTotal,
                      style: theme.textTheme.titleMedium),
                  const SizedBox(height: 8),
                  Text(_formatNaira(savedTotal),
                      style: theme.textTheme.headlineMedium),
                  const SizedBox(height: 4),
                  Text('${_goals.length} active goals · design sample'),
                ],
              ),
            ),
          ),
          const SizedBox(height: 24),
          Text(AppText.targetSavingsGoals, style: theme.textTheme.titleLarge),
          const SizedBox(height: 12),
          for (final goal in _goals) ...[
            _goalCard(context, goal),
            const SizedBox(height: 12),
          ],
          FilledButton.icon(
            onPressed: _createGoal,
            icon: const Icon(Icons.add),
            label: const Text(AppText.createTargetSavingsGoal),
          ),
        ],
      ),
    );
  }

  Widget _goalCard(BuildContext context, _DemoGoal goal) {
    final theme = Theme.of(context);
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(goal.icon, color: theme.colorScheme.primary),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(goal.name, style: theme.textTheme.titleMedium),
                      Text(goal.category, style: theme.textTheme.bodySmall),
                    ],
                  ),
                ),
                Chip(label: Text(goal.mode)),
              ],
            ),
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text('Progress'),
                Text('${goal.progress}%', style: theme.textTheme.labelLarge),
              ],
            ),
            const SizedBox(height: 8),
            LinearProgressIndicator(value: goal.progress / 100),
            const SizedBox(height: 12),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _amountLabel(context, 'Saved so far', goal.savedKobo),
                _amountLabel(context, 'Target amount', goal.targetKobo,
                    alignEnd: true),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                const Icon(Icons.schedule, size: 18),
                const SizedBox(width: 6),
                Text('${goal.daysLeft} days left'),
              ],
            ),
            const SizedBox(height: 4),
            Text(goal.note, style: theme.textTheme.bodySmall),
            const SizedBox(height: 10),
            Align(
              alignment: Alignment.centerRight,
              child: OutlinedButton.icon(
                onPressed: () => _addSavings(goal),
                icon: const Icon(Icons.add),
                label: const Text('Add savings'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _amountLabel(
    BuildContext context,
    String label,
    int amountKobo, {
    bool alignEnd = false,
  }) =>
      Column(
        crossAxisAlignment:
            alignEnd ? CrossAxisAlignment.end : CrossAxisAlignment.start,
        children: [
          Text(label, style: Theme.of(context).textTheme.bodySmall),
          Text(_formatNaira(amountKobo),
              style: Theme.of(context).textTheme.titleSmall),
        ],
      );
}

class _DemoGoal {
  const _DemoGoal({
    required this.name,
    required this.category,
    required this.savedKobo,
    required this.targetKobo,
    required this.progress,
    required this.daysLeft,
    required this.mode,
    required this.icon,
    required this.note,
  });

  final String name;
  final String category;
  final int savedKobo;
  final int targetKobo;
  final int progress;
  final int daysLeft;
  final String mode;
  final IconData icon;
  final String note;

  _DemoGoal copyWith({required int savedKobo, required int progress}) =>
      _DemoGoal(
        name: name,
        category: category,
        savedKobo: savedKobo,
        targetKobo: targetKobo,
        progress: progress,
        daysLeft: daysLeft,
        mode: mode,
        icon: icon,
        note: note,
      );
}
