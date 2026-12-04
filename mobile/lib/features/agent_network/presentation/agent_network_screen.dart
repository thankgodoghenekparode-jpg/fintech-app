import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class AgentNetworkScreen extends StatefulWidget {
  const AgentNetworkScreen({
    required this.title,
    required this.description,
    this.fields = const [],
    this.actions = const [],
    super.key,
  });

  final String title;
  final String description;
  final List<String> fields;
  final List<String> actions;

  @override
  State<AgentNetworkScreen> createState() => _AgentNetworkScreenState();
}

class _AgentNetworkScreenState extends State<AgentNetworkScreen> {
  final Map<String, String> _values = {};

  static const _routes = <String, String>{
    'Agent home': '/agent',
    'Cash-in': '/agent/cash-in',
    'Cash-out': '/agent/cash-out',
    'Float top-up': '/agent/float',
    'Commission and history': '/agent/history',
    'Day-end summary': '/agent/day-end',
    'Become an agent': '/agent/apply',
    'Find an agent': '/agents/nearby',
    'Cash-in at an agent': '/agents/cash-in',
    'Request cash-out': '/agents/cash-out',
  };

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: Text(widget.title == 'Agent home' ? 'Agent Network' : widget.title)),
        body: ListView(
          padding: const EdgeInsets.all(24),
          children: [
            Text(widget.title, style: Theme.of(context).textTheme.headlineSmall),
            const SizedBox(height: 8),
            Text(widget.description),
            const SizedBox(height: 18),
            const Card(
              child: Padding(
                padding: EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Local demo mode',
                        style: TextStyle(fontWeight: FontWeight.w600)),
                    SizedBox(height: 6),
                    Text(
                        'Try the sample flow with your own inputs. Confirmations are previews only and do not move money or update an account.'),
                  ],
                ),
              ),
            ),
            if (widget.fields.isNotEmpty) ...[
              const SizedBox(height: 18),
              for (final field in widget.fields) ...[
                TextField(
                  onChanged: (value) => _values[field] = value,
                  decoration: InputDecoration(labelText: field),
                ),
                const SizedBox(height: 12),
              ],
              for (final action in widget.actions)
                Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: FilledButton(
                    onPressed: () => _showDemoAction(context, action),
                    child: Text(action),
                  ),
                ),
            ],
            if (widget.title == 'Agent home' || widget.title == 'Find an agent') ...[
              const SizedBox(height: 12),
              for (final entry in _routes.entries)
                if (entry.key != widget.title)
                  Card(
                    child: ListTile(
                      title: Text(entry.key),
                      trailing: const Icon(Icons.chevron_right),
                      onTap: () => context.push(entry.value),
                    ),
                  ),
            ],
          ],
        ),
      );

  void _showDemoAction(BuildContext context, String action) {
    final entered = _values.entries
        .where((entry) => entry.value.trim().isNotEmpty)
        .map((entry) => '${entry.key}: ${entry.value.trim()}')
        .join('\n');
    if (_values.isNotEmpty && entered.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Enter the requested details first.')),
      );
      return;
    }
    showDialog<void>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Demo action preview'),
        content: Text('$action\n\n${entered.isEmpty ? 'Sample flow opened.' : entered}\n\nNothing was submitted and no money was moved.'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('Done')),
        ],
      ),
    );
  }
}
