import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:get_storage/get_storage.dart';
import 'package:maranatha/app.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:maranatha/data/repositories_authentication/authentication_repositories.dart';
import 'package:maranatha/firebase_options.dart';
import 'package:flutter_native_splash/flutter_native_splash.dart';

Future<void> main() async {
  // Todo: Add Widgets Binding
  final WidgetsBinding widgetsBinding =
      WidgetsFlutterBinding.ensureInitialized();

  // Getx local storage
  await GetStorage.init();

  // -- Await Splash Until Items load
  FlutterNativeSplash.preserve(widgetsBinding: widgetsBinding);
  // Todo: Await Native Splash
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  ).then((FirebaseApp value) => Get.put(AuthenticationRepository()));
  //.then(
  //  (Firebase value) => Get.put(AuthenticationRepository())),

  runApp(const App());
}
