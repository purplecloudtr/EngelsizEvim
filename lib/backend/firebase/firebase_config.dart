import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';

Future initFirebase() async {
  if (kIsWeb) {
    await Firebase.initializeApp(
        options: FirebaseOptions(
            apiKey: "AIzaSyBu-EqMhlY9sIBFrR5vEaALhdbLFjZSzeo",
            authDomain: "engelsizevim-65561.firebaseapp.com",
            projectId: "engelsizevim-65561",
            storageBucket: "engelsizevim-65561.firebasestorage.app",
            messagingSenderId: "871255310638",
            appId: "1:871255310638:web:c0f6298b850d763dbf7abf",
            measurementId: "G-CK8X1FTRBZ"));
  } else {
    await Firebase.initializeApp();
  }
}
