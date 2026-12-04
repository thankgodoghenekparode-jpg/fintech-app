import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class RevenueScreen extends StatefulWidget {
  const RevenueScreen({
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
  State<RevenueScreen> createState() => _RevenueScreenState();
}

class _RevenueScreenState extends State<RevenueScreen> {
  final Map<String, String> _values = {};

  static const _routes = <String, String?>{
    'Dues and levies': '/dues',
    'Due detail and pay': null,
    'Link to collector': '/dues/link',
    'Receipts': '/dues/receipts',
    'This isn’t mine': null,
    'Pay on behalf': '/dues/behalf',
    'Auto-pay settings': '/dues/autopay',
    'Report abuse': null,
    'Find payer': '/collect',
    'Record cash': null,
  };

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: Text(widget.title == 'Dues and levies'
            ? 'Revenue and dues'
            : widget.title)),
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
                        'Try the forms and navigation with sample inputs. Submissions are shown as previews and do not create bills, collect money, or send requests.'),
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
                    onPressed: () => _showActionPreview(context, action),
                    child: Text(action),
                  ),
                ),
            ],
            if (widget.title == 'Dues and levies' || widget.title == 'Find payer') ...[
              const SizedBox(height: 12),
              for (final entry in _routes.entries)
                if (entry.key != widget.title)
                  Card(
                    child: ListTile(
                      title: Text(entry.key),
                      subtitle: entry.value == null
                          ? const Text('Open a local guidance preview')
                          : null,
                      trailing: const Icon(Icons.chevron_right),
                      onTap: entry.value == null
                          ? () => _showGuidance(context, entry.key)
                          : () => context.push(entry.value!),
                    ),
                  ),
            ],
          ],
        ),
      );

  void _showActionPreview(BuildContext context, String action) {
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
        title: const Text('Demo preview ready'),
        content: Text('$action\n\n${entered.isEmpty ? 'Sample workflow opened.' : entered}\n\nNothing was submitted and no money was moved.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Done'),
          ),
        ],
      ),
    );
  }

  void _showGuidance(BuildContext context, String label) {
    showDialog<void>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(label),
        content: const Text('This sample does not have a bill or collector record to display yet. You can still explore the available local demo forms.'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('Close')),
        ],
      ),
    );
  }
}
