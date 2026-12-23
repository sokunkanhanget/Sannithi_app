import 'package:flutter/material.dart';
import 'package:sannithi_app/exception/inventory_exception.dart';
import 'package:sannithi_app/model/category.dart';
import 'package:sannithi_app/model/product.dart';

class Apptextfield extends StatefulWidget {
  const Apptextfield({
    super.key,
    this.category,
    this.onSave,
    required this.product,
  });

  final Product product;
  final Category? category;
  final ValueChanged<Product>? onSave;

  @override
  State<Apptextfield> createState() => _ApptextfieldState();
}

class _ApptextfieldState extends State<Apptextfield> {
  late TextEditingController nameController;
  late TextEditingController priceController;
  late TextEditingController stockController;
  Category? selectedCategory;

  @override
  void initState() {
    super.initState();

    nameController = TextEditingController(text: widget.product.name);

    priceController = TextEditingController(
      text: widget.product.price.toString(),
    );

    stockController = TextEditingController(
      text: widget.product.stockQuantity.toString(),
    );

    final currentCategory = widget.product.category ?? widget.category;
    if (currentCategory != null) {
      for (final category in categories) {
        if (category.name == currentCategory.name) {
          selectedCategory = category;
          break;
        }
      }

      if (selectedCategory == null) {
        categories.add(currentCategory);
        selectedCategory = currentCategory;
      }
    }
  }

  @override
  void dispose() {
    nameController.dispose();
    priceController.dispose();
    stockController.dispose();
    super.dispose();
  }

  final List<Category> categories = [
    Category('Fruits'),
    Category('Vegetables'),
    Category('Drinks'),
    Category('Snacks'),
    Category('Others'),
  ];

  void onSavedPressed() {
    final name = nameController.text.trim();
    final price = double.tryParse(priceController.text);
    final stock = int.tryParse(stockController.text);
    final category = selectedCategory;

    if (name.isEmpty || price == null || price <= 0 || stock == null || stock < 0 || category == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please fill in all fields correctly')),
      );
      return;
    }

    widget.product.name = name;
    widget.product.price = price;
    widget.product.stockQuantity = stock;
    widget.product.category = category;

    try {
      widget.onSave?.call(widget.product);
    } on InventoryException catch (error) {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(error.message)));
      return;
    }

    Navigator.pop(context, widget.product);
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const Text('Product Name'),
          const SizedBox(height: 5),
          TextField(
            decoration: InputDecoration(
              hintText: 'Input product name',
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(3),
              ),
            ),
            controller: nameController,
          ),
          const SizedBox(height: 8),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    const Text('Price'),
                    const SizedBox(height: 5),
                    TextField(
                      decoration: const InputDecoration(
                        hintText: 'Input product price',
                        border: OutlineInputBorder(),
                        filled: true,
                      ),
                      controller: priceController,
                      keyboardType: const TextInputType.numberWithOptions(
                        decimal: true,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    const Text('Stock Quantity'),
                    const SizedBox(height: 5),
                    TextField(
                      decoration: const InputDecoration(
                        hintText: 'Input stock quantity',
                        border: OutlineInputBorder(),
                        filled: true,
                      ),
                      controller: stockController,
                      keyboardType: TextInputType.number,
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          DropdownButtonFormField<Category>(
            initialValue: selectedCategory,
            decoration: const InputDecoration(border: OutlineInputBorder()),
            hint: const Text('Select Category'),
            items: categories.map((category) {
              return DropdownMenuItem<Category>(
                value: category,
                child: Text(category.name),
              );
            }).toList(),
            onChanged: (value) {
              setState(() {
                selectedCategory = value;
              });
            },
          ),
          const SizedBox(height: 16),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: onSavedPressed,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.lightBlueAccent,
                minimumSize: const Size(200, 50),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
              ),
              child: const Text(
                'Save',
                style: TextStyle(
                  fontSize: 18, 
                  color: Colors.white
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
