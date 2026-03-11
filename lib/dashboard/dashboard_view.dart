import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:lazychef/model/user_model.dart';
import 'package:lazychef/recipe/recipe_data_view.dart';
import 'package:lazychef/theme.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> with TickerProviderStateMixin {
  late TabController _tabController;
  UserModel? _currentUser;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
    _loadUserData();
  }

  // Ambil data user yang sedang login dari Hive
  void _loadUserData() {
    var sessionBox = Hive.box('sessionBox');
    var userBox = Hive.box<UserModel>('userBox');

    String? activeEmail = sessionBox.get('activeUserEmail');
    if (activeEmail != null) {
      setState(() {
        _currentUser = userBox.get(activeEmail);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        surfaceTintColor: Colors.white,
        leading: const Padding(
          padding: EdgeInsets.all(8.0),
          child: CircleAvatar(
            backgroundImage: AssetImage("images/onboarding1.png"),
          ),
        ),
        title: const Text(
          "Lazy Chef",
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        actions: [
          IconButton(
            onPressed: () {},
            icon: const Icon(
              Icons.notifications_none_rounded,
              color: Colors.black,
            ),
          ),
        ],
        bottom: TabBar(
          controller: _tabController,
          labelColor: Colors.black,
          unselectedLabelColor: Colors.grey,
          indicatorColor: AppColors.primary,
          indicatorWeight: 3,
          tabs: const [
            Tab(text: "Bumbu Dasar"),
            Tab(text: "Sayur"),
            Tab(text: "Protein"),
          ],
        ),
      ),
      body: _currentUser == null
          ? const Center(
              child: CircularProgressIndicator(color: AppColors.primary),
            )
          : SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // 1. CARD LEVEL (Ambil data asli Hive)
                  _buildLevelCard(),

                  const SizedBox(height: 25),

                  const Text(
                    "Bisa Masak Apa Hari Ini?",
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    "Makin banyak bahan di kulkasmu, makin banyak resep yang bisa kamu eksekusi.",
                    style: TextStyle(color: Colors.grey, fontSize: 14),
                  ),

                  const SizedBox(height: 25),

                  // 2. MAGIC SUGGESTIONS (Ambil dari RecipeData)
                  _buildSectionHeader("Magic suggestions"),
                  const SizedBox(height: 15),
                  _buildIngredientList(),

                  const SizedBox(height: 25),

                  // 3. RECIPE GRID (Filter berdasarkan Level User)
                  _buildSectionHeader("Level up resepmu"),
                  const SizedBox(height: 15),
                  _buildRecipeGrid(),
                ],
              ),
            ),
    );
  }

  Widget _buildLevelCard() {
    int userLv = _currentUser?.level ?? 1;
    String gelar = _currentUser?.gelar ?? "Koki Pemula";
    int xp = _currentUser?.xp ?? 0;

    // Logic sederhana: tiap 100 XP naik level (contoh)
    double progress = (xp % 100) / 100;

    return Row(
      children: [
        const CircleAvatar(
          radius: 35,
          backgroundImage: AssetImage("images/onboarding1.png"),
        ),
        const SizedBox(width: 15),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                "Gelar",
                style: TextStyle(color: Colors.grey, fontSize: 12),
              ),
              Text(
                "Lv $userLv - $gelar",
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),
              ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: LinearProgressIndicator(
                  value: progress == 0 ? 0.1 : progress,
                  minHeight: 6,
                  backgroundColor: AppColors.ingredientInactive,
                  valueColor: const AlwaysStoppedAnimation<Color>(
                    Color(0xFF2E5A88),
                  ),
                ),
              ),
              const SizedBox(height: 5),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    "Progress Bar XP",
                    style: TextStyle(fontSize: 10, color: Colors.grey),
                  ),
                  Text(
                    "$xp XP",
                    style: const TextStyle(fontSize: 10, color: Colors.grey),
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildSectionHeader(String title) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        const Icon(Icons.arrow_forward_ios_rounded, size: 16),
      ],
    );
  }

  Widget _buildIngredientList() {
    final ingredients = RecipeData.allIngredients;

    return SizedBox(
      height: 100,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: ingredients.length > 6
            ? 6
            : ingredients.length, // Tampilkan 6 teratas saja
        itemBuilder: (context, index) {
          final item = ingredients[index];
          return Container(
            width: 80,
            margin: const EdgeInsets.only(right: 12),
            decoration: BoxDecoration(
              color: const Color(0xFFF0F7F4),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: Colors.green.withOpacity(0.2)),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(item["img"]!, style: const TextStyle(fontSize: 30)),
                const SizedBox(height: 5),
                Text(
                  item["name"]!,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 10,
                    fontWeight: FontWeight.bold,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildRecipeGrid() {
    // Filter: Tampilkan resep yang levelnya <= level user saat ini
    final filteredRecipes = RecipeData.allRecipes
        .where((r) => r['lv'] <= (_currentUser?.level ?? 1))
        .toList();

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 15,
        mainAxisSpacing: 15,
        childAspectRatio: 0.85,
      ),
      itemCount: filteredRecipes.length,
      itemBuilder: (context, index) {
        final recipe = filteredRecipes[index];
        return GestureDetector(
          onTap: () {
            // Nanti di sini navigasi ke Detail Masak
            print("Masak ${recipe['name']}");
          },
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(16),
                  child: Stack(
                    children: [
                      Image.network(
                        recipe['img'],
                        width: double.infinity,
                        height: 200, // Sesuaikan tinggi card lu
                        fit: BoxFit.cover,
                        loadingBuilder: (context, child, loadingProgress) {
                          if (loadingProgress == null) return child;
                          return Container(
                            width: double.infinity,
                            height: 200,
                            color: Colors.grey[100],
                            child: const Center(
                              child: CircularProgressIndicator(),
                            ),
                          );
                        },
                        errorBuilder: (context, error, stackTrace) {
                          return Image.asset(
                            "images/bg.jpg", // Aset cadangan
                            width: double.infinity,
                            height: 200,
                            fit: BoxFit.cover,
                          );
                        },
                      ),
                      Positioned(
                        top: 8,
                        left: 8,
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            color: AppColors.primary,
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Text(
                            "Lv ${recipe['lv']}",
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 10,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 8),
              Text(
                recipe['name'],
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 14,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
              Text(
                recipe['time'],
                style: const TextStyle(color: Colors.grey, fontSize: 12),
              ),
            ],
          ),
        );
      },
    );
  }
}
