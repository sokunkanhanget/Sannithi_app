import 'package:flutter/material.dart';
import 'package:sannithi_app/app_service.dart';
import 'package:sannithi_app/ui/formatter.dart';
import 'package:sannithi_app/ui/screens/record_sale_screen.dart';
import 'package:sannithi_app/ui/widgets/app_back_button.dart';

class SalesHistoryScreen extends StatelessWidget {
  const SalesHistoryScreen({
    super.key,
    this.showBackButton = false,
    this.onRecordSale,
    this.onRecordSaleClosed,
  });

  final bool showBackButton;
  final VoidCallback? onRecordSale;
  final VoidCallback? onRecordSaleClosed;

  @override
  Widget build(BuildContext context) {
    final sales = saleService.salesHistory.reversed.toList();

    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        leading: showBackButton ? const AppBackButton() : null,
        title: const Text('History'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Row(
            children: [
              Expanded(
                child: _summaryCard(
                  context,
                  'Completed Sales',
                  '${sales.length}',
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _summaryCard(
                  context,
                  'Total Revenue',
                  formatMoney(saleService.getTotalRevenue()),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          if (sales.isEmpty)
            Card(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  children: [
                    const Icon(Icons.receipt_long_outlined, size: 40),
                    const SizedBox(height: 8),
                    const Text(
                      'No sales recorded yet',
                      style: TextStyle(fontWeight: FontWeight.w600),
                    ),
                    const Text('Completed sales will appear here.'),
                    const SizedBox(height: 16),
                    ElevatedButton(
                      onPressed:
                          onRecordSale ??
                          () {
                            Navigator.push<void>(
                              context,
                              MaterialPageRoute<void>(
                                builder: (_) => const RecordSaleScreen(),
                              ),
                            ).then((_) => onRecordSaleClosed?.call());
                          },
                      child: const Text('Record Sale'),
                    ),
                  ],
                ),
              ),
            )
          else
            for (final sale in sales)
              Card(
                margin: const EdgeInsets.only(bottom: 12),
                elevation: 0,
                color: const Color(0xFFF9FAFC),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                  side: BorderSide(
                    color: Theme.of(context).colorScheme.outlineVariant,
                  ),
                ),
                clipBehavior: Clip.antiAlias,
                child: ExpansionTile(
                  tilePadding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 4,
                  ),
                  childrenPadding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
                  title: Text(
                    'Sale ${sale.id} · ${formatMoney(sale.totalAmount)}',
                    style: const TextStyle(fontWeight: FontWeight.w600),
                  ),
                  subtitle: Text(
                    '${formatDateTime(sale.date)} · '
                    '${sale.totalQuantity} units',
                  ),
                  children: [
                    const Divider(height: 1),
                    for (final item in sale.items)
                      ListTile(
                        dense: true,
                        contentPadding: EdgeInsets.zero,
                        title: Text(item.productName),
                        subtitle: Text(
                          '${item.quantity} × ${formatMoney(item.unitPrice)}',
                        ),
                        trailing: Text(formatMoney(item.subtotal)),
                      ),
                  ],
                ),
              ),
        ],
      ),
    );
  }

  Widget _summaryCard(BuildContext context, String title, String value) {
    return Card(
      margin: EdgeInsets.zero,
      elevation: 0,
      color: const Color(0xFFF6F8FC),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: BorderSide(color: Theme.of(context).colorScheme.outlineVariant),
      ),
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title, style: Theme.of(context).textTheme.bodyMedium),
            const SizedBox(height: 8),
            Text(
              value,
              style: Theme.of(context).textTheme.titleLarge
                  ?.copyWith(fontWeight: FontWeight.w600),
            ),
          ],
        ),
      ),
    );
  }
}
