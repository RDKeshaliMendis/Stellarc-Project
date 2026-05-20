import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';

class FavouriteService {

  static const String key = "favourites";

  /// get favourite images
  Future<List<Map<String, dynamic>>> getFavourites() async {

    final prefs = await SharedPreferences.getInstance();

    List<String> favs = prefs.getStringList(key) ?? [];

    return favs
        .map((e) => jsonDecode(e) as Map<String, dynamic>)
        .toList();
  }

  ///add to favourite
  Future<void> addFavourite(Map<String, dynamic> imageData) async {

    final prefs = await SharedPreferences.getInstance();

    List<String> favs = prefs.getStringList(key) ?? [];

    String url = imageData["url"];

    /// to prevent duplicating favourites
    bool exists = favs.any((e) {
      final data = jsonDecode(e);
      return data["url"] == url;
    });

    if (!exists) {
      favs.add(jsonEncode(imageData));
    }

    await prefs.setStringList(key, favs);
  }

  ///to remove from favourite
  Future<void> removeFavourite(String url) async {

    final prefs = await SharedPreferences.getInstance();

    List<String> favs = prefs.getStringList(key) ?? [];

    favs.removeWhere((element) {
      final data = jsonDecode(element);
      return data["url"] == url;
    });

    await prefs.setStringList(key, favs);
  }

  
   

}