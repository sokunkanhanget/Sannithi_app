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
        automaticallyImplyLeading: false,
        leadingWidth: 56,
        leading: const AppBackButton(),
        title: const Text('Sale Saved'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Icon(Icons.check_circle_outline, size: 72),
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
              border: Border.all(color: Colors.black),
              borderRadius: BorderRadius.circular(5),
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
                          child: Text(
                            '${item.product.name} × ${item.quantity}',
                          ),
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
              child: OutlinedButton(
                onPressed: () {
                  Navigator.pop(context);
                },
                child: const Text('New Sale'),
              ),
            ),
            SizedBox(
              width: double.infinity,
              child: OutlinedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute<void>(
                      builder: (_) =>
                          const SalesHistoryScreen(showBackButton: true),
                    ),
                  );
                },
                child: const Text('View Sales History'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
