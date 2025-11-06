import 'package:flutter/material.dart';
import 'package:peaches/screen/realtime_screen.dart';
import 'screen/login_screen.dart';
import 'screen/register_screen.dart';


void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: '도매시장 실시간 분석',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primaryColor: const Color(0xFF198C4E),
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF198C4E)),
        useMaterial3: true,
      ),
      initialRoute: '/login',
      routes: {
        '/login': (_) => const LoginScreen(),
        '/register': (_) => const RegisterScreen(),
        '/search': (_) => const RealtimeMarketScreen(),
      },
    );
  }
}