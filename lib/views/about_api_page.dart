import 'package:flutter/material.dart';

class AboutApiPage extends StatelessWidget {
  const AboutApiPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF090C1F),
      appBar: AppBar(
        backgroundColor: Colors.black,
        iconTheme: const IconThemeData(color: Colors.white),
        title: Text(
          "About NASA API",
          style: Theme.of(context)
              .textTheme
              .titleLarge
              ?.copyWith(color: Colors.white),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Text(
          "This application uses NASA's,\n\n"
          

           "- APOD API: Provides the daily Astronomy Picture of the Day, along with description.\n\n"
           "- NeoWs API: Provides data on near-Earth asteroids.\n\n"
           "- Image and Video Library API: Provides a searchable gallery of space images.\n\n"
         
          "Data Source: https://api.nasa.gov/",
          style: Theme.of(context)
              .textTheme
              .bodyMedium
              ?.copyWith(color: Colors.white,
                        fontWeight: FontWeight.bold,
              ),
        ),
      ),
    );
  }
}