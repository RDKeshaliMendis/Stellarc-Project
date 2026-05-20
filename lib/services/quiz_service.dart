import 'dart:math';
import '../models/quiz_question.dart';
import '../models/apod_model.dart';
import '../models/gallery_image_model.dart';
import 'nasa_service.dart';

class QuizService {
  final NasaService _nasaService = NasaService();
  final Random _random = Random();

  /// to keep track of used questions per round
  final List<QuizQuestion> _usedStaticQuestions = [];
  final Set<String> _usedAsteroidQuestions = {}; // tracks asteroidName and questionType
  final Set<String> _usedGalleryImages = {};

  Future<List<QuizQuestion>> generateQuiz() async {
    List<QuizQuestion> questions = [];


    // APOD question
    
    final ApodModel? apod = await _nasaService.getApod();
    if (apod != null && apod.mediaType == "image") {
      final options = _generateTitleOptions(apod.title);
      questions.add(
        QuizQuestion(
          question: "What is the title of this NASA APOD image?",
          imageUrl: apod.url,
          options: options,
          correctIndex: options.indexOf(apod.title),
        ),
      );
    }

    
    // NeoWs questions (multiple categories, 1-2 per round))
    
    final asteroids = await _nasaService.getTodayAsteroids();
    asteroids.shuffle();

    final int asteroidCount = min(2, asteroids.length);

    for (int i = 0; i < asteroidCount; i++) {
      final asteroid = asteroids[i];
      final asteroidName = asteroid["name"];

      // question types used: hazardous, diameter, miss_distance
      final questionTypes = ["hazardous", "diameter", "miss_distance"];
      questionTypes.shuffle();

      for (final type in questionTypes) {
        final key = "$asteroidName-$type";
        if (_usedAsteroidQuestions.contains(key)) continue;

        QuizQuestion q;

        if (type == "hazardous") {
          final bool isHazardous = asteroid["is_potentially_hazardous_asteroid"];
          q = QuizQuestion(
            question: "Is asteroid $asteroidName potentially hazardous?",
            options: ["Yes", "No"],
            correctIndex: isHazardous ? 0 : 1,
          );
        } else if (type == "diameter") {
          final diameterData = asteroid["estimated_diameter"]["meters"];
          final double minD = diameterData["estimated_diameter_min"];
          final double maxD = diameterData["estimated_diameter_max"];
          final double avgD = (minD + maxD) / 2;

          final List<String> options = [
            "${(avgD * 0.5).round()} m",
            "${avgD.round()} m",
            "${(avgD * 1.5).round()} m",
            "${(avgD * 2).round()} m",
          ];
          options.shuffle();

          q = QuizQuestion(
            question: "What is the approximate diameter of asteroid $asteroidName?",
            options: options,
            correctIndex: options.indexOf("${avgD.round()} m"),
          );
        } else if (type == "miss_distance") {
          final distanceKm = double.tryParse(
                asteroid["close_approach_data"][0]["miss_distance"]["kilometers"].toString(),
              ) ??
              0;

          final List<String> options = [
            "${(distanceKm * 0.5).round()} km",
            "${distanceKm.round()} km",
            "${(distanceKm * 1.5).round()} km",
            "${(distanceKm * 2).round()} km",
          ];
          options.shuffle();

          q = QuizQuestion(
            question: "Approximately how far will asteroid $asteroidName pass from Earth?",
            options: options,
            correctIndex: options.indexOf("${distanceKm.round()} km"),
          );
        } else {
          continue;
        }

        questions.add(q);
        _usedAsteroidQuestions.add(key);
        break; // only one question per asteroid per round
      }
    }

    

// NASA Gallery questions

final List<GalleryImageModel> galleryImages =
    await _nasaService.getGalleryImages(limit: 20);

// filter to only use images that haven’t used this round
final List<GalleryImageModel> availableImages = galleryImages
    .where((GalleryImageModel img) => !_usedGalleryImages.contains(img.title))
    .toList();

availableImages.shuffle();

// pick 1–2 gallery images
final int galleryCount = min(2, availableImages.length);
for (int i = 0; i < galleryCount; i++) {
  final GalleryImageModel img = availableImages[i]; // using GalleryImageModel type
  final List<String> options = _generateTitleOptions(img.title);

  _usedGalleryImages.add(img.title);

  questions.add(
    QuizQuestion(
      question: "What is the title of this NASA image?",
      imageUrl: img.imageUrl, //using GalleryImageModel property
      options: options,
      correctIndex: options.indexOf(img.title),
    ),
  );
}

    // fill the remaining questions from static pool
    
    while (questions.length < 5) {
      final staticQ = _getUniqueStaticQuestion();
      if (staticQ != null) questions.add(staticQ);
    }

    //shuffle final quiz so order is random
    questions.shuffle();
    return questions;
  }

 
  // generate fake options for image titles
  List<String> _generateTitleOptions(String correctTitle) {
    final List<String> fakeTitles = [
      "Galactic Collision",
      "Supernova Remnant",
      "Cosmic Dust Storm",
      "Nebula Formation",
      "Stellar Explosion",
      "Planetary Rings",
      "Black Hole Mystery"
    ];
    fakeTitles.shuffle();

    List<String> options = [
      correctTitle,
      fakeTitles[_random.nextInt(fakeTitles.length)],
      fakeTitles[_random.nextInt(fakeTitles.length)],
      fakeTitles[_random.nextInt(fakeTitles.length)],
    ];
    options.shuffle();
    return options;
  }

  
  // Static questions - make sure there are no duplicates per round
  QuizQuestion? _getUniqueStaticQuestion() {
    final List<QuizQuestion> staticQuestions = [
      QuizQuestion(
        question: "Which planet is known as the Red Planet?",
        options: ["Mars", "Jupiter", "Venus", "Saturn"],
        correctIndex: 0,
      ),
      QuizQuestion(
        question: "Which star is closest to Earth?",
        options: ["Sun", "Sirius", "Polaris", "Betelgeuse"],
        correctIndex: 0,
      ),
      QuizQuestion(
        question: "What galaxy do we live in?",
        options: ["Milky Way", "Andromeda", "Whirlpool Galaxy", "Sombrero Galaxy"],
        correctIndex: 0,
      ),
      QuizQuestion(
        question: "How long does Earth take to orbit the Sun?",
        options: ["365 days", "24 hours", "30 days", "7 days"],
        correctIndex: 0,
      ),
      QuizQuestion(
        question: "Which planet has the most moons?",
        options: ["Saturn", "Jupiter", "Mars", "Earth"],
        correctIndex: 1,
      ),
    ];

    final available =
        staticQuestions.where((q) => !_usedStaticQuestions.contains(q)).toList();

    if (available.isEmpty) {
      _usedStaticQuestions.clear(); // reset for next round
      return null;
    }

    final QuizQuestion selected = available[_random.nextInt(available.length)];
    _usedStaticQuestions.add(selected);
    return selected;
  }
}