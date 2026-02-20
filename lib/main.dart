import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:hive_flutter/hive_flutter.dart';

import 'screens/home_screen.dart';
import 'screens/materi_screen.dart';
import 'screens/pencapaian_screen.dart';
import 'screens/profil_screen.dart';
import 'screens/login_screen.dart'; // Pastikan buat file ini
import 'features/robot_game/robot_game_screen.dart';

void main() async {
  // 1. Pastikan binding sudah siap
  WidgetsFlutterBinding.ensureInitialized();
  
  // 2. Inisialisasi Hive
  await Hive.initFlutter();
  await Hive.openBox('userBox');
  await Hive.openBox('questBox');

  // 3. Jalankan App
  runApp(const ProviderScope(child: MyApp()));
}

class MyApp extends ConsumerWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Ambil status login dari Hive secara langsung untuk router
    final userBox = Hive.box('userBox');
    final bool isLoggedIn = userBox.get('isLoggedIn', defaultValue: false);

    final router = GoRouter(
      // Jika belum login, arahkan ke /login
      initialLocation: isLoggedIn ? '/' : '/login', 
      routes: [
        GoRoute(path: '/login', builder: (c, s) => const LoginScreen()),
        GoRoute(path: '/', builder: (c, s) => const HomeScreen()),
        GoRoute(path: '/materi', builder: (c, s) => const MateriScreen()),
        GoRoute(path: '/pencapaian', builder: (c, s) => const AchievementScreen()),
        GoRoute(path: '/profil', builder: (c, s) => const ProfilScreen()),
        GoRoute(path: '/robot', builder: (c, s) => const RobotGameScreen()),
      ],
    );

    return MaterialApp.router(
      debugShowCheckedModeBanner: false,
      title: 'Game Kids',
      theme: ThemeData(
        brightness: Brightness.dark, // Tema gelap biar konsisten
        useMaterial3: true,
        colorSchemeSeed: Colors.teal,
      ),
      routerConfig: router,
    );
  }
}