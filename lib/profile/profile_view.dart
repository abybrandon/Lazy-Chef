import 'dart:io';
import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:image_picker/image_picker.dart';
import 'package:lazychef/cook/activity_log_view.dart';
import 'package:lazychef/model/fridge_model.dart';
import 'package:lazychef/model/user_model.dart';
import 'package:lazychef/authentication/login_view.dart';
import 'package:lazychef/theme.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  UserModel? _user;
  int _totalCooked = 0;
  bool _isLoggingOut = false;
  bool _isUpdating = false; // Loading untuk update profil
  final TextEditingController _nameController = TextEditingController();
  final ImagePicker _picker = ImagePicker();

  @override
  void initState() {
    super.initState();
    _loadProfileData();
  }

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }

  // ==========================================
  // DATA LOGIC
  // ==========================================

  void _loadProfileData() {
    String? activeEmail = Hive.box('sessionBox').get('activeUserEmail');
    if (activeEmail != null) {
      _user = Hive.box<UserModel>('userBox').get(activeEmail);
      var historyBox = Hive.box('historyBox');
      _totalCooked = historyBox.values
          .where((h) => h['userEmail'] == activeEmail)
          .length;
      setState(() {});
    }
  }

  // ==========================================
  // IMAGE PICKER LOGIC
  // ==========================================

  Future<void> _pickImage() async {
    final XFile? image = await _picker.pickImage(
      source: ImageSource.gallery,
      imageQuality: 50,
    );

    if (image != null) {
      setState(() => _isUpdating = true);

      // Delay sedikit agar loading terlihat premium
      await Future.delayed(const Duration(milliseconds: 800));

      setState(() {
        _user!.profileImagePath = image.path;
      });
      await Hive.box<UserModel>('userBox').put(_user!.email, _user!);

      setState(() => _isUpdating = false);

      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Foto profil berhasil diperbarui!"),
          backgroundColor: Color(0xFF4A8B9D),
        ),
      );
    }
  }

  // ==========================================
  // DIALOGS & ACTIONS
  // ==========================================

  void _showEditNameDialog() {
    _nameController.text = _user!.name;
    showDialog(
      context: context,
      builder: (context) => Dialog(
        backgroundColor: Colors.transparent,
        child: Container(
          padding: const EdgeInsets.all(25),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(30),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text(
                "Ganti Nama Koki",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 20),
              TextField(
                controller: _nameController,
                decoration: InputDecoration(
                  hintText: "Nama baru...",
                  filled: true,
                  fillColor: Colors.grey[100],
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(15),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),
              const SizedBox(height: 25),
              Row(
                children: [
                  Expanded(
                    child: TextButton(
                      onPressed: () => Navigator.pop(context),
                      child: const Text(
                        "Batal",
                        style: TextStyle(color: Colors.grey),
                      ),
                    ),
                  ),
                  Expanded(
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF4A8B9D),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(15),
                        ),
                      ),
                      onPressed: () async {
                        if (_nameController.text.isNotEmpty) {
                          Navigator.pop(context); // Tutup dialog
                          setState(() => _isUpdating = true);

                          await Future.delayed(
                            const Duration(milliseconds: 800),
                          );

                          _user!.name = _nameController.text;
                          await Hive.box<UserModel>(
                            'userBox',
                          ).put(_user!.email, _user!);

                          setState(() => _isUpdating = false);
                        }
                      },
                      child: const Text(
                        "Simpan",
                        style: TextStyle(color: Colors.white),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _handleDeleteAccount() async {
    showDialog(
      context: context,
      builder: (context) => Dialog(
        backgroundColor: Colors.transparent,
        insetPadding: const EdgeInsets.symmetric(horizontal: 30),
        child: Container(
          padding: const EdgeInsets.all(25),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(30),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.1),
                blurRadius: 20,
                offset: const Offset(0, 10),
              ),
            ],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                padding: const EdgeInsets.all(15),
                decoration: BoxDecoration(
                  color: Colors.red.shade50,
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.delete_forever_rounded,
                  color: Colors.red,
                  size: 40,
                ),
              ),
              const SizedBox(height: 20),
              const Text(
                "Hapus Akun?",
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF1E293B),
                ),
              ),
              const SizedBox(height: 12),
              Text(
                "Semua data masak, XP, dan level lu bakal hilang selamanya dari dapur LazyChef. Yakin nih, Chef?",
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Colors.grey[600],
                  fontSize: 14,
                  height: 1.5,
                ),
              ),
              const SizedBox(height: 30),
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      style: OutlinedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 15),
                        side: BorderSide(color: Colors.grey.shade300),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(15),
                        ),
                      ),
                      onPressed: () => Navigator.pop(context),
                      child: const Text(
                        "Gak Jadi",
                        style: TextStyle(
                          color: Colors.grey,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 15),
                        backgroundColor: Colors.red,
                        elevation: 0,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(15),
                        ),
                      ),
                      // Ganti bagian onPressed di tombol hapus akun:
                      onPressed: () async {
                        // 1. Simpan referensi navigator SEBELUM proses await
                        final navigator = Navigator.of(context);

                        // 2. Tutup dialog hapus akun
                        navigator.pop();

                        setState(() => _isLoggingOut = true);

                        String email = _user!.email;

                        // Proses hapus-hapus data (Await)
                        await Hive.box<UserModel>('userBox').delete(email);

                        var historyBox = Hive.box('historyBox');
                        var keysToDel = historyBox.keys.where((k) {
                          var v = historyBox.get(k);
                          return v != null && v['userEmail'] == email;
                        }).toList();
                        for (var k in keysToDel) {
                          await historyBox.delete(k);
                        }

                        var fridgeBox = Hive.box<FridgeModel>('fridgeBox');
                        var fridgeKeys = fridgeBox.keys
                            .where((k) => k.toString().startsWith("${email}_"))
                            .toList();
                        for (var k in fridgeKeys) {
                          await fridgeBox.delete(k);
                        }

                        await Hive.box('sessionBox').delete('activeUserEmail');

                        // Beri delay estetik
                        await Future.delayed(const Duration(seconds: 1));

                        // 3. Cek apakah widget masih ada
                        if (!mounted) return;

                        // 4. Pakai referensi navigator yang sudah kita simpan di awal
                        navigator.pushAndRemoveUntil(
                          MaterialPageRoute(
                            builder: (context) => const LoginScreen(),
                          ),
                          (route) => false,
                        );
                      },
                      child: const Text(
                        "Ya, Hapus",
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _handleLogout() async {
    setState(() => _isLoggingOut = true);
    await Future.delayed(const Duration(milliseconds: 1500));
    await Hive.box('sessionBox').delete('activeUserEmail');
    if (!mounted) return;
    Navigator.of(context).pushAndRemoveUntil(
      MaterialPageRoute(builder: (context) => const LoginScreen()),
      (route) => false,
    );
  }

  // ==========================================
  // UI BUILDER
  // ==========================================

  @override
  Widget build(BuildContext context) {
    if (_user == null) {
      return const Scaffold(
        body: Center(
          child: CircularProgressIndicator(color: Color(0xFF4A8B9D)),
        ),
      );
    }

    double progress = (_user!.xp % 100) / 100;
    if (progress == 0 && _user!.xp > 0) progress = 1.0;

    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),
      body: Stack(
        children: [
          // 1. Gradient Background
          Container(
            height: MediaQuery.of(context).size.height * 0.4,
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [Color(0xFF4A8B9D), Color(0xFF7CB1BD)],
              ),
            ),
          ),

          // 2. Main Content
          SingleChildScrollView(
            child: Column(
              children: [
                const SizedBox(height: 80),

                // Foto Profil Section
                Center(
                  child: Column(
                    children: [
                      GestureDetector(
                        onTap: _pickImage,
                        child: Stack(
                          alignment: Alignment.bottomRight,
                          children: [
                            Container(
                              padding: const EdgeInsets.all(4),
                              decoration: const BoxDecoration(
                                color: Colors.white,
                                shape: BoxShape.circle,
                              ),
                              child: CircleAvatar(
                                radius: 55,
                                backgroundColor: Colors.grey[200],
                                backgroundImage: _user!.profileImagePath != null
                                    ? FileImage(File(_user!.profileImagePath!))
                                          as ImageProvider
                                    : const AssetImage(
                                        "images/onboarding1.png",
                                      ),
                              ),
                            ),
                            Container(
                              padding: const EdgeInsets.all(6),
                              decoration: const BoxDecoration(
                                color: Color(0xFF4A8B9D),
                                shape: BoxShape.circle,
                              ),
                              child: const Icon(
                                Icons.camera_alt,
                                color: Colors.white,
                                size: 16,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 10),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            _user!.name,
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 22,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(width: 8),
                          GestureDetector(
                            onTap: _showEditNameDialog,
                            child: Icon(
                              Icons.edit_note_rounded,
                              color: Colors.white.withOpacity(0.8),
                              size: 24,
                            ),
                          ),
                        ],
                      ),
                      Text(
                        _user!.email,
                        style: TextStyle(
                          color: Colors.white.withOpacity(0.8),
                          fontSize: 13,
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 25),

                // Main Card
                Container(
                  width: double.infinity,
                  margin: const EdgeInsets.symmetric(horizontal: 20),
                  padding: const EdgeInsets.all(25),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(30),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.05),
                        blurRadius: 20,
                        offset: const Offset(0, 10),
                      ),
                    ],
                  ),
                  child: Column(
                    children: [
                      const Text(
                        "Gelar Koki",
                        style: TextStyle(color: Colors.grey, fontSize: 12),
                      ),
                      const SizedBox(height: 5),
                      Text(
                        "Lv ${_user!.level} - ${_user!.gelar}",
                        style: const TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF1E293B),
                        ),
                      ),
                      const SizedBox(height: 8),

                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: List.generate(
                          5,
                          (index) => Icon(
                            Icons.star,
                            color: index < _user!.level
                                ? const Color(0xFFF3C623)
                                : Colors.grey.shade200,
                            size: 20,
                          ),
                        ),
                      ),

                      const SizedBox(height: 30),

                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          _buildStatBox("${_user!.xp}", "Total XP"),
                          _buildStatBox("$_totalCooked", "Masakan"),
                          _buildStatBox("${_user!.level * 2}", "Medali"),
                        ],
                      ),

                      const SizedBox(height: 35),

                      _buildHeaderSection(
                        "Statistik Progres",
                        "${(_user!.xp % 100).toInt()}/100 XP",
                      ),
                      const SizedBox(height: 12),
                      ClipRRect(
                        borderRadius: BorderRadius.circular(10),
                        child: LinearProgressIndicator(
                          value: progress,
                          minHeight: 10,
                          backgroundColor: const Color(0xFFF1F5F9),
                          valueColor: const AlwaysStoppedAnimation<Color>(
                            Color(0xFF2E5A88),
                          ),
                        ),
                      ),

                      const SizedBox(height: 35),

                      _buildHeaderSection("Riwayat Pencapaian", "Lihat Semua"),
                      const SizedBox(height: 15),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [
                          _buildBadge("🎖️", Colors.blue.shade50),
                          _buildBadge("🥈", Colors.red.shade50),
                          _buildBadge("🥇", Colors.orange.shade50),
                          _buildBadge("🥉", Colors.grey.shade100),
                        ],
                      ),

                      const SizedBox(height: 30),
                      const Divider(
                        height: 40,
                        thickness: 1,
                        color: Color(0xFFF1F5F9),
                      ),

                      // MENU ACTIONS
                      _buildMenuAction(
                        icon: Icons.history_rounded,
                        title: "Log Aktivitas Masak",
                        color: Colors.orange,
                        onTap: () => Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const ActivityLogScreen(),
                          ),
                        ),
                      ),
                      _buildMenuAction(
                        icon: Icons.person_outline_rounded,
                        title: "Ganti Nama Koki",
                        color: Colors.blueGrey,
                        onTap: _showEditNameDialog,
                      ),
                      _buildMenuAction(
                        icon: Icons.logout_rounded,
                        title: "Keluar Akun",
                        color: Colors.red,
                        isLogout: true,
                        onTap: _isLoggingOut ? () {} : _handleLogout,
                      ),
                      _buildMenuAction(
                        icon: Icons.delete_forever_rounded,
                        title: "Hapus Akun",
                        color: Colors.redAccent,
                        onTap: _handleDeleteAccount,
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 100),
              ],
            ),
          ),

          // LOADING OVERLAY (Logout & Updating)
          if (_isLoggingOut || _isUpdating)
            Positioned.fill(
              child: Container(
                color: Colors.black.withOpacity(0.5),
                child: Center(
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 40,
                      vertical: 30,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const CircularProgressIndicator(
                          color: Color(0xFF4A8B9D),
                        ),
                        const SizedBox(height: 20),
                        Text(
                          _isLoggingOut
                              ? "Mengakhiri Sesi..."
                              : "Menyimpan Data...",
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                          ),
                        ),
                        Text(
                          _isLoggingOut
                              ? "Sampai jumpa lagi, Chef!"
                              : "Memperbarui profil kamu...",
                          style: TextStyle(
                            color: Colors.grey[600],
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }

  // ==========================================
  // HELPERS (REUSABLE WIDGETS)
  // ==========================================

  Widget _buildStatBox(String value, String label) {
    return Container(
      width: 85,
      padding: const EdgeInsets.symmetric(vertical: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          Text(
            value,
            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
          ),
          Text(label, style: const TextStyle(color: Colors.grey, fontSize: 10)),
        ],
      ),
    );
  }

  Widget _buildHeaderSection(String title, String trailing) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
        ),
        Text(
          trailing,
          style: const TextStyle(
            color: Color(0xFF2E5A88),
            fontSize: 13,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }

  Widget _buildBadge(String emoji, Color bgColor) {
    return Container(
      height: 55,
      width: 55,
      decoration: BoxDecoration(color: bgColor, shape: BoxShape.circle),
      child: Center(child: Text(emoji, style: const TextStyle(fontSize: 24))),
    );
  }

  Widget _buildMenuAction({
    required IconData icon,
    required String title,
    required Color color,
    required VoidCallback onTap,
    bool isLogout = false,
  }) {
    return ListTile(
      onTap: onTap,
      contentPadding: EdgeInsets.zero,
      leading: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: color.withOpacity(0.1),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Icon(icon, color: color, size: 22),
      ),
      title: Text(
        title,
        style: TextStyle(
          fontSize: 15,
          fontWeight: FontWeight.w600,
          color: isLogout ? Colors.red : Colors.black87,
        ),
      ),
      trailing: const Icon(
        Icons.arrow_forward_ios_rounded,
        size: 14,
        color: Colors.grey,
      ),
    );
  }
}
