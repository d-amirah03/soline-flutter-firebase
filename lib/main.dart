import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'pages/home_page.dart';
import 'pages/login_page.dart';
import 'pages/register_page.dart';
import 'pages/service_page.dart';
import 'theme/app_theme.dart';

Future<void> main() async {
  // Required before calling Firebase.initializeApp() asynchronously
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  runApp(const SolineApp());
}

class SolineApp extends StatelessWidget {
  const SolineApp({super.key});

  @override
  Widget build(BuildContext context) {
    final bool isSignedIn = FirebaseAuth.instance.currentUser != null;

    return MaterialApp(
      title: 'Soliné — Boutique Bag Services',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      initialRoute: isSignedIn ? '/services' : '/',
      routes: {
        '/': (context) => const HomePage(),
        '/register': (context) => const RegisterPage(),
        '/login': (context) => const LoginPage(),
        '/services': (context) => const ServicePage(),
      },
    );
  }
}
