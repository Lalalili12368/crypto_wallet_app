import 'package:flutter/material.dart';
import 'screen/auth/splash_screen.dart';
import 'services/auth_service.dart';

class App extends StatelessWidget {
  final AuthService authService;
  const App({super.key, required this.authService});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Crypto Wallet',
      theme: ThemeData(
        primarySwatch: Colors.purple,
        scaffoldBackgroundColor: Colors.white,
      ),
      home: SplashScreen(authService: authService),
    );
  }
}
