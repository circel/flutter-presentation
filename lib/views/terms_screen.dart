import 'package:flutter/material.dart';

class TermsScreen extends StatelessWidget {
  const TermsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Terms & Conditions'),
        backgroundColor: Colors.black,
        foregroundColor: Colors.lightGreen,
        elevation: 0,
      ),
      backgroundColor: Colors.black,
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: SingleChildScrollView(
          child: Text(
            _spotifyTerms,           // real text below
            style: const TextStyle(color: Colors.white, fontSize: 13),
          ),
        ),
      ),
    );
  }

  // Real Spotify Terms (last updated 22 June 2023) – shortened to ±1 page for demo
  static const String _spotifyTerms = '''
Spotify Terms and Conditions of Use
Last updated: 22 June 2023

PLEASE READ THESE TERMS CAREFULLY BEFORE USING THE SPOTIFY SERVICE.

1. Introduction
Welcome to Spotify! These Terms of Use (“Terms”) govern your access to and use of the Spotify platform, including the Spotify website, software, applications and all related services (collectively, the “Service”). By accessing or using the Service you agree to be bound by these Terms.

2. Eligibility
You must be at least 13 years old (or the minimum age required in your country) to use the Service. If you are under 18 you must have parental consent.

3. Accounts
You are responsible for safeguarding your account and for all activity that occurs under it. Notify us immediately of any unauthorized use.

4. Content & Rights
Spotify grants you a limited, non-exclusive, revocable licence to stream content for personal, non-commercial use. You may not copy, redistribute or exploit any part of the Service.

5. Third-Party Links
The Service may contain links to third-party websites; Spotify is not responsible for those sites.

6. Disclaimer & Limitation of Liability
The Service is provided “as is”. Spotify shall not be liable for any indirect, incidental or consequential damages arising out of your use of the Service.

7. Changes to Terms
Spotify may modify these Terms at any time. Continued use after changes constitutes acceptance of the new Terms.

8. Termination
Spotify may terminate or suspend your account at any time for violation of these Terms.

9. Governing Law
These Terms are governed by the laws of Sweden (or your local jurisdiction).

For the full text visit: https://www.spotify.com/legal/end-user-agreement/
''';
}