import 'package:flutter/material.dart';

class PrivacyPolicyPage extends StatelessWidget {
  const PrivacyPolicyPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF090C1F), 
      appBar: AppBar(
        backgroundColor: Colors.black,
        iconTheme: const IconThemeData(color: Colors.white),
        title: Text(
          "Privacy Policy",
          style: Theme.of(context)
              .textTheme
              .titleLarge
              ?.copyWith(color: Colors.white, fontWeight: FontWeight.bold),
        ),
      ),
      body: SingleChildScrollView( // allows scrolling for long text
        padding: const EdgeInsets.all(20),
        child: Text(
          """
Stellarc respects your privacy. Here's what you need to know:

* Personal Data
- We do NOT collect personal information beyond what is needed for Firebase Authentication (like your email if you sign in).

* User Authentication
- Sign-in is handled securely through Firebase Authentication.
- We do NOT access or store your password or credentials.

* NASA Images
- Images are retrieved directly from NASA's API.
- Favorites or saved images are stored locally on the user’s device.
- For NASA's privacy practices, see: https://api.nasa.gov/

* Data Usage
- We do NOT sell, share, or rent your information.
- Any analytics used is anonymous.

* Cookies & Tracking
- No cookies or tracking outside of Firebase services.

* Updates
- This policy may change. Updates will appear here with a revised effective date.

Contact Us
If you have questions, reach us at: Stellarc@gmail.com
""",
          style: Theme.of(context)
              .textTheme
              .bodyMedium
              ?.copyWith(
                color: Colors.white,
                fontWeight: FontWeight.bold, 
                height: 1.5,                 // optional line spacing
              ),
        ),
      ),
    );
  }
}