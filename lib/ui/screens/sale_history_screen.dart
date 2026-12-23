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
                child: Card(
                  child: ListTile(
                    title: const Text('Completed Sales'),
                    subtitle: Text('${sales.length}'),
                  ),
                ),
              ),
              Expanded(
                child: Card(
                  child: ListTile(
                    title: const Text('Total Revenue'),
                    subtitle: Text(formatMoney(saleService.getTotalRevenue())),
                  ),
                ),
              ),
            ],
          ),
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
                      onPressed: onRecordSale ??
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
                child: ExpansionTile(
                  title: Text(
                    'Sale ${sale.id} · ${formatMoney(sale.totalAmount)}',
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
}
