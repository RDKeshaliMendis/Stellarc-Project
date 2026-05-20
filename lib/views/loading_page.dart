import 'dart:async';
import 'package:flutter/material.dart';
import '../controllers/auth_wrapper.dart';

class LoadingScreen extends StatefulWidget {
  
  final Widget nextScreen;/// allows testing without Firebase

  const LoadingScreen({
    super.key,
    this.nextScreen = const AuthWrapper(), // real app still uses Firebase
  });

  @override
  State<LoadingScreen> createState() => _LoadingScreenState();
}

class _LoadingScreenState extends State<LoadingScreen> {
  double progress = 0.0;
  late Timer timer;

  @override
  void initState() {
    super.initState();

    timer = Timer.periodic(const Duration(milliseconds: 100), (timer) {
      setState(() {
        progress += 0.02;

        if (progress >= 1.0) {
          timer.cancel();
          if (!mounted) return;

          Navigator.pushReplacement(
            context,
            MaterialPageRoute(
              builder: (_) => widget.nextScreen, 
            ),
          );
        }
      });
    });
  }

  @override
  void dispose() {
    timer.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Scaffold(
      backgroundColor: Colors.transparent,
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage('assets/backgroundImage.png'),
            fit: BoxFit.cover,
          ),
        ),

        /// prevents overflow 
        child: SingleChildScrollView(
          child: ConstrainedBox(
            constraints: BoxConstraints(
              minHeight: size.height,
            ),

            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Image.asset(
                  'assets/logo.png',
                  width: size.width * 0.9,
                ),

                SizedBox(height: size.height * 0.09),

                Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: size.width * 0.15,
                  ),
                  child: LinearProgressIndicator(
                    value: progress,
                    backgroundColor: Colors.white54,
                    color: Colors.white,
                    minHeight: 6,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}