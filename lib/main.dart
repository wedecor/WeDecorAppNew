import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'app/app.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  // Initialize Firebase with emulator configuration
  await Firebase.initializeApp(
    options: const FirebaseOptions(
      apiKey: "demo-key",
      authDomain: "demo-project.firebaseapp.com",
      projectId: "wedecor-enquiries",
      storageBucket: "wedecor-enquiries.appspot.com",
      messagingSenderId: "123456789",
      appId: "1:123456789:web:demo",
    ),
  );

  // Connect to Firebase emulators
  FirebaseAuth.instance.useAuthEmulator('localhost', 9099);
  FirebaseFirestore.instance.useFirestoreEmulator('localhost', 8080);

  runApp(
    const ProviderScope(
      child: WeDecorApp(),
    ),
  );
}

