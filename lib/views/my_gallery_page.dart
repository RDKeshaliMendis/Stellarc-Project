import 'dart:io';
import 'package:http/http.dart' as http;
import 'package:path_provider/path_provider.dart';
import 'package:wallpaper_manager_flutter/wallpaper_manager_flutter.dart';
import 'package:flutter/material.dart';
import '../services/favourite_service.dart';

class MyGalleryScreen extends StatefulWidget {
  final dynamic favService;


  const MyGalleryScreen({super.key,this.favService,
  });

  @override
  State<MyGalleryScreen> createState() => _MyGalleryScreenState();
}

class _MyGalleryScreenState extends State<MyGalleryScreen> {

  late final dynamic favService;

  List<Map<String, dynamic>> favourites = [];

  @override
  void initState() {
    super.initState();
    favService = widget.favService ?? FavouriteService();
    loadFavs();
  }

  /// load favourites
  Future<void> loadFavs() async {
    favourites = await favService.getFavourites();
    if (mounted) setState(() {});
  }

  /// toggle favourite safely
  Future<void> toggleFavourite(String url) async {

    final exists =
        favourites.any((e) => (e["url"] ?? "") == url);

    if (exists) {
      await favService.removeFavourite(url);
    } else {

      final item = favourites.firstWhere(
        (e) => (e["url"] ?? "") == url,
        orElse: () => {
          "url": url,
          "title": "",
          "description": "",
          "date": ""
        },
      );

      await favService.addFavourite(item);
    }

    await loadFavs();
  }
Future<void> setWallpaper(String imageUrl) async {
  try {
    final response = await http.get(Uri.parse(imageUrl));

    final directory = await getTemporaryDirectory();
    final file = File("${directory.path}/wallpaper.jpg");

    await file.writeAsBytes(response.bodyBytes);

    //  wallpaper_manager_flutter ^1.0.1
    await WallpaperManagerFlutter().setWallpaper(
      file,
      1, // 1 = home screen
    );

    if (!mounted) return;

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("Wallpaper set successfully ")),
    );
  } catch (e) {
    if (!mounted) return;

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text("Wallpaper failed \n$e")),
    );
  }
}
  /// check favourite
  bool isFavourite(String url) {
    return favourites.any((e) => (e["url"] ?? "") == url);
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor: Colors.black,

      appBar: AppBar(
        title: const Text("My Gallery"),
        backgroundColor: Colors.black,
        foregroundColor: Colors.white,
      ),

      body: favourites.isEmpty
          ? const Center(
              child: Text(
                "No favourite images yet",
                style: TextStyle(color: Colors.white70),
              ),
            )

          : ListView.builder(
              itemCount: favourites.length,
              itemBuilder: (context, index) {

                final item = favourites[index];
                final url = item["url"] ?? "";

                return Container(
                  margin: const EdgeInsets.all(12),
                  height: 220,

                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(18),
                    image: url.isNotEmpty
                        ? DecorationImage(
                            image: NetworkImage(url),
                            fit: BoxFit.cover,
                          )
                        : null,
                  ),

                  child: Stack(
                    children: [

                      /// remove favourite
                      Positioned(
                        top: 10,
                        right: 10,
                        child: IconButton(
                          icon: const Icon(
                            Icons.favorite,
                            color: Colors.pink,
                          ),
                          onPressed: () => toggleFavourite(url),
                        ),
                      ),

                      /// title footer
                      Positioned(
                        bottom: 60,
                        left: 15,
                        right: 15,
                        child: Text(
                          item["title"] ?? "",
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),

                      /// set wallpaper button
                      Positioned(
                        bottom: 15,
                        right: 15,
                        child: ElevatedButton(
                          onPressed: () => setWallpaper(url),
                          child: const Text("Set as Wallpaper"),
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
    );
  }
}