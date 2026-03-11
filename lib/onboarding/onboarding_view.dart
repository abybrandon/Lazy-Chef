import 'package:flutter/material.dart';
import 'package:lazychef/authentication/login_view.dart';
import 'package:lazychef/theme.dart'; // Pastikan path ini bener sesuai struktur project lu

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  // Data untuk 3 slide onboarding (Udah nggak butuh imageBg di sini karena background-nya dibikin static)
  final List<Map<String, String>> onboardingData = [
    {
      "title": "Ayo Masak,\nChef!",
      "subtitle": "Nggak usah pusing mikirin menu. Cukup masukkan sisa bahan yang ada di kulkasmu sekarang.",
      "imageIcon": "images/onboarding1.png", // Gambar koki ninja dengan halo di depan
    },
    {
      "title": "Sulap Bahan\nSisa Jadi Enak!",
      "subtitle": "Sistem pintar LazyChef akan mencarikan resep paling pas dengan bahan yang kamu punya.",
      "imageIcon": "images/onboarding2.png", // Gambar koki ninja bawa makanan di depan
    },
    {
      "title": "Raih Gelar\nChef Bintang Lima!",
      "subtitle": "Selesaikan masakan, kumpulkan XP, dan naikkan level kemampuan memasakmu dari nol.",
      "imageIcon": "images/onboarding3.png", // Gambar koki ninja dengan piala/XP di depan
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Stack(
        children: [
          // 1. STATIC BACKGROUND (Lapisan paling bawah, nggak ikut geser)
          Positioned.fill(
            child: Image.asset(
              "images/bg.jpg", // Gambar background mangkuk terbang
              fit: BoxFit.cover, // Gambar menutupi seluruh layar
              color: Colors.black.withOpacity(0.5), // Kasih overlay hitam biar teks putihnya terbaca
              colorBlendMode: BlendMode.darken,
            ),
          ),
          
          // 2. SLIDING ICONS (Yang digeser cuma icon di dalam PageView)
          Positioned.fill(
            child: PageView.builder(
              controller: _pageController,
              onPageChanged: (value) {
                setState(() {
                  _currentPage = value;
                });
              },
              itemCount: onboardingData.length,
              itemBuilder: (context, index) {
                return _buildOnboardingPage(onboardingData[index]);
              },
            ),
          ),
          
          // 3. OVERLAY UI & TEXT (Tombol, Teks, Indikator)
          SafeArea(
            child: Column(
              children: [
                // Tombol Skip di pojok kanan atas
                Align(
                  alignment: Alignment.topRight,
                  child: TextButton(
                    onPressed: () {
                    Navigator.pushReplacement(
  context,
  MaterialPageRoute(builder: (context) => const LoginScreen()),
);
                    },
                    child: const Text(
                      "Skip",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
                
                // Kosongin tengah buat tempat icon yang nge-slide
                const Expanded(child: SizedBox()), 
                
                // Caption dinamis yang ganti tiap nge-slide
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 40.0, vertical: 20.0),
                  child: Column(
                    children: [
                      Text(
                        onboardingData[_currentPage]["title"]!,
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          fontSize: 32, 
                          fontWeight: FontWeight.bold,
                          color: Colors.white, 
                          height: 1.1,
                        ),
                      ),
                      const SizedBox(height: 16),
                      Text(
                        onboardingData[_currentPage]["subtitle"]!,
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          fontSize: 16,
                          color: Colors.white70, 
                          height: 1.5,
                        ),
                      ),
                    ],
                  ),
                ),
                
                // Indikator Titik & Tombol Navigasi bawah
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 30.0, vertical: 30.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      // Dot Indicators
                      Row(
                        children: List.generate(
                          onboardingData.length,
                          (index) => _buildDot(index, context),
                        ),
                      ),
                      
                      // Next / Start Button
                      ElevatedButton(
                        onPressed: () {
                          if (_currentPage == onboardingData.length - 1) {
                             Navigator.pushReplacement(
  context,
  MaterialPageRoute(builder: (context) => const LoginScreen()),
);
                          } else {
                            _pageController.nextPage(
                              duration: const Duration(milliseconds: 300),
                              curve: Curves.easeInOut,
                            );
                          }
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.white, 
                          foregroundColor: AppColors.textPrimary, 
                          elevation: 0,
                          padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 15),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(30),
                          ),
                        ),
                        child: Text(
                          _currentPage == onboardingData.length - 1 ? "Mulai" : "Lanjut",
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                
                // Logo LazyChef
                const Padding(
                  padding: EdgeInsets.only(bottom: 20.0),
                  child: Text(
                    "LazyChef",
                    style: TextStyle(
                      fontFamily: 'Segoe UI', 
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: Colors.white, 
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // Widget buat build icon yang nge-slide
  Widget _buildOnboardingPage(Map<String, String> data) {
    return Stack(
      alignment: Alignment.center,
      children: [
        Positioned(
          top: 150, // Sesuaikan letak icon biar elegan nangkringnya
          child: SizedBox(
            height: 250, 
            child: Image.asset(
              data["imageIcon"]!,
              fit: BoxFit.contain, 
            ),
          ),
        ),
      ],
    );
  }

  // Widget untuk animasi titik (dot)
  Widget _buildDot(int index, BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      margin: const EdgeInsets.only(right: 8),
      height: 8,
      width: _currentPage == index ? 24 : 8, 
      decoration: BoxDecoration(
        color: _currentPage == index ? Colors.white : Colors.white24, 
        borderRadius: BorderRadius.circular(10),
      ),
    );
  }
}