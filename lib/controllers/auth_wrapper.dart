import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../views/home_page.dart';
import '../views/welcome_page.dart';

class AuthWrapper extends StatelessWidget {
  const AuthWrapper({super.key});

  @override
  Widget build(BuildContext context) {

    return StreamBuilder<User?>(
      stream: FirebaseAuth.instance.authStateChanges(),

      builder: (context, snapshot) {

        // loading state
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        }

        // if user logged in,
        //snapshot has a obj
        if (snapshot.hasData) {
          return const HomeScreen();
        }

        // if user is not logged in
        return const WelcomeScreen();
      },
    );
  }
}