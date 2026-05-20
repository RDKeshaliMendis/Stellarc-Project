import 'dart:io';
import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:image_picker/image_picker.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:stellarc/views/settings_page.dart';
import 'welcome_page.dart';
import 'my_gallery_page.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  User? user = FirebaseAuth.instance.currentUser;

  File? _localImage;
  final ImagePicker _picker = ImagePicker();

  bool _isSaving = false;

  @override
  void initState() {
    super.initState();
    _loadSavedImage();
    _refreshUser();
  }

  /// load image for the current user
  Future<void> _loadSavedImage() async {
    if (user == null) return;

    final prefs = await SharedPreferences.getInstance();
    final path = prefs.getString("profile_image_${user!.uid}");

    if (path != null && File(path).existsSync()) {
      setState(() {
        _localImage = File(path);
      });
    }
  }

  /// save image path for the current user
  Future<void> _saveImagePath(String path) async {
    if (user == null) return;

    final prefs = await SharedPreferences.getInstance();
    await prefs.setString("profile_image_${user!.uid}", path);
  }

  /// "remove profile image feature" for the current user
  Future<void> _removeImage() async {
    if (user == null) return;

    final prefs = await SharedPreferences.getInstance();
    await prefs.remove("profile_image_${user!.uid}");

    setState(() {
      _localImage = null;
    });
  }

  Future<void> _refreshUser() async {
    await user?.reload();
    user = FirebaseAuth.instance.currentUser;

    _localImage = null; //reset previous image
    await _loadSavedImage(); //load correct image for that account
    setState(() {});
  }

  Future<void> _pickImage() async {
    final pickedFile = await _picker.pickImage(source: ImageSource.gallery);
    if (pickedFile == null) return;

    final file = File(pickedFile.path);

    setState(() {
      _localImage = file;
    });

    await _saveImagePath(file.path);
  }

  Future<void> _editProfileDialog() async {
    final nameController = TextEditingController(text: user?.displayName ?? "");

    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        backgroundColor: Colors.black,
        title: const Text("Edit Profile", style: TextStyle(color: Colors.white)),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: nameController,
              style: const TextStyle(color: Colors.white),
              decoration: const InputDecoration(
                labelText: "Name",
                labelStyle: TextStyle(color: Colors.white70),
              ),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: _pickImage,
              child: const Text("Change Profile Picture"),
            ),
            const SizedBox(height: 10),
            ElevatedButton(
              style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
              onPressed: _removeImage,
              child: const Text("Remove Picture"),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Cancel"),
          ),
          ElevatedButton(
            onPressed: _isSaving
                ? null
                : () async {
                    setState(() => _isSaving = true);
                    try {
                      await user?.updateDisplayName(nameController.text.trim());
                      await _refreshUser();
                      Navigator.pop(context);
                    } catch (e) {
                      debugPrint("Save error $e");
                    }
                    setState(() => _isSaving = false);
                  },
            child: _isSaving
                ? const SizedBox(width: 18, height: 18, child: CircularProgressIndicator(strokeWidth: 2))
                : const Text("Save"),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final updatedUser = FirebaseAuth.instance.currentUser;

    ImageProvider? profileImage;
    if (_localImage != null) {
      profileImage = FileImage(_localImage!);
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text("Profile"),
        backgroundColor: Colors.black,
        foregroundColor: Colors.white,
      ),
      body: Container(
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage("assets/backgroundImage.png"),
            fit: BoxFit.cover,
          ),
        ),
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [

            /// PROFILE CARD
            Center(
              child: Container(
                width: MediaQuery.of(context).size.width * 0.85,
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.grey.withOpacity(0.15),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Column(
                  children: [
                    GestureDetector(
                      onTap: _pickImage,
                      child: CircleAvatar(
                        radius: 60,
                        backgroundColor: Colors.grey,
                        backgroundImage: profileImage,
                        child: profileImage == null ? const Icon(Icons.person, size: 70) : null,
                      ),
                    ),
                    const SizedBox(height: 15),
                    Text(
                      updatedUser?.displayName ?? "No Name",
                      style: const TextStyle(color: Colors.white, fontSize: 30, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 5),
                    Text(
                      updatedUser?.email ?? "",
                      style: const TextStyle(color: Colors.white70, fontSize: 16),
                    ),
                    const SizedBox(height: 25),
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(backgroundColor: Colors.grey, foregroundColor: Colors.white),
                      onPressed: _editProfileDialog,
                      child: const Text("Edit Profile"),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 30),

            /// my saved images button (navigates to my gallery screen)
            SizedBox(
              width: MediaQuery.of(context).size.width * 0.85,
              child: Container(
                decoration: BoxDecoration(color: Colors.grey.withOpacity(0.25), borderRadius: BorderRadius.circular(12)),
                child: ListTile(
                  contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                  leading: const Icon(Icons.favorite_border_outlined, color: Colors.white),
                  title: const Text("My Gallery", style: TextStyle(color: Colors.white)),
                  onTap: () {
                    Navigator.push(context, MaterialPageRoute(builder: (_) => const MyGalleryScreen()));
                  },
                ),
              ),
            ),

            const SizedBox(height: 15),

            /// navigate to settings screen
            SizedBox(
              width: MediaQuery.of(context).size.width * 0.85,
              child: Container(
                decoration: BoxDecoration(color: Colors.grey.withOpacity(0.25), borderRadius: BorderRadius.circular(12)),
                child: ListTile(
                  contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                  leading: const Icon(Icons.settings, color: Colors.white),
                  title: const Text("Settings", style: TextStyle(color: Colors.white)),
                  onTap: () {
                    Navigator.push(context, MaterialPageRoute(builder: (_) => const SettingsScreen()));
                  },
                ),
              ),
            ),

            const SizedBox(height: 25),

            /// log out
            ElevatedButton(
              style: ElevatedButton.styleFrom(backgroundColor: Colors.grey.shade300, foregroundColor: Colors.black),
              onPressed: () async {
                
                await FirebaseAuth.instance.signOut();

                Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute(builder: (_) => const WelcomeScreen()),
                  (route) => false,
                );
              },
              child: const Text("LOG OUT"),
            ),
          ],
        ),
      ),
    );
  }
}