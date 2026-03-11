import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:lazychef/cook/recipe_detail_view.dart';
import 'package:lazychef/model/fridge_model.dart';
import 'package:lazychef/model/user_model.dart';
import 'package:lazychef/recipe/recipe_data_view.dart';
import 'package:lazychef/theme.dart';

class RecipeListScreen extends StatefulWidget {
  const RecipeListScreen({super.key});

  @override
  State<RecipeListScreen> createState() => _RecipeListScreenState();
}

class _RecipeListScreenState extends State<RecipeListScreen> {
  int _currentUserLevel = 1;
  String? _activeEmail;

  @override
  void initState() {
    super.initState();
    _loadUserData();
  }

  void _loadUserData() {
    var sessionBox = Hive.box('sessionBox');
    _activeEmail = sessionBox.get('activeUserEmail');

    if (_activeEmail != null) {
      var userBox = Hive.box<UserModel>('userBox');
      var user = userBox.get(_activeEmail);
      if (user != null) {
        setState(() {
          _currentUserLevel = user.level;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primary,
      appBar: AppBar(
        title: const Text(
          "Daftar Resep",
          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
        ),
        backgroundColor: AppColors.primary,
        elevation: 0,
        centerTitle: true,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: ValueListenableBuilder(
        valueListenable: Hive.box<FridgeModel>('fridgeBox').listenable(),
        builder: (context, Box<FridgeModel> fridgeBox, _) {
          List<String> userFridgeItems = fridgeBox.values
              .where((item) => item.userEmail == _activeEmail)
              .map((item) => item.ingredientName)
              .toList();

          // --- LOGIKA FILTER/SORTIR ---
          // Kita buat list baru yang sudah diurutkan
          List<Map<String, dynamic>> sortedRecipes = List.from(RecipeData.allRecipes);
          
          sortedRecipes.sort((a, b) {
            bool isLockedA = _currentUserLevel < a['lv'];
            bool isLockedB = _currentUserLevel < b['lv'];
            
            int missingA = (a['ingredients'] as List).where((ing) => !userFridgeItems.contains(ing)).length;
            int missingB = (b['ingredients'] as List).where((ing) => !userFridgeItems.contains(ing)).length;

            bool readyA = missingA == 0 && !isLockedA;
            bool readyB = missingB == 0 && !isLockedB;

            // Prioritas 1: Siap Masak (ready)
            if (readyA && !readyB) return -1;
            if (!readyA && readyB) return 1;
            
            // Prioritas 2: Tidak Terkunci (isLocked)
            if (!isLockedA && isLockedB) return -1;
            if (isLockedA && !isLockedB) return 1;

            return 0;
          });

          return Container(
            decoration: const BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
            ),
            child: ListView.builder(
              padding: const EdgeInsets.all(20),
              itemCount: sortedRecipes.length,
              itemBuilder: (context, index) {
                final recipe = sortedRecipes[index];
                final bool isLocked = _currentUserLevel < recipe['lv'];

                List<String> requiredIngredients = List<String>.from(recipe['ingredients']);
                int missingCount = requiredIngredients
                    .where((ing) => !userFridgeItems.contains(ing))
                    .length;

                return _buildRecipeCard(recipe, isLocked, missingCount);
              },
            ),
          );
        },
      ),
    );
  }

  Widget _buildRecipeCard(Map<String, dynamic> recipe, bool isLocked, int missingCount) {
    bool readyToCook = missingCount == 0 && !isLocked;

    return Container(
      margin: const EdgeInsets.only(bottom: 15),
      decoration: BoxDecoration(
        color: isLocked ? Colors.grey.shade100 : Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: readyToCook ? Colors.green : Colors.grey.withOpacity(0.1),
          width: readyToCook ? 1.5 : 1,
        ),
        boxShadow: [
          if (!isLocked)
            BoxShadow(
              color: Colors.black.withOpacity(0.04),
              blurRadius: 10,
              offset: const Offset(0, 5),
            ),
        ],
      ),
      child: Stack(
        children: [
          ListTile(
            contentPadding: const EdgeInsets.all(15),
            // UKURAN IMAGE PATEN 65x65
            leading: SizedBox(
              width: 65,
              height: 65,
              child: ClipRRect(
                borderRadius: BorderRadius.circular(15),
                child: Image.network(
                  recipe['img'],
                  fit: BoxFit.cover, // FIT BOX COVER PATEN
                  loadingBuilder: (context, child, loadingProgress) {
                    if (loadingProgress == null) return child;
                    return Container(
                      color: Colors.grey[200],
                      child: const Center(child: CircularProgressIndicator(strokeWidth: 2)),
                    );
                  },
                  errorBuilder: (context, error, stackTrace) {
                    return Image.asset("images/bg.jpg", fit: BoxFit.cover);
                  },
                ),
              ),
            ),
            title: Text(
              recipe['name'],
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: isLocked ? Colors.grey : AppColors.textPrimary,
              ),
            ),
            subtitle: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 5),
                Text(
                  isLocked ? "Terbuka di Level ${recipe['lv']}" : recipe['desc'],
                  style: TextStyle(
                    fontSize: 12,
                    color: isLocked ? Colors.red.shade300 : Colors.grey[600],
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 8),
                if (!isLocked)
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                        decoration: BoxDecoration(
                          color: readyToCook ? Colors.green[50] : Colors.orange[50],
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(
                            color: readyToCook ? Colors.green.withOpacity(0.3) : Colors.orange.withOpacity(0.3),
                          ),
                        ),
                        child: Text(
                          readyToCook ? "✅ Siap Dimasak" : "⚠️ Kurang $missingCount Bahan",
                          style: TextStyle(
                            fontSize: 10,
                            fontWeight: FontWeight.bold,
                            color: readyToCook ? Colors.green[700] : Colors.orange[800],
                          ),
                        ),
                      ),
                      const Spacer(),
                      Text(
                        "+${recipe['xp']} XP",
                        style: const TextStyle(
                          color: AppColors.xpGold,
                          fontWeight: FontWeight.bold,
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
              ],
            ),
            onTap: isLocked
                ? null
                : () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => RecipeDetailScreen(
                          recipe: recipe,
                          missingCount: missingCount,
                        ),
                      ),
                    );
                  },
          ),
          if (isLocked)
            Positioned.fill(
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.5),
                  borderRadius: BorderRadius.circular(20),
                ),
              ),
            ),
        ],
      ),
    );
  }
}