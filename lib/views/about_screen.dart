import 'package:flutter/material.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('About'),
        backgroundColor: Colors.black,
        foregroundColor: Colors.lightGreen,
        elevation: 0,
      ),
      backgroundColor: Colors.black,
      body: const Center(
        child: Padding(
          padding: EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                'Spotify Lite',
                style: TextStyle(color: Colors.lightGreen, fontSize: 28, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 12),
              Text(
                'Version 1.0.0\n'
                'A simple Flutter demo that searches public Spotify tracks,\n'
                'lets you heart favourites, and plays 30-second previews.\n\n'
                'Built for educational purposes.',
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.white, fontSize: 14),
              ),
            ],
          ),
        ),
      ),
    );
  }
}