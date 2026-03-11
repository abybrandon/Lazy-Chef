import 'package:flutter/material.dart';
import 'package:flutter_native_splash/flutter_native_splash.dart';
import 'package:lazychef/main_navigation_view.dart';
import 'package:lazychef/model/fridge_model.dart';
import 'package:lazychef/model/user_model.dart';
import 'package:lazychef/onboarding/onboarding_view.dart';
import 'package:lazychef/theme.dart';
import 'package:hive_flutter/hive_flutter.dart';

void main() async {
  WidgetsBinding widgetsBinding = WidgetsFlutterBinding.ensureInitialized();
  // Nahan splash screen
  FlutterNativeSplash.preserve(widgetsBinding: widgetsBinding);
  WidgetsFlutterBinding.ensureInitialized();
  await Hive.initFlutter();

  // 1. Registrasi Adapter (PENTING: Urutan TypeId harus pas)
  if (!Hive.isAdapterRegistered(0)) Hive.registerAdapter(UserModelAdapter());
  if (!Hive.isAdapterRegistered(1)) Hive.registerAdapter(FridgeModelAdapter());

  // 2. Buka semua Box
  await Hive.openBox<UserModel>('userBox');
  await Hive.openBox<FridgeModel>('fridgeBox'); // Ini yang tadi ketinggalan
  await Hive.openBox('sessionBox');
  await Hive.openBox('historyBox'); // Tambahin ini di main()
// TRIGGER DATA DUMMY GOOGLE DI SINI
  await setupGoogleReviewerAccount();
  await Future.delayed(const Duration(seconds: 1));
  FlutterNativeSplash.remove();
  
  runApp(const LazyChefApp());
}

Future<void> setupGoogleReviewerAccount() async {
  var userBox = Hive.box<UserModel>('userBox');
  var fridgeBox = Hive.box<FridgeModel>('fridgeBox');
  var historyBox = Hive.box('historyBox');

  String reviewerEmail = "admin@lazychef.id";

  // 1. BUAT AKUN LEVEL 5 (SULTAN)
  if (!userBox.containsKey(reviewerEmail)) {
    await userBox.put(reviewerEmail, UserModel(
      name: "Admin Account",
      email: reviewerEmail,
      password: "password123",
      level: 5,
      gelar: "Master Chef Internasional",
      xp: 1250,
    ));

    // 2. ISI KULKAS (SEMUA BAHAN UNTUK RESEP LEVEL 5)
    // Kita isi bahan buat Nasi Biryani & Beef Steak biar mereka bisa langsung 'Mulai Masak'
    List<FridgeModel> dummyIngredients = [
      FridgeModel(userEmail: reviewerEmail, ingredientName: "Daging Sapi", icon: "🥩", quantity: 5, expiryDate: DateTime.now().add(const Duration(days: 10)), category: "Protein"),
      FridgeModel(userEmail: reviewerEmail, ingredientName: "Ikan Salmon", icon: "🐟", quantity: 3, expiryDate: DateTime.now().add(const Duration(days: 5)), category: "Protein"),
      FridgeModel(userEmail: reviewerEmail, ingredientName: "Daging Kambing", icon: "🍖", quantity: 2, expiryDate: DateTime.now().add(const Duration(days: 7)), category: "Protein"),
      FridgeModel(userEmail: reviewerEmail, ingredientName: "Nasi Putih", icon: "🍚", quantity: 10, expiryDate: DateTime.now().add(const Duration(days: 30)), category: "Bumbu Dasar"),
      FridgeModel(userEmail: reviewerEmail, ingredientName: "Jahe", icon: "🫚", quantity: 5, expiryDate: DateTime.now().add(const Duration(days: 14)), category: "Bumbu Dasar"),
      FridgeModel(userEmail: reviewerEmail, ingredientName: "Margarin", icon: "🧈", quantity: 2, expiryDate: DateTime.now().add(const Duration(days: 20)), category: "Bumbu Dasar"),
      FridgeModel(userEmail: reviewerEmail, ingredientName: "Kentang", icon: "🥔", quantity: 8, expiryDate: DateTime.now().add(const Duration(days: 15)), category: "Sayur"),
      FridgeModel(userEmail: reviewerEmail, ingredientName: "Bawang Putih", icon: "🧄", quantity: 10, expiryDate: DateTime.now().add(const Duration(days: 20)), category: "Bumbu Dasar"),
      FridgeModel(userEmail: reviewerEmail, ingredientName: "Garam", icon: "🧂", quantity: 1, expiryDate: DateTime.now().add(const Duration(days: 100)), category: "Bumbu Dasar"),
    ];

    for (var item in dummyIngredients) {
      await fridgeBox.put("${reviewerEmail}_${item.ingredientName}", item);
    }

    // 3. ISI HISTORY MASAK (BIAR LOG AKTIVITAS GAK KOSONG)
    List<Map<String, dynamic>> dummyHistory = [
      {
        'userEmail': reviewerEmail,
        'recipeName': 'Orak Arik Telur',
        'date': DateTime.now().subtract(const Duration(days: 2)).toIso8601String(),
        'xpEarned': 50,
      },
      {
        'userEmail': reviewerEmail,
        'recipeName': 'Sapi Lada Hitam',
        'date': DateTime.now().subtract(const Duration(days: 1)).toIso8601String(),
        'xpEarned': 450,
      },
    ];

    for (var h in dummyHistory) {
      await historyBox.add(h);
    }
    
    print("Data Google Reviewer Berhasil Dibuat!");
  }
}

class LazyChefApp extends StatelessWidget {
  const LazyChefApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'LazyChef',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        scaffoldBackgroundColor: AppColors.background,
        primaryColor: AppColors.primary,
        fontFamily: 'Segoe UI', // Bisa diganti Poppins atau Roboto biar makin elegan
      ),
      home: const OnboardingScreen(),
    );
  }
}