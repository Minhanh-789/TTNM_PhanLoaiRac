import 'package:flutter/material.dart';

import 'screens/main_shell.dart';
import 'screens/splash_screen.dart';
import 'theme/app_theme.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const PhanLoaiRacApp());
}

class PhanLoaiRacApp extends StatelessWidget {
  const PhanLoaiRacApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Phân loại rác',
      debugShowCheckedModeBanner: false,
      theme: buildAppTheme(),

      // 👇 luôn start từ splash
      initialRoute: '/',

      routes: {
        '/': (_) => const SplashScreen(),
        '/main': (_) => const MainShell(),
      },
    );
  }
}