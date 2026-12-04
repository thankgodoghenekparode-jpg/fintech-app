import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:sixth_escrow/escrow.dart';

/// Read-only Escrow integration using synthetic deal cards.
class EscrowDemoScreen extends StatelessWidget {
  const EscrowDemoScreen.home({super.key}) : dealId = null;
  const EscrowDemoScreen.create({super.key}) : dealId = null;
  const EscrowDemoScreen.detail(this.dealId, {super.key});

  final String? dealId;

  @override
  Widget build(BuildContext context) {
    if (dealId case final id?) return _EscrowSampleDealDetail(dealId: id);
    if (GoRouterState.of(context).uri.path.endsWith('/create')) {
      return EscrowCreateDealPage(
        onContinue: (draft) => _showDraftPreview(context, draft),
      );
    }
    return Column(
      children: [
        Material(
          color: Theme.of(context).colorScheme.tertiaryContainer,
          child: const SafeArea(
            bottom: false,
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 16, vertical: 10),
              child: Row(
                children: [
                  Icon(Icons.info_outline, size: 18),
                  SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      'Preview only · Sample deals · No real escrow transactions',
                      style: TextStyle(fontSize: 12),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
        Expanded(
          child: EscrowHomePage(
            adapter: const _DemoEscrowHomeAdapter(),
            onNewDeal: () => context.push('/services/escrow/create'),
            onOpenDeal: (deal) =>
                context.push('/services/escrow/deal/${deal.id}'),
          ),
        ),
      ],
    );
  }

  Future<void> _showDraftPreview(
    BuildContext context,
    EscrowCreateDealDraft draft,
  ) async {
    await showDialog<void>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Escrow preview'),
        content: Text(
          '“${draft.title}” is ready for review. This preview does not create a deal, invite another party, or move money.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Close'),
          ),
        ],
      ),
    );
  }
}

class _DemoEscrowHomeAdapter implements EscrowHomeAdapter {
  const _DemoEscrowHomeAdapter();

  static const _deals = <EscrowDealCardData>[
    EscrowDealCardData(
      id: 'sample-active',
      title: 'Sample · Laptop purchase',
      group: EscrowDealGroup.active,
      role: EscrowPartyRole.buyer,
      statusLabel: 'Preview · Awaiting seller',
      amountLabel: '₦850,000.00',
    ),
    EscrowDealCardData(
      id: 'sample-waiting',
      title: 'Sample · Website design',
      group: EscrowDealGroup.waitingForMe,
      role: EscrowPartyRole.seller,
      statusLabel: 'Preview · Action needed',
      amountLabel: '₦320,000.00',
    ),
    EscrowDealCardData(
      id: 'sample-completed',
      title: 'Sample · Furniture delivery',
      group: EscrowDealGroup.completed,
      role: EscrowPartyRole.buyer,
      statusLabel: 'Preview · Completed',
      amountLabel: '₦145,000.00',
    ),
    EscrowDealCardData(
      id: 'sample-dispute',
      title: 'Sample · Appliance order',
      group: EscrowDealGroup.disputes,
      role: EscrowPartyRole.buyer,
      statusLabel: 'Preview · Dispute opened',
      amountLabel: '₦210,000.00',
    ),
  ];

  @override
  Future<List<EscrowDealCardData>> loadDeals() async => _deals;
}

class _EscrowSampleDealDetail extends StatelessWidget {
  const _EscrowSampleDealDetail({required this.dealId});

  final String dealId;

  @override
  Widget build(BuildContext context) {
    final matches = _DemoEscrowHomeAdapter._deals
        .where((item) => item.id == dealId)
        .toList();
    final deal = matches.isEmpty ? null : matches.first;
    return Scaffold(
      appBar: AppBar(title: const Text('Escrow deal preview')),
      body: deal == null
          ? const Center(child: Text('This sample deal is unavailable.'))
          : ListView(
              padding: const EdgeInsets.all(20),
              children: [
                const Card(
                  child: ListTile(
                    leading: Icon(Icons.info_outline),
                    title: Text('Preview only'),
                    subtitle: Text(
                      'Sample deal information. No escrow account or transaction is connected.',
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                Text(deal.title,
                    style: Theme.of(context).textTheme.headlineSmall),
                const SizedBox(height: 20),
                _EscrowDetailRow('Status', deal.statusLabel),
                _EscrowDetailRow('Your role', deal.role.label),
                _EscrowDetailRow('Amount', deal.amountLabel ?? 'Not supplied'),
                _EscrowDetailRow('Section', deal.group.label),
              ],
            ),
    );
  }
}

class _EscrowDetailRow extends StatelessWidget {
  const _EscrowDetailRow(this.label, this.value);

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.symmetric(vertical: 12),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              width: 100,
              child: Text(label,
                  style: TextStyle(color: Theme.of(context).hintColor)),
            ),
            Expanded(
              child: Text(value,
                  style: const TextStyle(fontWeight: FontWeight.w600)),
            ),
          ],
        ),
      );
}
