import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../controllers/app_settings.dart';

import 'about_api_page.dart';
import 'about_app_page.dart';
import 'privacy_policy_page.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {

    final settings = Provider.of<AppSettings>(context);

    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage("assets/backgroundImage.png"),
            fit: BoxFit.cover,
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

                ///back Button + Title
                Row(
                  children: [
                    IconButton(
                      icon: const Icon(Icons.arrow_back, color: Colors.white),
                      onPressed: () => Navigator.pop(context),
                    ),
                    const SizedBox(width: 10),
                    Text(
                      "Settings",
                      style: Theme.of(context)
                          .textTheme
                          .titleLarge
                          ?.copyWith(color: Colors.white),
                    ),
                  ],
                ),

                const SizedBox(height: 40),

                /// gont size section
                Text(
                  "Font Size",
                  style: Theme.of(context)
                      .textTheme
                      .bodyLarge
                      ?.copyWith(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                ),

                Slider( //slider to increase or decrease the font size
                  value: settings.fontSize,
                  min: 14,
                  max: 26,
                  divisions: 6,
                  activeColor: Colors.white,
                  inactiveColor: Colors.white38,
                  onChanged: (value) {
                    settings.updateFontSize(value);
                  },
                ),

                const SizedBox(height: 30),

                /// information section
                Text(
                  "Information",
                  style: Theme.of(context)
                      .textTheme
                      .bodyLarge
                      ?.copyWith(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                ),

                const SizedBox(height: 15),

                Container(
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.15),
                    borderRadius: BorderRadius.circular(15),
                  ),
                  child: Column(
                    children: [

                      _buildTile(
                        context,
                        "About NASA API",
                        const AboutApiPage(),
                      ),

                      _divider(),

                      _buildTile(
                        context,
                        "About App",
                        const AboutAppPage(),
                      ),

                      _divider(),

                      _buildTile(
                        context,
                        "Privacy & Data Policy",
                        const PrivacyPolicyPage(),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildTile(BuildContext context, String title, Widget page) {
    return ListTile(
      title: Text(
        title,
        style: Theme.of(context)
            .textTheme
            .bodyMedium
            ?.copyWith(color: Colors.white),
      ),
      trailing: const Icon(Icons.info_outline, color: Colors.white),
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => page),
        );
      },
    );
  }

  Widget _divider() {
    return Divider(
      color: Colors.white.withOpacity(0.3),
      height: 1,
    );
  }
}