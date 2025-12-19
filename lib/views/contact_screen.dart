import 'package:flutter/material.dart';

class ContactScreen extends StatelessWidget {
  const ContactScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Contact Us'),
        backgroundColor: Colors.black,
        foregroundColor: Colors.lightGreen,
        elevation: 0,
      ),
      backgroundColor: Colors.black,
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: const [
              Icon(Icons.email, size: 40, color: Colors.lightGreen),
              SizedBox(height: 12),
              Text(
                'support@spotifylite.example',
                style: TextStyle(color: Colors.white, fontSize: 16),
              ),
              SizedBox(height: 24),
              Icon(Icons.phone, size: 40, color: Colors.lightGreen),
              SizedBox(height: 12),
              Text(
                '+1 555 123 4567',
                style: TextStyle(color: Colors.white, fontSize: 16),
              ),
              SizedBox(height: 32),
              Text(
                'We usually reply within 24 hours.',
                style: TextStyle(color: Colors.grey, fontSize: 12),
              ),
            ],
          ),
        ),
      ),
    );
  }
}