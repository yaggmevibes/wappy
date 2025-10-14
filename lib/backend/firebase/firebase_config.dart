import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';

Future initFirebase() async {
  if (kIsWeb) {
    await Firebase.initializeApp(
        options: FirebaseOptions(
            apiKey: "AIzaSyBXqM0K90enWlp2XxnPf1VGcFNIV-KLJEY",
            authDomain: "wappy-61val6.firebaseapp.com",
            projectId: "wappy-61val6",
            storageBucket: "wappy-61val6.firebasestorage.app",
            messagingSenderId: "191010519836",
            appId: "1:191010519836:web:66eba7de827b6ed157d8d9"));
  } else {
    await Firebase.initializeApp();
  }
}
