import 'package:flutter/material.dart';

class PaymentMethodPage extends StatelessWidget {
  const PaymentMethodPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF4C6B5),
      appBar: AppBar(
        backgroundColor: const Color(0xFFE2684C),
        title: const Text("Metode Pembayaran"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text("Pilih Metode Pembayaran:",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                )),
            const SizedBox(height: 20),

            // BANK BCA
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                children: [
                  Image.network(
                    "https://seeklogo.com/images/B/bca-bank-central-asia-logo-0FE359F9C3-seeklogo.com.png",
                    width: 40,
                  ),
                  const SizedBox(width: 16),
                  const Text("Bank BCA\n4422 1010 2020 3050"),
                ],
              ),
            ),

            const SizedBox(height: 12),

            // BANK BRI
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                children: [
                  Image.network(
                    "https://seeklogo.com/images/B/bri-bank-rakyat-indonesia-logo-0F7E3C17E0-seeklogo.com.png",
                    width: 40,
                  ),
                  const SizedBox(width: 16),
                  const Text("Bank BRI\n4422 1010 2020 3030"),
                ],
              ),
            ),

            const Spacer(),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFE2684C),
                  padding: const EdgeInsets.symmetric(vertical: 14),
                ),
                onPressed: () {},
                child: const Text(
                  "Lanjut Pembayaran",
                  style: TextStyle(fontSize: 16),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
