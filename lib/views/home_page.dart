import 'package:flutter/material.dart';
import 'package:stellarc/views/my_gallery_page.dart';
import 'package:stellarc/views/nasa_gallery_page.dart';
import 'package:stellarc/views/profile_page.dart';
import 'package:stellarc/views/settings_page.dart';
import 'package:stellarc/views/star_quiz_page.dart';
import '../services/nasa_service.dart';
import '../models/apod_model.dart';
import '../views/learn_more_page.dart';
import '../widgets/custom_drawer.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();
  final NasaService _service = NasaService();
  late Future<ApodModel?> _apodFuture;

  int _currentIndex = 0; // track selected bottom nav tab

  @override
  void initState() {
    super.initState();
    _apodFuture = _service.getApod();
  }

Widget _homeDashboard(Size size) {
  return Stack(
    children: [
      /// Background
      Container(
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage('assets/backgroundImage.png'),
            fit: BoxFit.cover,
          ),
        ),
      ),

      SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: size.width * 0.06),

          /// used scrollable layout to prevent the overflow
          child: SingleChildScrollView(
            physics: const BouncingScrollPhysics(),
            child: ConstrainedBox(
              constraints: BoxConstraints(
                minHeight: size.height,
              ),

              child: Column(
                children: [
                  const SizedBox(height: 20),

                  _buildHeader(),

                  const SizedBox(height: 65),

                  ///APOD section
                  FutureBuilder<ApodModel?>(
                    future: _apodFuture,
                    builder: (context, snapshot) {
                      if (snapshot.connectionState ==
                          ConnectionState.waiting) {
                        return const SizedBox(
                          height: 220,
                          child: Center(
                            child: CircularProgressIndicator(
                              color: Colors.white,
                            ),
                          ),
                        );
                      }

                      if (!snapshot.hasData || snapshot.data == null) {
                        return const Text(
                          "Failed to load space fact",
                          style: TextStyle(color: Colors.white),
                        );
                      }

                      final apod = snapshot.data!;
                      return _apodCard(apod, size);
                    },
                  ),

                  const SizedBox(height: 50),// the gap between APOD card and feature buttons

                  /// Feature Buttons for NASA Gallery, Star QUiz and My Gallery
                  Padding(
                    padding: const EdgeInsets.only(bottom: 120),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        _featureButton(
                          key: const Key('nasa-gallery-btn'),
                          assetPath: 'assets/nasa_gallery.png',
                          label: "NASA Gallery",
                          iconSize: 110,
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => const NasaGalleryScreen(),
                              ),
                            );
                          },
                        ),
                        const SizedBox(width: 15),

                       //star quiz button
                        _featureButton(
                          key: const Key('star-quiz-btn'),
                          assetPath: 'assets/star_quiz.png',
                          label: "STAR Quiz",
                          iconSize: 110,
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => const StarQuizPage(),
                              ),
                            );
                          },
                        ),
                        const SizedBox(width: 15),

                        //my gallery button
                        _featureButton(
                          key: const Key('my-gallery-btn'),
                          assetPath: 'assets/my_gallery.png',
                          label: "My Gallery",
                          iconSize: 60,
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => const MyGalleryScreen(),
                              ),
                            );
                          },
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    ],
  );
}

  ///feature button Widget
  static Widget _featureButton({
    Key? key,
    required String assetPath,
    required String label,
    required VoidCallback onTap,
    double iconSize = 80,
  }) {
    return Column(
      key: key,
      mainAxisSize: MainAxisSize.min,
      children: [
        GestureDetector(
          onTap: onTap,
          child: Container(
            height: 90,
            width: 90,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(22),
              border: Border.all(
                color: Colors.white,
                width: 1.4,
              ),
            ),
            child: Center(
              child: Image.asset(
                assetPath,
                height: iconSize,
                width: iconSize,
                fit: BoxFit.contain,
              ),
            ),
          ),
        ),
        const SizedBox(height: 12),
        Text(
          label,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 16,
          ),
        ),
      ],
    );
  }

  /// header row
  Widget _buildHeader() {
    return Stack(
      alignment: Alignment.center,
      children: [
        ShaderMask(
          shaderCallback: (bounds) => const LinearGradient(
            colors: [
              Colors.pinkAccent,
              Colors.white,
              Colors.purple,
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ).createShader(bounds),
          child: const Text(
            "Stellarc",
            style: TextStyle(
              fontSize: 32,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
        ),
        Align(
          alignment: Alignment.centerLeft,
          child: IconButton(
            key: const Key('menu-btn'),
            icon: const Icon(
              Icons.menu,
              color: Colors.white,
              size: 32,
            ),
            onPressed: () {
              _scaffoldKey.currentState?.openDrawer();
            },
          ),
        ),
        Align(
          alignment: Alignment.centerRight,
          child: IconButton(
            key: const Key('profile-btn'),
            icon: const Icon(
              Icons.account_circle_outlined,
              color: Colors.white,
              size: 38,
            ),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => const ProfileScreen(),
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  /// APOD card
  Widget _apodCard(ApodModel apod, Size size) {
    final isImage = apod.mediaType == "image";
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => LearnMorePage(apod: apod),
          ),
        );
      },
      child: Container(
        padding: const EdgeInsets.all(3),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(24),
          gradient: const LinearGradient(
            colors: [
              Color.fromARGB(255, 143, 126, 26),
              Colors.white,
              Color.fromARGB(255, 3, 4, 57),
              Color.fromARGB(255, 50, 3, 58),
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Container(
          height: size.height * 0.30,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(22),
            image: isImage
                ? DecorationImage(
                    image: NetworkImage(apod.url),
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
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                const Text(
                  "Did you know?",
                  style: TextStyle(
                    fontSize: 30,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  apod.explanation,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 14,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 10),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "Source: NASA • ${apod.date}",
                      style: const TextStyle(
                        fontSize: 10,
                        color: Colors.white,
                      ),
                    ),
                    TextButton(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (_) => LearnMorePage(apod: apod)),
                        );
                      },
                      child: const Text(
                        "Learn More >",
                        style: TextStyle(color: Colors.white),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
    
  }


  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Scaffold(
      key: _scaffoldKey,
      backgroundColor: Colors.black,
      drawer: const CustomDrawer(),

      body: _getBodyByIndex(size),

      ///Bottom Navigation
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        backgroundColor: Colors.black,
        selectedItemColor: Colors.white,
        unselectedItemColor: Colors.white54,
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: "Home",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: "Profile",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.settings),
            label: "Settings",
          ),
        ],
      ),
    );
  }

  /// return the body based on selected bottom navigation index
  Widget _getBodyByIndex(Size size) {
    switch (_currentIndex) {
      case 0:
        return _homeDashboard(size);
      case 1:
        return const ProfileScreen(); // profile page
      case 2:
        return const SettingsScreen(); // settings
      default:
        return _homeDashboard(size);
    }
  }

}