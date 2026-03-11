import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:lazychef/model/fridge_model.dart';
import 'package:lazychef/recipe/recipe_data_view.dart';
import 'package:lazychef/theme.dart';
import 'package:intl/intl.dart';

class FridgeScreen extends StatefulWidget {
  const FridgeScreen({super.key});

  @override
  State<FridgeScreen> createState() => _FridgeScreenState();
}

class _FridgeScreenState extends State<FridgeScreen> with TickerProviderStateMixin {
  late TabController _tabController;
  late Box<FridgeModel> _fridgeBox;
  String? _activeEmail;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
    _fridgeBox = Hive.box<FridgeModel>('fridgeBox');
    _activeEmail = Hive.box('sessionBox').get('activeUserEmail');
  }

  // ==========================================
  // 1. DIALOG TAMBAH BAHAN (PREMIUM UI)
  // ==========================================
  void _showAddIngredientSheet() {
    Map<String, String>? selectedIngredient;
    int quantity = 1;
    DateTime selectedDate = DateTime.now().add(const Duration(days: 7));
    String activeFilter = "Bumbu Dasar";
    bool isSaving = false;

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent, // Agar rounded corner terlihat
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setModalState) {
            final filteredIngredients = RecipeData.allIngredients
                .where((item) => item['cat'] == activeFilter)
                .toList();

            return Container(
              padding: EdgeInsets.only(
                bottom: MediaQuery.of(context).viewInsets.bottom,
                left: 25, right: 25, top: 15
              ),
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.vertical(top: Radius.circular(35)),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Center(
                    child: Container(width: 50, height: 5, decoration: BoxDecoration(color: Colors.grey[300], borderRadius: BorderRadius.circular(10))),
                  ),
                  const SizedBox(height: 25),
                  const Text("Stok Bahan Baru", style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 20),
                  
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: ["Bumbu Dasar", "Sayur", "Protein"].map((cat) {
                        bool isCatSelected = activeFilter == cat;
                        return Padding(
                          padding: const EdgeInsets.only(right: 10),
                          child: ChoiceChip(
                            label: Text(cat),
                            selected: isCatSelected,
                            onSelected: (selected) => setModalState(() {
                              activeFilter = cat;
                              selectedIngredient = null;
                            }),
                            selectedColor: AppColors.primary.withOpacity(0.2),
                            backgroundColor: Colors.grey[100],
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                          ),
                        );
                      }).toList(),
                    ),
                  ),

                  const SizedBox(height: 20),
                  
                  SizedBox(
                    height: 100,
                    child: ListView.builder(
                      scrollDirection: Axis.horizontal,
                      itemCount: filteredIngredients.length,
                      itemBuilder: (context, index) {
                        final item = filteredIngredients[index];
                        bool isSelected = selectedIngredient == item;
                        return GestureDetector(
                          onTap: () => setModalState(() => selectedIngredient = item),
                          child: AnimatedContainer(
                            duration: const Duration(milliseconds: 300),
                            width: 85, margin: const EdgeInsets.only(right: 12),
                            decoration: BoxDecoration(
                              color: isSelected ? AppColors.primary.withOpacity(0.1) : Colors.grey[50],
                              borderRadius: BorderRadius.circular(20),
                              border: Border.all(color: isSelected ? AppColors.primary : Colors.transparent, width: 2),
                            ),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(item['img']!, style: const TextStyle(fontSize: 30)),
                                const SizedBox(height: 5),
                                Text(item['name']!, textAlign: TextAlign.center, style: const TextStyle(fontSize: 10)),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
                  ),

                  const SizedBox(height: 30),

                  Row(
                    children: [
                      _buildPopupInput(
                        title: "Jumlah",
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            IconButton(onPressed: () => setModalState(() => quantity > 1 ? quantity-- : null), icon: const Icon(Icons.remove_circle, color: Colors.grey)),
                            Text("$quantity", style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                            IconButton(onPressed: () => setModalState(() => quantity++), icon: const Icon(Icons.add_circle, color: AppColors.primary)),
                          ],
                        ),
                      ),
                      const SizedBox(width: 20),
                      _buildPopupInput(
                        title: "Kadaluarsa",
                        child: InkWell(
                          onTap: () async {
                            final picked = await showDatePicker(context: context, initialDate: selectedDate, firstDate: DateTime.now(), lastDate: DateTime.now().add(const Duration(days: 365)));
                            if (picked != null) setModalState(() => selectedDate = picked);
                          },
                          child: Row(
                            children: [
                              const Icon(Icons.calendar_month, size: 18, color: Colors.grey),
                              const SizedBox(width: 8),
                              Text(DateFormat('dd MMM').format(selectedDate), style: const TextStyle(fontWeight: FontWeight.bold)),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 40),

                  SizedBox(
                    width: double.infinity, height: 60,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(backgroundColor: AppColors.primary, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)), elevation: 0),
                      onPressed: (selectedIngredient == null || isSaving) ? null : () async {
                        setModalState(() => isSaving = true);
                        await Future.delayed(const Duration(seconds: 1));
                        final newItem = FridgeModel(
                          userEmail: _activeEmail!,
                          ingredientName: selectedIngredient!['name']!,
                          icon: selectedIngredient!['img']!,
                          quantity: quantity,
                          expiryDate: selectedDate,
                          category: selectedIngredient!['cat']!,
                        );
                        await _fridgeBox.put("${_activeEmail}_${newItem.ingredientName}", newItem);
                        if (!mounted) return;
                        setModalState(() => isSaving = false);
                        Navigator.pop(context);
                      },
                      child: isSaving 
                        ? const SizedBox(height: 25, width: 25, child: CircularProgressIndicator(color: Colors.white, strokeWidth: 3))
                        : const Text("Simpan ke Kulkas", style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
                    ),
                  ),
                  const SizedBox(height: 35),
                ],
              ),
            );
          },
        );
      },
    );
  }

  // ==========================================
  // 2. QUICK EDIT DIALOG (MODERN BOTTOM SHEET)
  // ==========================================
  void _showEditIngredientSheet(FridgeModel item) {
    int currentQty = item.quantity;
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (context) => StatefulBuilder(
        builder: (context, setDialogState) => Container(
          padding: const EdgeInsets.all(25),
          decoration: const BoxDecoration(
            color: Colors.white, // Surface Putih Bersih
            borderRadius: BorderRadius.vertical(top: Radius.circular(35)),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(width: 40, height: 4, decoration: BoxDecoration(color: Colors.grey[300], borderRadius: BorderRadius.circular(10))),
              const SizedBox(height: 20),
              Text("Atur Stok ${item.ingredientName}", style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              const SizedBox(height: 25),
              
              // Tampilan Icon Bahan
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(color: Colors.grey[50], shape: BoxShape.circle),
                child: Text(item.icon, style: const TextStyle(fontSize: 50)),
              ),
              const SizedBox(height: 25),
              
              // Input Quantity Modern
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                decoration: BoxDecoration(
                  color: Colors.grey[100],
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    IconButton(
                      onPressed: () => setDialogState(() => currentQty > 1 ? currentQty-- : null), 
                      icon: const Icon(Icons.remove_circle, color: Colors.grey, size: 35)
                    ),
                    Text("$currentQty", style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold)),
                    IconButton(
                      onPressed: () => setDialogState(() => currentQty++), 
                      icon: const Icon(Icons.add_circle, color: AppColors.primary, size: 35)
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 35),
              
              // Action Buttons
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      style: OutlinedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 18),
                        side: const BorderSide(color: Colors.red),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
                      ),
                      onPressed: () async { 
                        await item.delete(); 
                        if (!mounted) return;
                        Navigator.pop(context); 
                      }, 
                      child: const Text("Hapus Bahan", style: TextStyle(color: Colors.red, fontWeight: FontWeight.bold))
                    ),
                  ),
                  const SizedBox(width: 15),
                  Expanded(
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 18),
                        backgroundColor: AppColors.primary,
                        elevation: 0,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
                      ),
                      onPressed: () async {
                        item.quantity = currentQty;
                        await item.save();
                        if (!mounted) return;
                        Navigator.pop(context);
                      },
                      child: const Text("Simpan", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 15),
            ],
          ),
        ),
      ),
    );
  }

  // ==========================================
  // 3. MAIN UI
  // ==========================================
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white, // Surface Putih Bersih
      appBar: AppBar(
        backgroundColor: Colors.white, elevation: 0,
        title: const Text("KulkasKu", style: TextStyle(color: AppColors.textPrimary, fontWeight: FontWeight.bold)),
        centerTitle: true,
        bottom: TabBar(
          controller: _tabController,
          labelColor: AppColors.primary, unselectedLabelColor: Colors.grey,
          indicatorColor: AppColors.primary, indicatorWeight: 4, indicatorSize: TabBarIndicatorSize.label,
          tabs: const [Tab(text: "Bumbu Dasar"), Tab(text: "Sayur"), Tab(text: "Protein")],
        ),
      ),
      body: ValueListenableBuilder(
        valueListenable: _fridgeBox.listenable(),
        builder: (context, Box<FridgeModel> box, _) {
          return TabBarView(
            controller: _tabController,
            children: [
              _buildIngredientGrid("Bumbu Dasar", box), 
              _buildIngredientGrid("Sayur", box), 
              _buildIngredientGrid("Protein", box)
            ],
          );
        }
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _showAddIngredientSheet,
        backgroundColor: AppColors.textPrimary,
        icon: const Icon(Icons.add_rounded, color: Colors.white),
        label: const Text("Tambah Bahan", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
      ),
    );
  }

  Widget _buildIngredientGrid(String category, Box<FridgeModel> box) {
    final userIngredients = box.values.where((item) => item.userEmail == _activeEmail && item.category == category).toList();
    if (userIngredients.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.inventory_2_outlined, size: 60, color: Colors.grey[300]),
            const SizedBox(height: 15),
            const Text("Kulkas kosong, Chef!", style: TextStyle(color: Colors.grey)),
          ],
        ),
      );
    }

    return GridView.builder(
      padding: const EdgeInsets.all(20),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3, 
        crossAxisSpacing: 15, 
        mainAxisSpacing: 15, 
        childAspectRatio: 0.75
      ),
      itemCount: userIngredients.length,
      itemBuilder: (context, index) => _buildIngredientCard(userIngredients[index]),
    );
  }

  Widget _buildIngredientCard(FridgeModel item) {
    int daysLeft = item.expiryDate.difference(DateTime.now()).inDays;
    bool isUrgent = daysLeft < 3;
    return Container(
      decoration: BoxDecoration(
        color: Colors.white, 
        borderRadius: BorderRadius.circular(24),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.03), blurRadius: 10, offset: const Offset(0, 5))],
        border: Border.all(color: isUrgent ? Colors.red.withOpacity(0.2) : Colors.grey.withOpacity(0.05)),
      ),
      child: Stack(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 12),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Row(mainAxisAlignment: MainAxisAlignment.end, children: [
                  Container(
                    margin: const EdgeInsets.only(right: 35),
                    padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                    decoration: BoxDecoration(color: AppColors.primary.withOpacity(0.1), borderRadius: BorderRadius.circular(8)),
                    child: Text("${item.quantity}x", style: const TextStyle(fontSize: 9, fontWeight: FontWeight.bold, color: AppColors.primary)),
                  ),
                ]),
                Text(item.icon, style: const TextStyle(fontSize: 35)),
                const SizedBox(height: 8),
                Text(item.ingredientName, style: const TextStyle(fontSize: 11, fontWeight: FontWeight.bold)),
                const SizedBox(height: 4),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                  decoration: BoxDecoration(color: isUrgent ? Colors.red[50] : Colors.green[50], borderRadius: BorderRadius.circular(10)),
                  child: Text(daysLeft < 0 ? "Basi" : "$daysLeft Hari", style: TextStyle(fontSize: 9, color: isUrgent ? Colors.red : Colors.green[700], fontWeight: FontWeight.bold)),
                ),
              ],
            ),
          ),
          Positioned(
            top: 5, right: 0,
            child: PopupMenuButton<String>(
              icon: const Icon(Icons.more_vert, size: 18, color: Colors.grey),
              elevation: 4,
              color: Colors.white,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
              onSelected: (val) => val == 'edit' ? _showEditIngredientSheet(item) : item.delete(),
              itemBuilder: (context) => [
                const PopupMenuItem(value: 'edit', child: Row(children: [Icon(Icons.edit_outlined, size: 18), SizedBox(width: 8), Text("Edit Stok")])),
                const PopupMenuItem(value: 'delete', child: Row(children: [Icon(Icons.delete_outline, size: 18, color: Colors.red), SizedBox(width: 8), Text("Hapus", style: TextStyle(color: Colors.red))])),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPopupInput({required String title, required Widget child}) {
    return Expanded(
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
        const SizedBox(height: 10),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 2), 
          decoration: BoxDecoration(color: Colors.grey[100], borderRadius: BorderRadius.circular(15)), 
          child: child
        ),
      ]),
    );
  }
}