import 'package:flutter/material.dart';

class NotificationScreen extends StatelessWidget {
  const NotificationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        children: [
          // HEADER
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 30),
            decoration: const BoxDecoration(
              color: Color(0xFFE59287), // Gradien bisa ditambahkan
              borderRadius: BorderRadius.vertical(bottom: Radius.circular(30)),
            ),
            child: Row(
              children: [
                // Back Button
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.3),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(Icons.arrow_back, color: Colors.white),
                ),
                const SizedBox(width: 20),
                const Text(
                  "Pemberitahuan",
                  style: TextStyle(
                    color: Colors.black87,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),

          // TAB BAR
          Container(
            margin: const EdgeInsets.symmetric(horizontal: 20),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    children: const [
                      Text(
                        "Pemberitahuan",
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: Colors.redAccent,
                        ),
                      ),
                      SizedBox(height: 4),
                      Divider(
                        thickness: 2,
                        color: Colors.redAccent,
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: Column(
                    children: const [
                      Text(
                        "Riwayat",
                        style: TextStyle(color: Colors.black45),
                      ),
                      SizedBox(height: 6),
                    ],
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 20),

          // NOTIFICATION LIST
          Expanded(
            child: ListView(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              children: const [
                NotificationItem(
                  image: "assets/food1.jpg",
                  title: "Grilled Beef Steak",
                  subtitle: "Pesanan Baru",
                  time: "5 Menit yang lalu",
                ),
                NotificationItem(
                  image: "assets/food2.jpg",
                  title: "Grilled Shrimp Skewers",
                  subtitle: "Pesanan Baru",
                  time: "5 Menit yang lalu",
                ),
                NotificationItem(
                  image: "assets/food3.jpg",
                  title: "Grilled Prawns",
                  subtitle: "Pesanan Baru",
                  time: "5 Menit yang lalu",
                ),
              ],
            ),
          ),
        ],
      ),
      // BOTTOM NAVIGATION
      bottomNavigationBar: _buildBottomNav(),
    );
  }

  Widget _buildBottomNav() {
    return Container(
      height: 70,
      decoration: const BoxDecoration(
        color: Color(0xFFE2684C),
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(30),
          topRight: Radius.circular(30),
        ),
      ),
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: const [
              Icon(Icons.home, color: Colors.white, size: 30),
              Icon(Icons.notifications_none, color: Colors.white, size: 30),
              SizedBox(width: 60), // space untuk tombol tengah
              Icon(Icons.shopping_cart_outlined, color: Colors.white, size: 30),
              Icon(Icons.person_outline, color: Colors.white, size: 30),
            ],
          ),
          // CENTER BUTTON
          Positioned(
            top: -25,
            left: 0,
            right: 0,
            child: Center(
              child: Container(
                height: 60,
                width: 60,
                decoration: BoxDecoration(
                  color: Colors.redAccent,
                  borderRadius: BorderRadius.circular(30),
                ),
                child: const Icon(Icons.shopping_cart, color: Colors.white, size: 30),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class NotificationItem extends StatelessWidget {
  final String image, title, subtitle, time;

  const NotificationItem({
    super.key,
    required this.image,
    required this.title,
    required this.subtitle,
    required this.time,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 15),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 5,
            offset: const Offset(0, 3),
          )
        ],
      ),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: Image.asset(image, width: 50, height: 50, fit: BoxFit.cover),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
                const SizedBox(height: 2),
                Text(subtitle, style: const TextStyle(color: Colors.black54, fontSize: 12)),
                const SizedBox(height: 2),
                Text(time, style: const TextStyle(color: Colors.black38, fontSize: 10)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
