import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Lan Bite',
      home: const HomeScreen(),
    );
  }
}

// ======================================================
// HALAMAN HOME
// ======================================================
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      bottomNavigationBar: _buildBottomNav(context),
      body: Container(
        width: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFFF29784), Color(0xFFFFFFFF)],
          ),
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.only(bottom: 90),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 20),

                  const Text(
                    "Lan Bite",
                    style: TextStyle(
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 4),
                  const Text(
                    "Selamat Datang! Semudah Hari dengan Gigitan Penuh\n"
                    "Kelezatan. Pesan sekarang!",
                    style: TextStyle(color: Colors.white, fontSize: 12),
                  ),

                  const SizedBox(height: 20),

                  Align(
                    alignment: Alignment.centerRight,
                    child: GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const NotificationScreen(),
                          ),
                        );
                      },
                      child: Container(
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.5),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: const Icon(Icons.chat_bubble_outline),
                      ),
                    ),
                  ),

                  const SizedBox(height: 15),

                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 15),
                    height: 50,
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.6),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Row(
                      children: [
                        Icon(Icons.search, color: Colors.black54),
                        SizedBox(width: 10),
                        Text(
                          "Cari Makanan",
                          style: TextStyle(color: Colors.black54),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 25),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: const [
                      _CategoryItem(image: "assets/sushi.png", title: "Sushi"),
                      _CategoryItem(image: "assets/steak.png", title: "Steak"),
                      _CategoryItem(
                        image: "assets/seafood.png",
                        title: "Seafood",
                      ),
                    ],
                  ),

                  const SizedBox(height: 10),

                  const Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "Semua Kategori",
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 14,
                        ),
                      ),
                      Text(
                        "Lihat Semua",
                        style: TextStyle(color: Colors.redAccent),
                      ),
                    ],
                  ),

                  const SizedBox(height: 15),

                  _FoodCard(
                    image: "assets/food1.jpg",
                    title: "Dragon Roll",
                    desc: "Unagi Tempura, Gizi Tempura, Alpukat (Avocado)",
                  ),

                  const SizedBox(height: 20),

                  _FoodCard(
                    image: "assets/food2.jpg",
                    title: "Grilled Seafood Platter",
                    desc:
                        "Seafood panggang premium dipadukan dengan saus,\nharum dan lezat.",
                  ),

                  const SizedBox(height: 30),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  // ======================================================
  // BOTTOM NAVIGATION
  // ======================================================
  Widget _buildBottomNav(BuildContext context) {
    return Container(
      height: 70,
      decoration: const BoxDecoration(
        color: Color(0xFFE2684C),
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(30),
          topRight: Radius.circular(30),
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          const Icon(Icons.home, color: Colors.white, size: 30),

          GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const NotificationScreen(),
                ),
              );
            },
            child: const Icon(Icons.notifications_none,
                color: Colors.white, size: 30),
          ),

          GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const CartScreen(),
                ),
              );
            },
            child: const Icon(Icons.shopping_cart_outlined,
                color: Colors.white, size: 30),
          ),

          GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const ProfilePage()),
              );
            },
            child: const Icon(Icons.person_outline,
                color: Colors.white, size: 30),
          ),
        ],
      ),
    );
  }
}

// ======================================================
// CATEGORY ITEM
// ======================================================
class _CategoryItem extends StatelessWidget {
  final String image, title;

  const _CategoryItem({required this.image, required this.title});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        CircleAvatar(
          radius: 28,
          backgroundColor: Colors.white,
          child: Image.asset(image, height: 35),
        ),
        const SizedBox(height: 6),
        Text(title),
      ],
    );
  }
}

// ======================================================
// FOOD CARD
// ======================================================
class _FoodCard extends StatelessWidget {
  final String image, title, desc;

  const _FoodCard({
    required this.image,
    required this.title,
    required this.desc,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
            child: Image.asset(
              image,
              width: double.infinity,
              height: 160,
              fit: BoxFit.cover,
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 4),
                Text(desc, style: const TextStyle(fontSize: 12)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ======================================================
// HALAMAN NOTIFIKASI
// ======================================================
class NotificationScreen extends StatelessWidget {
  const NotificationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Notifikasi"),
        backgroundColor: const Color(0xFFE2684C),
      ),
      body: const Center(
        child: Text(
          "Ini halaman notifikasi",
          style: TextStyle(fontSize: 18),
        ),
      ),
    );
  }
}

// ======================================================
// HALAMAN KERANJANG
// ======================================================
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

  int get subtotal => orders.fold(
      0, (sum, item) => sum + (item['price'] as int) * (item['quantity'] as int));

  int get totalItems =>
      orders.fold(0, (sum, item) => sum + (item['quantity'] as int));

  void incrementQuantity(int index) {
    setState(() {
      orders[index]['quantity'] =
          (orders[index]['quantity'] as int) + 1;
    });
  }

  void decrementQuantity(int index) {
    setState(() {
      int current = orders[index]['quantity'] as int;
      if (current > 1) {
        orders[index]['quantity'] = current - 1;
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
                        Image.asset(item['image'],
                            width: 60, height: 60, fit: BoxFit.cover),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(item['name'],
                                  style: const TextStyle(
                                      fontWeight: FontWeight.bold)),
                              const SizedBox(height: 4),
                              Text("SIZE: ${item['size']}"),
                              const SizedBox(height: 4),
                              Text("Rp ${item['price']}"),
                              const SizedBox(height: 4),
                              Row(
                                children: [
                                  IconButton(
                                    onPressed: () =>
                                        decrementQuantity(index),
                                    icon: const Icon(
                                        Icons.remove_circle_outline),
                                  ),
                                  Text("${item['quantity']}"),
                                  IconButton(
                                    onPressed: () =>
                                        incrementQuantity(index),
                                    icon: const Icon(
                                        Icons.add_circle_outline),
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

            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.8),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text("Total Pesanan: $totalItems"),
                  const SizedBox(height: 4),
                  Text("Subtotal: Rp $subtotal"),
                  const SizedBox(height: 12),
                  ElevatedButton(
                    onPressed: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                            content: Text("Pesanan berhasil dikirim!")),
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFFE2684C),
                      padding:
                          const EdgeInsets.symmetric(vertical: 12),
                    ),
                    child: const Text("Pesan Sekarang",
                        style: TextStyle(fontSize: 16)),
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

// ======================================================
// HALAMAN PROFILE (SESUAI GAMBAR UI-MU)
// ======================================================
class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Container(
        width: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFFF29784), Color(0xFFFFFFFF)],
          ),
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Column(
              children: [
                const SizedBox(height: 20),

                // Back button + Title
                Row(
                  children: [
                    GestureDetector(
                      onTap: () => Navigator.pop(context),
                      child: const Icon(Icons.arrow_back, color: Colors.white),
                    ),
                    const SizedBox(width: 10),
                    const Text(
                      "Profil",
                      style: TextStyle(
                        fontSize: 22,
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 20),

                // Photo
                CircleAvatar(
                  radius: 45,
                  backgroundImage: AssetImage("assets/profile.jpg"),
                ),

                const SizedBox(height: 10),

                const Text(
                  "Wulan Aulia",
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),

                const SizedBox(height: 20),

                // Card Information
                Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Column(
                    children: [
                      Row(
                        children: const [
                          Icon(Icons.person_outline, color: Colors.redAccent),
                          SizedBox(width: 10),
                          Text("Wulan Aulia"),
                        ],
                      ),
                      const Divider(height: 25),

                      Row(
                        children: const [
                          Icon(Icons.email_outlined, color: Colors.redAccent),
                          SizedBox(width: 10),
                          Text("wulanaaulia@gmail.com"),
                        ],
                      ),
                      const Divider(height: 25),

                      Row(
                        children: const [
                          Icon(Icons.phone, color: Colors.redAccent),
                          SizedBox(width: 10),
                          Text("0895405067"),
                        ],
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 20),

                ElevatedButton(
                  onPressed: () {},
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.grey.shade700,
                    padding:
                        const EdgeInsets.symmetric(horizontal: 30, vertical: 10),
                  ),
                  child: const Text("Logout", style: TextStyle(fontSize: 16)),
                ),

                const SizedBox(height: 40),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
