import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'features/auth/presentation/login_screen.dart';

void main() {
  runApp(
    const ProviderScope(
      child: WeDecorApp(),
    ),
  );
}

class WeDecorApp extends StatelessWidget {
  const WeDecorApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'We Decor Enquiries',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF6750A4), // Material 3 purple
          brightness: Brightness.light,
        ),
        useMaterial3: true,
      ),
      home: const LoginScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}

