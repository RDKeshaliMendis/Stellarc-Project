import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:stellarc/views/about_app_page.dart';
import 'package:stellarc/views/privacy_policy_page.dart';
import 'package:stellarc/views/settings_page.dart';

import '../views/welcome_page.dart';
import '../views/profile_page.dart';
import '../views/my_gallery_page.dart';



class CustomDrawer extends StatelessWidget {
  const CustomDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: const BorderRadius.only(
        topRight: Radius.circular(30),
        bottomRight: Radius.circular(30),
      ),
      child: Drawer(
        backgroundColor: Colors.transparent,
        elevation: 0,
        child: Stack(
          children: [
            BackdropFilter(
              filter: ImageFilter.blur(sigmaX: 15, sigmaY: 15),
              child: Container(
                color: Colors.white.withOpacity(0.15),
              ),
            ),
            SafeArea(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 30),

                    const Text(
                      "Stellarc",
                      style: TextStyle(
                        fontSize: 28,
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 40),

                    _buildItem(
                      context,
                      Icons.home_outlined,
                      "Home",
                      () {
                        Navigator.pop(context); // just close
                      },
                    ),

                    _buildItem(
                      context,
                      Icons.person_outline,
                      "Profile",
                      () {
                        Navigator.pop(context);
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const ProfileScreen(),
                          ),
                        );
                      },
                    ),

                    
                    _buildItem(
                      context,
                      Icons.settings,
                      "Settings",
                      () {
                        Navigator.pop(context);
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const SettingsScreen(),
                          ),
                        );
                      },
                    ),

                    _buildItem(
                      context,
                      Icons.favorite_border,
                      "Favourites",
                      () {
                        Navigator.pop(context);
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const MyGalleryScreen(),
                          ),
                        );
                      },
                    ),

                    _buildItem(
                      context,
                      Icons.info_outline_rounded,
                      "About App",
                      () {
                        Navigator.pop(context);
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const AboutAppPage(),
                          ),
                        );
                      },
                    ),
                    
                    _buildItem(
                      context,
                      Icons.info_outline_rounded,
                      "Privacy Policy",
                      () {
                        Navigator.pop(context);
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const PrivacyPolicyPage(),
                          ),
                        );
                      },
                    ),

                    const Spacer(),

                    const Divider(color: Colors.white54),

                    _buildItem(
                      context,
                      Icons.logout,
                      "Log Out",
                      () {
                        Navigator.pop(context);
                        Navigator.pushAndRemoveUntil(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const WelcomeScreen(),
                  ),
                        (route) => false,
                );
                        
                        
                      },
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildItem(
    BuildContext context,
    IconData icon,
    String title,
    VoidCallback onTap,
  ) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 18), 
      child: ListTile(
        contentPadding: EdgeInsets.zero,
        leading: Icon(icon, color: Colors.white),
        title: Text(
          title,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 16,
          ),
        ),
        onTap: onTap,
      ),
    );
  }
}