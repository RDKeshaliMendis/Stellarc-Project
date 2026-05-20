import 'package:flutter/material.dart';
import '../models/apod_model.dart';

class LearnMorePage extends StatelessWidget {
  final ApodModel? apod;
  final Map<String, dynamic>? imageData;

  const LearnMorePage({
    super.key,
    this.apod,
    this.imageData,
  });

  @override
  Widget build(BuildContext context) {
    // decide which data to use
    final imageUrl = apod?.url ?? imageData?["url"];
    final title = apod?.title ?? imageData?["title"];
    final description = apod?.explanation ?? imageData?["description"];
    final date = apod?.date ?? imageData?["date"];

    return Scaffold(
      body: Stack(
        children: [
          /// load background image
          Positioned.fill(
            child: Image.asset(
              'assets/backgroundImage.png', 
              fit: BoxFit.cover,
            ),
          ),

          /// overlay to make text readable
          Positioned.fill(
            child: Container(
              color: Colors.black.withOpacity(0.6),
            ),
          ),

          
          SafeArea(
            child: Column(
              children: [
                
                AppBar(
                  backgroundColor: Colors.transparent,
                  elevation: 0,
                  foregroundColor: Colors.white,
                  title: const Text("Learn More"),
                ),

                
                Expanded(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [

                        
                        if (imageUrl != null)
                          ClipRRect(
                            borderRadius: BorderRadius.circular(20),
                            child: apod != null && apod!.mediaType != "image"
                               ? Image.asset(
                                "assets/space_placeholder.png", //show placeholder if the APOD load a video instead of an image
                                fit: BoxFit.cover,
                               )
                               : Image.network(
                                imageUrl,
                                fit:BoxFit.cover,
                               ),
                            ),
                              
        
                        const SizedBox(height: 20),

                        //title
                        if (title != null)
                          Text(
                            title,
                            style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                ),
                          ),

                        const SizedBox(height: 12),

                        /// Description using dynamic font size
                        if (description != null)
                          Text(
                            description,
                            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                                  color: Colors.white70,
                                  height: 1.5,
                                ),
                          ),

                        const SizedBox(height: 20),

                        /// Date
                        if (date != null)
                          Text(
                            "Date: $date",
                            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                                  color: Colors.white60,
                                ),
                          ),

                        /// copyright (APOD only)
                        if (apod?.copyright != null)
                          Text(
                            "© ${apod!.copyright}",
                            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                                  color: Colors.white60,
                                ),
                          ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}