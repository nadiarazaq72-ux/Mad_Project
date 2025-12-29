// Generated minimal Firebase options for Android from android/app/google-services.json
// NOTE: This file was created automatically to help Android initialization.
// For full multi-platform support run `flutterfire configure` to generate
// a complete `firebase_options.dart` with correct web/iOS values.

import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart' show defaultTargetPlatform, kIsWeb, TargetPlatform;

class DefaultFirebaseOptions {
  static FirebaseOptions get currentPlatform {
    if (kIsWeb) {
      return web;
    }
    switch (defaultTargetPlatform) {
      case TargetPlatform.android:
        return android;
      case TargetPlatform.iOS:
      case TargetPlatform.macOS:
        throw UnsupportedError('DefaultFirebaseOptions for iOS/macOS not configured. Add GoogleService-Info.plist or run `flutterfire configure`.');
      default:
        throw UnsupportedError('DefaultFirebaseOptions are not supported for this platform.');
    }
  }

  static const FirebaseOptions android = FirebaseOptions(
    apiKey: 'AIzaSyAIW4R539poApqBDOkP0Rj-Kg3CVNuZf70',
    appId: '1:321705419334:android:1d484e304614c7c1dba047',
    messagingSenderId: '321705419334',
    projectId: 'my-smart-city-app-7dae8',
    storageBucket: 'my-smart-city-app-7dae8.firebasestorage.app',
  );

  static const FirebaseOptions web = FirebaseOptions(
    apiKey: 'AIzaSyDtKZ-ddCzfeCrv8JtsDekrMWeAVxI4PTo',
    appId: '1:321705419334:web:6990ba98ab777b23dba047',
    messagingSenderId: '321705419334',
    projectId: 'my-smart-city-app-7dae8',
    authDomain: 'my-smart-city-app-7dae8.firebaseapp.com',
    storageBucket: 'my-smart-city-app-7dae8.firebasestorage.app',
  );

}