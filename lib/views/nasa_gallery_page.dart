import 'package:flutter/material.dart';
import '../services/nasa_gallery_service.dart';
import '../services/nasa_service.dart';
import '../services/favourite_service.dart';
import '../models/apod_model.dart';
import '../models/gallery_image_model.dart';
import '../views/learn_more_page.dart';

class NasaGalleryScreen extends StatefulWidget {
  const NasaGalleryScreen({super.key});

  @override
  State<NasaGalleryScreen> createState() => _NasaGalleryScreenState();
}

class _NasaGalleryScreenState extends State<NasaGalleryScreen> {
  final galleryService = NasaGalleryService();
  final apodService = NasaService();
  final favService = FavouriteService();

  ApodModel? featuredApod;
  List<GalleryImageModel> gallery = [];
  List<Map<String, dynamic>> favourites = [];

  bool isLoadingApod = true;
  bool isLoadingGallery = true;

  // track the current view
  bool isListView = true;

  @override
  void initState() {
    super.initState();
    loadFeaturedApod();
    loadGallery();
    loadFavs();
  }

  /// load featured APOD
  Future<void> loadFeaturedApod() async {
    featuredApod = await apodService.getApod();
    isLoadingApod = false;
    if (mounted) setState(() {});
  }

  /// load gallery
  Future<void> loadGallery() async {
    gallery = await galleryService.fetchGallery("space");
    isLoadingGallery = false;
    if (mounted) setState(() {});
  }

  ///load favourite list
  Future<void> loadFavs() async {
    favourites = await favService.getFavourites();
    if (mounted) setState(() {});
  }

  /// favourite helper
  bool isFavourite(String url) {
    return favourites.any((e) => e["url"] == url);
  }

  /// toggle favourite
  Future<void> toggleFavourite(Map<String, dynamic> data) async {
    final url = data["url"];
    bool exists = favourites.any((e) => e["url"] == url);

    if (exists) {
      await favService.removeFavourite(url);
    } else {
      await favService.addFavourite(data);
    }

    favourites = await favService.getFavourites();
    if (mounted) setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 9, 12, 31),
      appBar: AppBar(
        title: const Text("NASA Gallery"),
        backgroundColor: const Color.fromARGB(255, 9, 12, 31),
        foregroundColor: Colors.white,
        actions: [
          // list view icon
          IconButton(
            icon: Icon(
              Icons.list,
              color: isListView ? Colors.blueAccent : Colors.white,
            ),
            onPressed: () {
              setState(() {
                isListView = true;
              });
            },
          ),
          // grid view icon
          IconButton(
            icon: Icon(
              Icons.grid_view,
              color: !isListView ? Colors.blueAccent : Colors.white,
            ),
            onPressed: () {
              setState(() {
                isListView = false;
              });
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            /// featured APOD
            if (featuredApod != null)
              Padding(
                padding: const EdgeInsets.all(12),
                child: Stack(
                  children: [
                    GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => LearnMorePage(apod: featuredApod!),
                          ),
                        );
                      },
                      child: Container(
                        height: 220,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(22),
                          image: featuredApod!.mediaType == "image"
                              ? DecorationImage(
                                  image: NetworkImage(featuredApod!.url),
                                  fit: BoxFit.cover,
                                )
                              : const DecorationImage(
                                  image: AssetImage("assets/space_placeholder.png"),
                                  fit: BoxFit.cover,
                                ),
                        ),
                        child: Container(
                          padding: const EdgeInsets.all(20),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(22),
                            gradient: LinearGradient(
                              colors: [
                                Colors.black.withOpacity(0.75),
                                Colors.black.withOpacity(0.2),
                              ],
                              begin: Alignment.bottomCenter,
                              end: Alignment.topCenter,
                            ),
                          ),
                          alignment: Alignment.bottomLeft,
                          child: Text(
                            featuredApod!.title,
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                    ),
                    Positioned(
                      top: 10,
                      right: 10,
                      child: Material(
                        color: Colors.transparent,
                        child: InkWell(
                          borderRadius: BorderRadius.circular(30),
                          onTap: () async {
                            if (featuredApod == null) return;
                            await toggleFavourite({
                              "url": featuredApod!.url,
                              "title": featuredApod!.title,
                              "description": featuredApod!.explanation,
                              "date": featuredApod!.date,
                            });
                          },
                          child: Padding(
                            padding: const EdgeInsets.all(12),
                            child: Icon(
                              isFavourite(featuredApod?.url ?? "")
                                  ? Icons.favorite
                                  : Icons.favorite_border,
                              color: Colors.pink,
                              size: 28,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),

            const SizedBox(height: 10),

            /// gallery
            if (isLoadingGallery)
              const Padding(
                padding: EdgeInsets.all(20),
                child: Center(child: CircularProgressIndicator()),
              )
            else if (gallery.isEmpty)
              const Padding(
                padding: EdgeInsets.all(20),
                child: Text(
                  "No image found",
                  style: TextStyle(color: Colors.white),
                ),
              )
            else
              isListView
                  ? _buildListView()
                  : _buildGridView(),
          ],
        ),
      ),
    );
  }

  /// for creating list view
  Widget _buildListView() {
    return ListView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      padding: const EdgeInsets.all(10),
      itemCount: gallery.length,
      itemBuilder: (context, index) {
        final item = gallery[index];
        return _buildGalleryItem(item);
      },
    );
  }

  /// create grid view
  Widget _buildGridView() {
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      padding: const EdgeInsets.all(10),
      itemCount: gallery.length,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2, // two columns
        mainAxisSpacing: 12,
        crossAxisSpacing: 12,
        childAspectRatio: 1,
      ),
      itemBuilder: (context, index) {
        final item = gallery[index];
        return _buildGalleryItem(item);
      },
    );
  }

  /// create individual gallery item (used by both list and grid)
  Widget _buildGalleryItem(GalleryImageModel item) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => LearnMorePage(
              imageData: {
                "url": item.imageUrl,
                "title": item.title,
                "description": item.description,
                "date": item.date,
              },
            ),
          ),
        );
      },
      child: Container(
        height: 220,
        margin: const EdgeInsets.only(bottom: 14),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(18),
          image: item.imageUrl.isNotEmpty
              ? DecorationImage(
                  image: NetworkImage(item.imageUrl),
                  fit: BoxFit.cover,
                )
              : null,
        ),
        child: Stack(
          children: [
            /// favourite icon
            Positioned(
              top: 10,
              right: 10,
              child: Material(
                color: Colors.transparent,
                child: InkWell(
                  onTap: () async {
                    await toggleFavourite({
                      "url": item.imageUrl,
                      "title": item.title,
                      "description": item.description,
                      "date": item.date,
                    });
                  },
                  child: Padding(
                    padding: const EdgeInsets.all(8),
                    child: Icon(
                      isFavourite(item.imageUrl)
                          ? Icons.favorite
                          : Icons.favorite_border,
                      color: Colors.pink,
                    ),
                  ),
                ),
              ),
            ),

            /// image title at bottom
            Positioned(
              bottom: 12,
              left: 12,
              right: 12,
              child: Text(
                item.title,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}