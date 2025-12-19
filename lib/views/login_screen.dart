import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import '../services/auth_service.dart';
import 'register_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});
  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _email = TextEditingController();
  final _pass  = TextEditingController();
  bool _loading = false;

Future<void> _login() async {
  setState(() => _loading = true);
  try {
    final user = await AuthService().signIn(_email.text.trim(), _pass.text.trim());
    print('LOGIN RESULT: $user'); // should print the User object
    if (user == null) {
      if (mounted) ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Wrong email or password')));
    }
  } on FirebaseAuthException catch (e) {
    print('LOGIN ERROR: ${e.code} - ${e.message}'); // print exact error
    if (mounted) {
      final msg = e.code == 'wrong-password' ? 'Wrong password' : (e.message ?? 'Login failed');
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(msg)));
    }
  } catch (e) {
    print('OTHER ERROR: $e');
    if (mounted) ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Login error')));
  }
  setState(() => _loading = false);
}


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Sign In'), backgroundColor: Colors.black, foregroundColor: Colors.lightGreen),
      backgroundColor: Colors.black,
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            TextField(controller: _email, decoration: const InputDecoration(labelText: 'Email', border: OutlineInputBorder())),
            const SizedBox(height: 12),
            TextField(controller: _pass, decoration: const InputDecoration(labelText: 'Password', border: OutlineInputBorder()), obscureText: true),
            const SizedBox(height: 20),
            _loading
                ? const CircularProgressIndicator()
                : ElevatedButton(onPressed: _login, child: const Text('Sign In')),
            TextButton(onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const RegisterScreen())), child: const Text('Create account')),
          ],
        ),
      ),
    );
  }
}