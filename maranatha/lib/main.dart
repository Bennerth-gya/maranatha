import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:maranatha/app.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:maranatha/firebase_options.dart';

// ignore: non_constant_identifier_names
Future<void> FirebaseInitialize() async {
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform.then(
      (Firebase value) => Get.put(AuthenticationRepository())),
);
}
void main() {
  runApp(const App());
}