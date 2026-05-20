import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import '../models/apod_model.dart';
import '../models/gallery_image_model.dart';

class NasaService {
  static const String apiKey = "9w0iKYOzNO0gBrKbZ5TQbETKkxON2BXZOcoF3R8J"; 
  static const String apodCacheKey = "apod_cache";
  static const String galleryCacheKey = "gallery_cache";

  
  //APOD with cache
  
  Future<ApodModel?> getApod() async {
    final prefs = await SharedPreferences.getInstance();
    final today = DateTime.now().toIso8601String().substring(0, 10);
     //checking todays date

    // check if theres a cached version
    final cachedString = prefs.getString(apodCacheKey);
    if (cachedString != null) {
      final cachedJson = jsonDecode(cachedString);
      if (cachedJson['date'] == today) { //check if its from today
        return ApodModel.fromJson(cachedJson); //return saved copy, no API call
      }
    }

    // fetch new APOD (no cahce or cache is old - fetch fresh data)
    final response = await http.get(
      Uri.parse("https://api.nasa.gov/planetary/apod?api_key=$apiKey"),
    );

    if (response.statusCode == 200) {
      final jsonData = jsonDecode(response.body);

      //save fresh data to cache for the next time
      prefs.setString(apodCacheKey, jsonEncode(jsonData));
      return ApodModel.fromJson(jsonData);
    }

    return null;
  }

  
  //fetch today's Asteroids using NeoWs
  
  Future<List<dynamic>> getTodayAsteroids() async {
    final today = DateTime.now().toIso8601String().split("T").first;

    final response = await http.get(
      Uri.parse(
        "https://api.nasa.gov/neo/rest/v1/feed"
        "?start_date=$today"
        "&end_date=$today"
        "&api_key=$apiKey",
      ),
    );

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      return data["near_earth_objects"][today] ?? [];
    }

    return [];
  }

  
  // fetch NASA gallery images with cache
 
  Future<List<GalleryImageModel>> getGalleryImages({int limit = 20}) async {
    final prefs = await SharedPreferences.getInstance();
    final today = DateTime.now().toIso8601String().substring(0, 10);

    // Check cache
    final cachedString = prefs.getString(galleryCacheKey);
    if (cachedString != null) {
      final cachedJson = jsonDecode(cachedString);
      if (cachedJson['date'] == today) {
        final items = cachedJson['items'] as List<dynamic>;
        return items.map((e) => GalleryImageModel(
          id: e['id'] ?? "unknown",
          title: e['title'] ?? "Unknown",
          description: e['description'] ?? "No description",
          date: e['date'] ?? "",
          imageUrl: e['imageUrl'] ?? "",
        )).toList();
      }
    }

    // fetch new gallery data
    final query = "galaxy"; 
    final response = await http.get(
      Uri.parse("https://images-api.nasa.gov/search?q=$query&media_type=image"),
    );

    if (response.statusCode == 200) {
      final jsonData = jsonDecode(response.body);
      final items = jsonData["collection"]["items"] as List<dynamic>;

      final images = items.map((item) {
        final data = item["data"][0];
        final links = item["links"]?[0];
        return GalleryImageModel(
          id: data["nasa_id"] ?? "unknown",
          title: data["title"] ?? "Unknown",
          description: data["description"] ?? "No description",
          date: data["date_created"] ?? "",
          imageUrl: links != null ? links["href"] ?? "" : "",
        );
      }).where((img) => img.imageUrl.isNotEmpty).toList();

      // cache results
      final cacheData = {
        'date': today,
        'items': images.map((e) => {
          'id': e.id,
          'title': e.title,
          'description': e.description,
          'date': e.date,
          'imageUrl': e.imageUrl
        }).toList(),
      };
      prefs.setString(galleryCacheKey, jsonEncode(cacheData));

      // shuffle and limit
      images.shuffle();
      return images.take(limit).toList();
    }

    return [];
  }
}