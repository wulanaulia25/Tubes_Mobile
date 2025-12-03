import 'package:flutter/material.dart';
import 'payment_method_page.dart'; // pastikan file ini ada

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Keranjang Pesanan',
      home: const HomeScreen(),
    );
  }
}

// =====================
//     HOME SCREEN
// =====================
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Lan Bite"),
        backgroundColor: const Color(0xFFE2684C),
      ),
      body: Center(
        child: ElevatedButton(
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const CartScreen()),
            );
          },
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFFE2684C),
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
          ),
          child: const Text(
            "Keranjang Pesanan",
            style: TextStyle(fontSize: 16),
          ),
        ),
      ),
    );
  }
}

// =====================
//     CART SCREEN
// =====================
class CartScreen extends StatefulWidget {
  const CartScreen({super.key});

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  final List<Map<String, dynamic>> orders = [
    {
      "name": "Grilled Beef Steak",
      "size": "16\"",
      "price": 170000,
      "quantity": 1,
      "image": "assets/steak.png",
    },
    {
      "name": "Urumaki",
      "size": "10\"",
      "price": 100000,
      "quantity": 1,
      "image": "assets/urimaki.png",
    },
    {
      "name": "Grilled Shrimp Skewers",
      "size": "16\"",
      "price": 150000,
      "quantity": 1,
      "image": "assets/shrimp.png",
    },
  ];

  int get subtotal {
    return orders.fold(
      0,
      (sum, item) => sum + (item['price'] as int) * (item['quantity'] as int),
    );
  }

  int get totalItems {
    return orders.fold(0, (sum, item) => sum + (item['quantity'] as int));
  }

  void incrementQuantity(int index) {
    setState(() {
      orders[index]['quantity']++;
    });
  }

  void decrementQuantity(int index) {
    setState(() {
      if (orders[index]['quantity'] > 1) {
        orders[index]['quantity']--;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF4C6B5),
      appBar: AppBar(
        title: const Text("Keranjang Pesanan"),
        backgroundColor: const Color(0xFFE2684C),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            // List pesanan
            Expanded(
              child: ListView.builder(
                itemCount: orders.length,
                itemBuilder: (context, index) {
                  final item = orders[index];
                  return Container(
                    margin: const EdgeInsets.only(bottom: 12),
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Row(
                      children: [
                        Image.asset(
                          item['image'],
                          width: 60,
                          height: 60,
                          fit: BoxFit.cover,
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                item['name'],
                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text("SIZE: ${item['size']}"),
                              const SizedBox(height: 4),
                              Text("Rp ${item['price']}"),
                              const SizedBox(height: 4),

                              // tombol + -
                              Row(
                                children: [
                                  IconButton(
                                    onPressed: () => decrementQuantity(index),
                                    icon: const Icon(Icons.remove_circle_outline),
                                  ),
                                  Text("${item['quantity']}"),
                                  IconButton(
                                    onPressed: () => incrementQuantity(index),
                                    icon: const Icon(Icons.add_circle_outline),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),

            // =====================
            //  PAYMENT SUMMARY
            // =====================
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.9),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text("Total Pesanan: $totalItems"),
                  const SizedBox(height: 4),
                  Text("Subtotal: Rp $subtotal"),
                  const SizedBox(height: 12),

                  // =====================
                  //     TOMBOL PESAN
                  // =====================
                  ElevatedButton(
                    onPressed: () {
                      // langsung pindah halaman
                      Navigator.push(
  context,
  MaterialPageRoute(
    builder: (_) => const PaymentMethodPage(),
  ),
);
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFFE2684C),
                      padding: const EdgeInsets.symmetric(vertical: 12),
                    ),
                    child: const Text(
                      "Pesan Sekarang",
                      style: TextStyle(fontSize: 16),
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
