import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:provider/provider.dart';
import 'views/loading_page.dart';

import 'firebase_options.dart';
import 'controllers/app_settings.dart';
import 'package:flutter/services.dart';


void main() async {
  WidgetsFlutterBinding.ensureInitialized();


  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
    SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent, // makes it visible over image
      statusBarIconBrightness: Brightness.light, 
      statusBarBrightness: Brightness.dark,
    ),
  );


  runApp(
    ChangeNotifierProvider(
      create: (_) => AppSettings(),
      child: const StellarcApp(),
    ),
  );
}

class StellarcApp extends StatelessWidget {
  const StellarcApp({super.key});

  @override
  Widget build(BuildContext context) {
    


    final settings = Provider.of<AppSettings>(context);

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Stellarc',

      theme: ThemeData(
        primarySwatch: Colors.blue,

        // global font size applied here
        textTheme: TextTheme(
          bodyLarge: TextStyle(fontSize: settings.fontSize),
          bodyMedium: TextStyle(fontSize: settings.fontSize),
          bodySmall: TextStyle(fontSize: settings.fontSize - 2),
          titleLarge: TextStyle(
            fontSize: settings.fontSize + 4,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),

      home: const LoadingScreen(),
    );
  }
}