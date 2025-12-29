import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart'; // Firebase add kiya
import 'firebase_options.dart';
import 'screens/splash_screen.dart';

void main() async {
  // 1. Flutter engine ko ready karne ke liye
  WidgetsFlutterBinding.ensureInitialized();

  // 2. Firebase ko initialize karne ke liye
  try {
    await Firebase.initializeApp(
      options: DefaultFirebaseOptions.currentPlatform,
    );
  } catch (e) {
    print("Firebase Initialization Error: $e");
  }

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Smart City App',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        useMaterial3: true,
      ),
      // App start hote hi pehle Splash Screen aayegi
      home: const SplashScreen(),
    );
  }
}