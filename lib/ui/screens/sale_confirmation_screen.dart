import 'package:flutter/material.dart';
import 'package:sannithi_app/model/sale.dart';
import 'package:sannithi_app/ui/screens/sale_history_screen.dart';
import 'package:sannithi_app/ui/formatter.dart';
import 'package:sannithi_app/ui/widgets/app_back_button.dart';

class SaleConfirmationScreen extends StatelessWidget {
  final Sale sale;

  const SaleConfirmationScreen({super.key, required this.sale});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: const AppBackButton(),
        title: const Text('Sale Saved'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Icon(
            Icons.check_circle_rounded,
            size: 72,
            color: Theme.of(context).colorScheme.primary,
          ),
          const SizedBox(height: 12),
          const Text(
            'Record Sale Complete',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.w600),
          ),
          const Text('Stock has been updated', textAlign: TextAlign.center),
          const SizedBox(height: 20),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: const Color(0xFFF6F8FC),
              border: Border.all(
                color: Theme.of(context).colorScheme.outlineVariant,
              ),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Sale ID: ${sale.id}'),
                const SizedBox(height: 4),
                Text('Date: ${formatDateTime(sale.date)}'),
                const Divider(height: 24),
                for (final item in sale.items)
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 4),
                    child: Row(
                      children: [
                        Expanded(
                          child: Text('${item.productName} × ${item.quantity}'),
                        ),
                        Text(formatMoney(item.subtotal)),
                      ],
                    ),
                  ),
                const Divider(height: 24),
                Row(
                  children: [
                    const Expanded(
                      child: Text(
                        'Total',
                        style: TextStyle(fontWeight: FontWeight.w600),
                      ),
                    ),
                    Text(
                      formatMoney(sale.totalAmount),
                      style: const TextStyle(fontWeight: FontWeight.w600),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
      bottomNavigationBar: SafeArea(
        minimum: const EdgeInsets.all(16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            SizedBox(
              width: double.infinity,
              height: 52,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.pop(context);
                },
                child: const Text('New Sale'),
              ),
            ),
            const SizedBox(height: 10),
            SizedBox(
              width: double.infinity,
              height: 52,
              child: OutlinedButton.icon(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute<void>(
                      builder: (_) =>
                          const SalesHistoryScreen(showBackButton: true),
                    ),
                  );
                },
                icon: const Icon(Icons.history_rounded),
                label: const Text('View Sales History'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
