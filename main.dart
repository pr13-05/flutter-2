import 'package:flutter/material.dart';

void main() {
  runApp(const SmartAgricultureApp());
}

class SmartAgricultureApp extends StatelessWidget {
  const SmartAgricultureApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Smart Agriculture Tools',
      theme: ThemeData(primarySwatch: Colors.green),
      home: const ProductListScreen(),
    );
  }
}

class ProductListScreen extends StatelessWidget {
  const ProductListScreen({super.key});

  final List<Map<String, dynamic>> products = const [
    {
      'name': 'Soil Moisture Sensor',
      'price': '₹1,800.00',
      'image':
          'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRbQhZy42CKfATyLFLklEp5EDGPhcd8GJAPiw&s',
    },
    {
      'name': 'Smart Irrigation Kit',
      'price': '₹3,200.00',
      'image':
          'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRc3aw2RKmAWRKieDHBxST_lK-1bJwMSqzulw&s',
    },
    {
      'name': 'Fertilizer Sprayer Drone',
      'price': '₹25,000.00',
      'image':
          'https://5.imimg.com/data5/SELLER/Default/2022/10/CT/JT/PP/162092786/agricultural-pesticide-spraying-drone-500x500.jpg',
    },
    {
      'name': 'Automatic Water Pump',
      'price': '₹4,500.00',
      'image':
          'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcT8yX0lF7Jq5ZykELQdWOYgVD693ZgtgKfY9Q&s',
    },
    {
      'name': 'Weather Monitoring Station',
      'price': '₹6,850.00',
      'image':
          'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRn65bpM85kmhkiZBH6IL8_suPUmoecZc4SYw&s',
    },
    {
      'name': 'Solar Powered Irrigation System model',
      'price': '₹15,000.00',
      'image':
          'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRdOpRHkSNOnEnVuoe4BmtRO8_7DGuW8tvVEA&s',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Smart Agriculture Tools',
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
        ),
        backgroundColor: Colors.green.shade700,
        centerTitle: true,
      ),
      body: ListView.builder(
        itemCount: products.length,
        itemBuilder: (context, index) {
          return _buildProductCard(products[index]);
        },
      ),
    );
  }

  // Widget to build each product card
  Widget _buildProductCard(Map<String, dynamic> product) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
      elevation: 5,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      child: Padding(
        padding: const EdgeInsets.all(10.0),
        child: Row(
          children: [
            // Product Image
            ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: Image.network(
                product['image'],
                height: 100,
                width: 100,
                fit: BoxFit.cover,
              ),
            ),
            const SizedBox(width: 15),

            // Product Info
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    product['name'],
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    product['price'],
                    style: const TextStyle(
                      fontSize: 16,
                      color: Colors.green,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 10),

                  // Order Button
                  ElevatedButton(
                    onPressed: () {},
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.green.shade700,
                      padding: const EdgeInsets.symmetric(
                          horizontal: 20, vertical: 10),
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(20)),
                    ),
                    child: const Text(
                      "Order Now",
                      style: TextStyle(fontSize: 14, color: Colors.white),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
