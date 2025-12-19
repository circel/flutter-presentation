import 'package:ds_project_spotify/main.dart';
import 'package:ds_project_spotify/services/auth_service.dart';
import 'package:ds_project_spotify/views/login_screen.dart';
import 'package:firebase_auth/firebase_auth.dart';
//import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
//import 'register_screen.dart';
//import '../main.dart'; 

class AuthWrapper extends StatelessWidget {
  const AuthWrapper({super.key});

  @override
Widget build(BuildContext context) {
  final authService = AuthService();
  return StreamBuilder<User?>(
    stream: authService.authStateChanges,
    builder: (_, snapshot) {
      final user = snapshot.data;
      if (user != null) return const HomePage(); // logged in → 5-page app
      return const LoginScreen();                // not logged in → login
    },
  );
}
   
  }
