import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'screens/phone_sign_in_screen.dart';

class ShareGanNhaApp extends StatelessWidget {
  const ShareGanNhaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'ShareGanNha',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.green),
        useMaterial3: true,
      ),
      debugShowCheckedModeBanner: false,
      home: const AuthGate(),
    );
  }
}

class AuthGate extends StatelessWidget {
  const AuthGate({super.key});

  @override
  Widget build(BuildContext context) {
    final session = Supabase.instance.client.auth.currentSession;

    if (session == null) {
      return const PhoneSignInScreen();
    }

    return const Scaffold(
      body: Center(
        child: Text('Đăng nhập thành công. Thực hiện điều hướng tiếp theo...'),
      ),
    );
  }
}
