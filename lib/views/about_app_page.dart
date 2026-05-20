import 'package:flutter/material.dart';

class AboutAppPage extends StatelessWidget {
  const AboutAppPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF090C1F),
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 6, 6, 6),
        iconTheme: const IconThemeData(color: Colors.white),
        title: Text(
          "About App",
          style: Theme.of(context)
              .textTheme
              .titleLarge
              ?.copyWith(color: Colors.white),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Text(
"This app allows users to explore NASA's space images, "
"learn about astronomy, and test their knowledge with quizzes.\n\n"

"*Features*:\n"
"- Get thedaily NASA Astronomy Picture of the Day (APOD).\n"
"- Explore images from NASA's image gallery.\n"
"- Set your favorite images as your device wallpaper.\n"
"- Participate in fun astronomy quizzes to learn more.\n\n"

"Stellarc is designed for educational purposes, "
"to help users explore and learn about space in an engaging way.",

          style: Theme.of(context)
              .textTheme
              .bodyMedium
              ?.copyWith(color: Colors.white,
                        fontWeight: FontWeight.bold,),
        ),
      ),
    );
  }
}