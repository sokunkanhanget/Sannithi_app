import 'package:flutter/material.dart';
import 'package:sannithi_app/app_service.dart';
import 'package:sannithi_app/ui/formatter.dart';
import 'package:sannithi_app/ui/widgets/app_back_button.dart';

class SalesHistoryScreen extends StatelessWidget {
  const SalesHistoryScreen({
    super.key,
    this.showBackButton = false,
  });

  final bool showBackButton;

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
            const Card(
              child: Padding(
                padding: EdgeInsets.all(24),
                child: Column(
                  children: [
                    Icon(Icons.receipt_long_outlined, size: 40),
                    SizedBox(height: 8),
                    Text(
                      'No completed sales yet',
                      style: TextStyle(fontWeight: FontWeight.w600),
                    ),
                    Text('Completed sales will appear here.'),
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
                        title: Text(item.product.name),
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
