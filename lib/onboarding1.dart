import 'package:flutter/material.dart';
import 'login.dart';


class OnboardingChefScreen extends StatelessWidget {
  const OnboardingChefScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color(0xFFFFCFCF), // warna pink muda
              Color(0xFFFFFFFF), // putih bawah
            ],
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const SizedBox(height: 60),

            // --- IMAGE ---
            SizedBox(
              height: 230,
              child: Image.asset("assets/chef.png", fit: BoxFit.contain),
            ),

            const SizedBox(height: 30),

            // --- TITLE ---
            const Text(
              "Pesan dari koki pilihan",
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 10),

            // --- DESCRIPTION ---
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 40),
              child: Text(
                "Dapatkan semua makanan favorit Anda di satu tempat. Anda hanya perlu memesan dan kami akan melakukan sisanya.",
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 13,
                  height: 1.5,
                  color: Colors.black54,
                ),
              ),
            ),

            const SizedBox(height: 40),

            // --- BUTTON LANJUT ---
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 40),
              child: SizedBox(
                width: double.infinity,
                height: 48,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.redAccent,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  onPressed: () {},
                  child: const Text("Lanjut", style: TextStyle(fontSize: 16)),
                ),
              ),
            ),

            const SizedBox(height: 15),

            GestureDetector(
  onTap: () {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => const LoginScreen()),
    );
  },
  child: const Text(
    "Skip",
    style: TextStyle(fontSize: 14, color: Colors.black87),
  ),
),


            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }
}
