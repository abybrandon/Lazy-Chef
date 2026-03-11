import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:lazychef/model/fridge_model.dart';
import 'package:lazychef/model/user_model.dart';

class CookingModeScreen extends StatefulWidget {
  final Map<String, dynamic> recipe;
  
  const CookingModeScreen({super.key, required this.recipe});

  @override
  State<CookingModeScreen> createState() => _CookingModeScreenState();
}

class _CookingModeScreenState extends State<CookingModeScreen> {
  final PageController _pageController = PageController();
  int _currentPage = 0;
  bool _isFinishing = false;
  bool _showSuccessAnimation = false; // State baru buat trigger animasi

  void _finishCooking() async {
    setState(() => _isFinishing = true);
    
    // Animasi loading sebentar biar kerasa lagi "memproses" masakan
    await Future.delayed(const Duration(milliseconds: 800)); 

    String? activeEmail = Hive.box('sessionBox').get('activeUserEmail');
    
    if (activeEmail != null) {
      // 1. LOGIC POTONG STOK KULKAS
      var fridgeBox = Hive.box<FridgeModel>('fridgeBox');
      List<String> requiredIngredients = List<String>.from(widget.recipe['ingredients']);
      
      for (String ingName in requiredIngredients) {
        String itemKey = "${activeEmail}_$ingName";
        FridgeModel? item = fridgeBox.get(itemKey);
        
        if (item != null) {
          if (item.quantity > 1) {
            item.quantity -= 1;
            await item.save(); 
          } else {
            await item.delete(); 
          }
        }
      }


      // 2. TAMBAH XP KE USER & LEVEL UP
      var userBox = Hive.box<UserModel>('userBox');
      UserModel? user = userBox.get(activeEmail);
      
      if (user != null) {
        user.xp += (widget.recipe['xp'] as int);
        
        int newLevel = (user.xp / 100).floor() + 1;
        if (newLevel > user.level) {
          user.level = newLevel;
          user.gelar = "Koki Level $newLevel";
        }
        await user.save(); 
      }

      // 3. SIMPAN HISTORY MASAKAN
      var historyBox = Hive.box('historyBox');
      await historyBox.add({
        'userEmail': activeEmail,
        'recipeName': widget.recipe['name'],
        'date': DateTime.now().toIso8601String(),
        'xpEarned': widget.recipe['xp'],
      });
    }

    if (!mounted) return;
    
    // MATIKAN LOADING, NYALAKAN ANIMASI BINTANG
    setState(() {
      _isFinishing = false;
      _showSuccessAnimation = true;
    });

    // Tahan layar selama 2.5 detik biar user bisa nikmatin animasinya
    await Future.delayed(const Duration(milliseconds: 2500));

    if (!mounted) return;
    // Balik langsung ke halaman utama (Dashboard)
    Navigator.of(context).popUntil((route) => route.isFirst);
  }

  @override
  Widget build(BuildContext context) {
    List<String> steps = List<String>.from(widget.recipe['steps']);
    
    return Scaffold(
      backgroundColor: const Color(0xFF4A7D8F), // Warna biru-teal elegan sesuai Mockup
      body: SafeArea(
        child: Stack(
          children: [
            // 1. PAGE VIEWER (SLIDER)
            PageView.builder(
              controller: _pageController,
              itemCount: steps.length,
              onPageChanged: (int page) {
                setState(() {
                  _currentPage = page;
                });
              },
              itemBuilder: (context, index) {
                return Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 40.0),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        "${index + 1}",
                        style: const TextStyle(fontSize: 80, fontWeight: FontWeight.bold, color: Colors.white),
                      ),
                      const SizedBox(height: 20),
                      // Cari bagian Text(steps[index]) dan ganti dengan ini:
RichText(
  textAlign: TextAlign.center,
  text: TextSpan(
    style: const TextStyle(
      fontSize: 22,
      fontWeight: FontWeight.w600,
      color: Colors.white,
      height: 1.5,
      fontFamily: 'Poppins', // Sesuaikan font lu
    ),
    children: _buildStepWithIcons(steps[index]),
  ),
),
                      const SizedBox(height: 50),
                      const Text("🍳 🥣 🧂", style: TextStyle(fontSize: 60)),
                    ],
                  ),
                );
              },
            ),

            // 2. TOMBOL BACK
            Positioned(
              top: 20, left: 20,
              child: IconButton(
                icon: const Icon(Icons.arrow_back_ios_new, color: Colors.white),
                onPressed: () => Navigator.pop(context),
              ),
            ),

            // 3. PAGE INDICATOR
            Positioned(
              bottom: 120, left: 0, right: 0,
              child: Row(
               mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(steps.length, (index) {
                  return AnimatedContainer(
                    duration: const Duration(milliseconds: 300),
                    margin: const EdgeInsets.symmetric(horizontal: 5),
                    height: 10,
                    width: _currentPage == index ? 25 : 10,
                    decoration: BoxDecoration(
                      color: _currentPage == index ? Colors.white : Colors.white.withOpacity(0.4),
                      borderRadius: BorderRadius.circular(5),
                    ),
                  );
                }),
              ),
            ),

            // 4. TOMBOL SELESAI MASAK
            if (_currentPage == steps.length - 1 && !_showSuccessAnimation)
              Positioned(
                bottom: 40, left: 40, right: 40,
                child: SizedBox(
                  height: 60,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.white,
                      foregroundColor: const Color(0xFF4A7D8F),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                      elevation: 5,
                    ),
                    onPressed: _isFinishing ? null : _finishCooking,
                    child: _isFinishing
                        ? const SizedBox(height: 25, width: 25, child: CircularProgressIndicator(color: Color(0xFF4A7D8F), strokeWidth: 3))
                        : const Text("Selesai & Dapatkan XP", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  ),
                ),
              ),

            // ==========================================
            // 5. ANIMASI OVERLAY XP (MUNCUL PAS SELESAI)
            // ==========================================
            if (_showSuccessAnimation)
              Positioned.fill(
                child: Container(
                  color: Colors.black.withOpacity(0.8), // Latar belakang gelap dramatis
                  child: TweenAnimationBuilder(
                    tween: Tween<double>(begin: 0.1, end: 1.0),
                    duration: const Duration(milliseconds: 800),
                    curve: Curves.elasticOut, // Efek mentul-mentul (bouncy)
                    builder: (context, scale, child) {
                      return Transform.scale(
                        scale: scale,
                        child: child,
                      );
                    },
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Text("🌟", style: TextStyle(fontSize: 120)),
                        const SizedBox(height: 20),
                        const Text(
                          "Masakan Sempurna!",
                          style: TextStyle(color: Colors.white, fontSize: 28, fontWeight: FontWeight.bold),
                        ),
                        const SizedBox(height: 15),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                          decoration: BoxDecoration(
                            color: Colors.amber.withOpacity(0.2),
                            borderRadius: BorderRadius.circular(20),
                            border: Border.all(color: Colors.amber, width: 2)
                          ),
                          child: Text(
                            "+${widget.recipe['xp']} XP",
                            style: const TextStyle(color: Colors.amber, fontSize: 35, fontWeight: FontWeight.bold),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
    
  }
  List<InlineSpan> _buildStepWithIcons(String step) {
  List<InlineSpan> spans = [];
  
  // Map kata kunci ke emoji
  final Map<String, String> emojiMap = {
    "telur": "🥚",
    "bawang": "🧄",
    "minyak": "🍶",
    "goreng": "🍳",
    "rebus": "🥣",
    "sawi": "🥬",
    "ayam": "🍗",
    "daging": "🥩",
    "nasi": "🍚",
    "sosis": "🌭",
    "mie": "🍜",
    "tahu": "🟨",
    "tempe": "🟫",
    "udang": "🦐",
    "ikan": "🐟",
    "garam": "🧂",
    "gula": "🍬",
    "cabai": "🌶️",
    "pedas": "🌶️",
    "kentang": "🥔",
    "wortel": "🥕",
    "susu": "🥛",
    "keju": "🧀",
    "roti": "🍞",
  };

  // Pecah kalimat berdasarkan spasi
  List<String> words = step.split(' ');

  for (int i = 0; i < words.length; i++) {
    String word = words[i];
    // Bersihkan tanda baca biar deteksi kata kuncinya akurat
    String cleanWord = word.toLowerCase().replaceAll(RegExp(r'[.,]'), '');

    spans.add(TextSpan(text: "$word "));

    // Jika kata kunci ketemu, tambahkan emoji di sampingnya
    if (emojiMap.containsKey(cleanWord)) {
      spans.add(
        TextSpan(
          text: "${emojiMap[cleanWord]} ",
          style: const TextStyle(fontSize: 26), // Emoji dibuat lebih gede dikit biar keren
        ),
      );
    }
  }

  return spans;
}
}