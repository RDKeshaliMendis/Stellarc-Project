import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/gallery_image_model.dart';

class NasaGalleryService {

  static const String apiKey = "9w0iKYOzNO0gBrKbF3R8J";

  Future<List<GalleryImageModel>> fetchGallery(String query) async {

    final url = Uri.parse(
        "https://images-api.nasa.gov/search?q=$query&media_type=image"
    );

    final response = await http.get(url);

    if (response.statusCode != 200) {
      return [];
    }

    final jsonData = jsonDecode(response.body);

    final items = jsonData["collection"]?["items"] ?? [];

    List<GalleryImageModel> result = [];

    for (var item in items) {

      final data = item["data"]?[0];
      final links = (item["links"] != null && item["links"].isNotEmpty)
          ? item["links"][0]
          : null;

      if (data == null) continue;

      result.add(
        GalleryImageModel(
          id: data["nasa_id"] ?? "",
          title: data["title"] ?? "",
          description: data["description"] ?? "",
          date: data["date_created"] ?? "",
          imageUrl: links?["href"] ?? "",
        ),
      );
    }

    return result;
  }
}