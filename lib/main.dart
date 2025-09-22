import 'package:flutter/material.dart';
import 'app.dart';
import 'services/auth_service.dart';

void main() {
  runApp(App(authService: AuthService()));
}
