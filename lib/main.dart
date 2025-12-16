import 'package:flutter/material.dart';
import 'package:leducmanh_testappphone/drawer.dart';
import 'package:leducmanh_testappphone/menu/loginandprofile.dart';
import 'menu/layout.dart';
import 'menu/counter.dart';
import 'menu/timer.dart';
import 'menu/login.dart';
import 'menu/register.dart';
import 'menu/bmi.dart';
import 'menu/feedback.dart';
import 'menu/shopping.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const HomePage(),
      routes: {
        '/layout': (_) => const LayoutPage(),
        '/counter': (_) => const CounterPage(),
        '/timer': (_) => const TimerPage(),
        '/login': (_) => const LoginPage(),
        '/register': (_) => const RegisterPage(),
        '/bmi': (_) => const BmiPage(),
        '/feedback': (_) => const FeedbackPage(),
        '/shopping': (_) => const ShoppingPage(),
        '/profile': (_) => const AuthPage(),
      },
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Lê Đức Mạnh')),
      drawer: const AppDrawer(),
      body: const Center(child: Text('Chọn bài tập trong Drawer')),
    );
  }
}
