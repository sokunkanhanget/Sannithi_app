import 'package:flutter/material.dart';
import 'package:sannithi_app/exception/inventory_exception.dart';
import 'package:sannithi_app/model/sale.dart';
import 'package:sannithi_app/model/sale_item.dart';
import 'package:sannithi_app/ui/formatter.dart';
import 'package:sannithi_app/ui/widgets/app_back_button.dart';

class CartScreen extends StatefulWidget {
  const CartScreen({
    super.key,
    required this.cart,
    required this.calculateTotal,
    required this.onAddAnotherItem,
    required this.onRemoveItem,
    required this.onCheckout,
  });

  final List<SaleItem> cart;
  final double Function() calculateTotal;
  final VoidCallback onAddAnotherItem;
  final ValueChanged<SaleItem> onRemoveItem;
  final Sale Function() onCheckout;

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  void _removeItem(SaleItem item) {
    try {
      widget.onRemoveItem(item);
      setState(() {});
    } on InventoryException catch (e) {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(e.message)));
    }
  }

  void _confirmSale() {
    try {
      final sale = widget.onCheckout();
      Navigator.pop(context, sale);
    } on InventoryException catch (e) {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(e.message)));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        leadingWidth: 56,
        leading: const AppBackButton(),
        title: const Text('Cart'),
      ),
      body: widget.cart.isEmpty
          ? const Center(child: Text('Your cart is empty'))
          : ListView(
              padding: const EdgeInsets.all(16),
              children: [
                for (final item in widget.cart)
                  Card(
                    margin: const EdgeInsets.only(bottom: 12),
                    child: ListTile(
                      title: Text(item.product.name),
                      subtitle: Text(
                        '${item.quantity} × ${formatMoney(item.unitPrice)}',
                      ),
                      trailing: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(formatMoney(item.subtotal)),
                          IconButton(
                            tooltip: 'Remove item',
                            onPressed: () => _removeItem(item),
                            icon: const Icon(Icons.delete_outline),
                          ),
                        ],
                      ),
                    ),
                  ),
                OutlinedButton(
                  onPressed: widget.onAddAnotherItem,
                  child: const Text('+ Add another item'),
                ),
                const SizedBox(height: 16),
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.black),
                    borderRadius: BorderRadius.circular(5),
                  ),
                  child: Column(
                    children: [
                      Text(
                        'Items: ${widget.cart.fold<int>(0, (total, item) => total + item.quantity)}',
                      ),
                      const SizedBox(height: 8),
                      const Text('Total'),
                      Text(
                        formatMoney(widget.calculateTotal()),
                        style: const TextStyle(
                          fontSize: 28,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
      bottomNavigationBar: SafeArea(
        minimum: const EdgeInsets.all(16),
        child: ElevatedButton(
          onPressed: widget.cart.isEmpty ? null : _confirmSale,
          child: const Text('Confirm Sale'),
        ),
      ),
    );
  }
}
