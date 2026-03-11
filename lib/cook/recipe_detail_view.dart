import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:lazychef/cook/cooking_mode_view.dart';
import 'package:lazychef/model/fridge_model.dart';
import 'package:lazychef/recipe/recipe_data_view.dart';
import 'package:lazychef/theme.dart';

class RecipeDetailScreen extends StatelessWidget {
  final Map<String, dynamic> recipe;
  final int missingCount;

  const RecipeDetailScreen({super.key, required this.recipe, required this.missingCount});

  @override
  Widget build(BuildContext context) {
    // Cek Kulkas User
    String? activeEmail = Hive.box('sessionBox').get('activeUserEmail');
    var fridgeBox = Hive.box<FridgeModel>('fridgeBox');
    
    List<String> userFridgeItems = fridgeBox.values
        .where((item) => item.userEmail == activeEmail)
        .map((item) => item.ingredientName)
        .toList();

    List<String> requiredIngredients = List<String>.from(recipe['ingredients']);
    List<String> steps = List<String>.from(recipe['steps']);

    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(
        children: [
          // 1. GAMBAR HEADER BESAR
        // 1. GAMBAR HEADER BESAR
          Positioned(
            top: 0, left: 0, right: 0,
            height: MediaQuery.of(context).size.height * 0.45,
            child: Image.network(
              recipe['img'], // Mengambil URL dari RecipeData
              fit: BoxFit.cover,
              loadingBuilder: (context, child, loadingProgress) {
                if (loadingProgress == null) return child;
                return Container(
                  color: Colors.grey[200],
                  child: const Center(child: CircularProgressIndicator()),
                );
              },
              errorBuilder: (context, error, stackTrace) {
                // Jika URL error, tampilkan gambar default dari asset
                return Image.asset(
                  "images/bg.jpg", 
                  fit: BoxFit.cover,
                );
              },
            ),
          ),
          
          // Tombol Back Melayang
          Positioned(
            top: 50, left: 20,
            child: InkWell(
              onTap: () => Navigator.pop(context),
              child: Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(color: Colors.black.withOpacity(0.3), shape: BoxShape.circle),
                child: const Icon(Icons.arrow_back_ios_new, color: Colors.white, size: 20),
              ),
            ),
          ),

          // 2. KONTEN DETAIL MELAYANG (Seperti Bottom Sheet)
          Positioned(
            top: MediaQuery.of(context).size.height * 0.4,
            left: 0, right: 0, bottom: 0,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 25),
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.vertical(top: Radius.circular(35)),
              ),
              child: SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Handle Bar
                    Center(
                      child: Container(width: 40, height: 5, decoration: BoxDecoration(color: Colors.grey[300], borderRadius: BorderRadius.circular(10))),
                    ),
                    const SizedBox(height: 20),

                    // Judul & Rating
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(recipe['name'], style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
                              const SizedBox(height: 5),
                              Row(
                                children: [
                                  Text("Level ${recipe['lv']} • Pemula", style: const TextStyle(color: Colors.grey, fontSize: 13)),
                                  const SizedBox(width: 10),
                                  const Icon(Icons.star, color: Color(0xFFF3C623), size: 16),
                                  const Icon(Icons.star, color: Color(0xFFF3C623), size: 16),
                                  const Icon(Icons.star, color: Color(0xFFF3C623), size: 16),
                                  const Icon(Icons.star, color: Color(0xFFF3C623), size: 16),
                                  const Icon(Icons.star_border, color: Colors.grey, size: 16),
                                ],
                              ),
                            ],
                          ),
                        ),
                        CircleAvatar(
                          backgroundColor: AppColors.primary.withOpacity(0.1),
                          child: const Text("👨‍🍳", style: TextStyle(fontSize: 20)),
                        ),
                      ],
                    ),
                    
                    const SizedBox(height: 15),
                    Text(recipe['desc'], style: TextStyle(color: Colors.grey[600], height: 1.5, fontSize: 14)),
                    
                    const SizedBox(height: 25),

                    // SECTION BAHAN-BAHAN (VIRTUAL KULKAS)
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text("Bahan-bahan (Virtual Kulkas)", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                        Row(
                          children: [
                            const Icon(Icons.access_time_rounded, color: Colors.green, size: 16),
                            const SizedBox(width: 4),
                            Text(recipe['time'], style: const TextStyle(color: Colors.green, fontWeight: FontWeight.bold, fontSize: 12)),
                          ],
                        )
                      ],
                    ),
                    const SizedBox(height: 15),

                    // GRID BAHAN DARI MASTER DATA
                    GridView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 4,
                        crossAxisSpacing: 10,
                        mainAxisSpacing: 10,
                        childAspectRatio: 0.75,
                      ),
                      itemCount: requiredIngredients.length,
                      itemBuilder: (context, index) {
                        String ingName = requiredIngredients[index];
                        // Cari data icon dari Master RecipeData
                        Map<String, String>? masterIng = RecipeData.allIngredients.firstWhere(
                          (el) => el['name'] == ingName, 
                          orElse: () => {"name": ingName, "img": "📦"}
                        );
                        
                        bool hasItem = userFridgeItems.contains(ingName);

                        return Container(
                          decoration: BoxDecoration(
                            color: hasItem ? const Color(0xFFF0F7F4) : Colors.grey[100],
                            borderRadius: BorderRadius.circular(15),
                            border: Border.all(color: hasItem ? Colors.green.withOpacity(0.3) : Colors.grey.withOpacity(0.2)),
                          ),
                          child: Stack(
                            children: [
                              Center(
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Text(masterIng['img']!, style: const TextStyle(fontSize: 24)),
                                    const SizedBox(height: 5),
                                    Text(ingName, textAlign: TextAlign.center, style: const TextStyle(fontSize: 9, fontWeight: FontWeight.bold)),
                                  ],
                                ),
                              ),
                              // Ceklis Hijau kalau ada di Kulkas
                              Positioned(
                                top: 5, right: 5,
                                child: Icon(
                                  hasItem ? Icons.check_circle : Icons.do_not_disturb_alt_rounded, 
                                  color: hasItem ? Colors.green : Colors.grey[400], 
                                  size: 16
                                ),
                              ),
                            ],
                          ),
                        );
                      },
                    ),

                    const SizedBox(height: 30),

                    // SECTION LANGKAH MASAK
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text("Langkah Masak (${steps.length} Step)", style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                        Text("+${recipe['xp']} XP", style: const TextStyle(color: AppColors.primary, fontWeight: FontWeight.bold)),
                      ],
                    ),
                    const SizedBox(height: 10),
                    // Hanya preview 1 langkah, sisanya pas di-klik "Mulai Masak"
                    Text("1. ${steps[0]}...", style: TextStyle(color: Colors.grey[600], fontSize: 13)),

                    const SizedBox(height: 100), // Spasi buat Floating Button
                  ],
                ),
              ),
            ),
          ),
          
          // 3. FLOATING BUTTON "MULAI MASAK" (Sesuai Mockup)
          Positioned(
            bottom: 30, left: 25, right: 25,
            child: Container(
              height: 60,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(30),
                boxShadow: [BoxShadow(color: AppColors.primary.withOpacity(0.3), blurRadius: 15, offset: const Offset(0, 5))],
              ),
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: missingCount == 0 ? AppColors.primary : Colors.grey[400],
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                  elevation: 0,
                ),
             onPressed: missingCount == 0 ? () {
                  // LEMPAR KE HALAMAN COOKING MODE
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => CookingModeScreen(recipe: recipe),
                    ),
                  );
                } : null,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Text("🍳", style: TextStyle(fontSize: 20)),
                    const SizedBox(width: 10),
                    Text(
                      missingCount == 0 ? "Mulai Masak" : "Kurang $missingCount Bahan", 
                      style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white)
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}