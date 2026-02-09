import 'package:flutter/material.dart';

class StockPage extends StatefulWidget {
  const StockPage({Key? key}) : super(key: key);

  @override
  State<StockPage> createState() => _StockPageState();
}

class _StockPageState extends State<StockPage> {
  // Sample product data - 20 products
  final List<Map<String, dynamic>> products = [
    {'name': 'Milk (1L)', 'quantity': 45},
    {'name': 'Bread', 'quantity': 32},
    {'name': 'Butter (500g)', 'quantity': 18},
    {'name': 'Cheese (200g)', 'quantity': 25},
    {'name': 'Yogurt (500ml)', 'quantity': 38},
    {'name': 'Eggs (12)', 'quantity': 56},
    {'name': 'Olive Oil (1L)', 'quantity': 12},
    {'name': 'Salt (1kg)', 'quantity': 67},
    {'name': 'Sugar (2kg)', 'quantity': 41},
    {'name': 'Rice (5kg)', 'quantity': 28},
    {'name': 'Flour (2kg)', 'quantity': 19},
    {'name': 'Coffee (250g)', 'quantity': 23},
    {'name': 'Tea (100g)', 'quantity': 34},
    {'name': 'Honey (500ml)', 'quantity': 15},
    {'name': 'Pasta (500g)', 'quantity': 48},
    {'name': 'Tomato Sauce (400ml)', 'quantity': 31},
    {'name': 'Beans (Canned)', 'quantity': 52},
    {'name': 'Lentils (1kg)', 'quantity': 26},
    {'name': 'Spices Mix (100g)', 'quantity': 14},
    {'name': 'Biscuits (200g)', 'quantity': 43},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'Stock',
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: Colors.black87,
          ),
        ),
        centerTitle: false,
      ),
      body: GridView.builder(
        padding: const EdgeInsets.all(16.0),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 12.0,
          mainAxisSpacing: 12.0,
          childAspectRatio: 0.9,
        ),
        itemCount: products.length,
        itemBuilder: (context, index) {
          final product = products[index];
          return _buildProductBox(product);
        },
      ),
    );
  }

  Widget _buildProductBox(Map<String, dynamic> product) {
    final quantity = product['quantity'] as int;
    Color statusColor;
    String statusLabel;

    // Determine status based on quantity
    if (quantity < 20) {
      statusColor = Colors.red;
      statusLabel = 'Low';
    } else if (quantity < 40) {
      statusColor = Colors.orange;
      statusLabel = 'Medium';
    } else {
      statusColor = Colors.green;
      statusLabel = 'High';
    }

    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: quantity < 20 
          ? Border(
              left: BorderSide(
                color: Colors.red,
                width: 4,
              ),
            )
          : null,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.all(12.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Product Icon
                Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    color: Colors.blue.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: const Icon(
                    Icons.inventory_2,
                    color: Colors.blue,
                    size: 24,
                  ),
                ),
                const SizedBox(height: 12),
                // Product Name
                Text(
                  product['name'] as String,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    color: Colors.black87,
                  ),
                ),
                const SizedBox(height: 8),
                // Quantity
                Text(
                  '$quantity units',
                  style: const TextStyle(
                    fontSize: 12,
                    color: Colors.grey,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
          // Status badge
          Padding(
            padding: const EdgeInsets.all(12.0),
            child: Container(
              padding: const EdgeInsets.symmetric(
                horizontal: 8,
                vertical: 4,
              ),
              decoration: BoxDecoration(
                color: statusColor.withOpacity(0.1),
                borderRadius: BorderRadius.circular(6),
              ),
              child: Text(
                statusLabel,
                style: TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w600,
                  color: statusColor,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
