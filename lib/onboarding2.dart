import 'package:flutter/material.dart';
import 'login.dart';

class OnboardingDeliveryScreen extends StatelessWidget {
  const OnboardingDeliveryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;

    double horizontalPadding = screenWidth * 0.08; // 8% padding horizontal
    double imageHeight = screenHeight * 0.3; // 30% dari tinggi layar
    double titleFontSize = screenWidth < 400 ? 18 : 20;
    double descFontSize = screenWidth < 400 ? 12 : 13;
    double buttonHeight = 48;

    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color(0xFFFFCFCF),
              Color(0xFFFFFFFF),
            ],
          ),
        ),
        child: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: horizontalPadding),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                SizedBox(height: screenHeight * 0.08),

                // --- IMAGE ---
                SizedBox(
                  height: imageHeight,
                  child: Image.asset("assets/delivery.png", fit: BoxFit.contain),
                ),

                SizedBox(height: screenHeight * 0.03),

                // --- TITLE ---
                Text(
                  "Penawaran pengiriman gratis",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: titleFontSize,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                SizedBox(height: screenHeight * 0.01),

                // --- DESCRIPTION ---
                Text(
                  "Dapatkan semua makanan favorit Anda di satu tempat. "
                  "Anda hanya perlu memesan dan kami akan melakukan sisanya.",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: descFontSize,
                    height: 1.5,
                    color: Colors.black54,
                  ),
                ),

                SizedBox(height: screenHeight * 0.03),

                // --- PAGE INDICATOR ---
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    _dot(isActive: false),
                    _dot(isActive: false),
                    _dot(isActive: true),
                  ],
                ),

                SizedBox(height: screenHeight * 0.03),

                // --- BUTTON LANJUT ---
                SizedBox(
                  width: double.infinity,
                  height: buttonHeight,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.redAccent,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    onPressed: () {
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(builder: (_) => const LoginScreen()),
                      );
                    },
                    child: const Text("Lanjut", style: TextStyle(fontSize: 16)),
                  ),
                ),

                SizedBox(height: screenHeight * 0.015),

                // --- SKIP ---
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

                SizedBox(height: screenHeight * 0.05),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // --- DOT INDICATOR ---
  static Widget _dot({required bool isActive}) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 4),
      width: isActive ? 12 : 8,
      height: isActive ? 12 : 8,
      decoration: BoxDecoration(
        color: isActive ? Colors.redAccent : Colors.grey.shade400,
        shape: BoxShape.circle,
      ),
    );
  }
}
