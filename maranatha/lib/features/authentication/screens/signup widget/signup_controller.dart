import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:maranatha/features/authentication/screens/signup%20widget/network_manager.dart';
import 'package:maranatha/utils/constants/image_strings.dart';
import 'package:maranatha/utils/poppins/full_screen_loader.dart';
import 'package:maranatha/utils/poppins/loader.dart';

class MaranathaSignUpController extends GetxController {
  static MaranathaSignUpController get instance => Get.find();

  // Variables
  final email = TextEditingController();
  final lastName = TextEditingController();
  final userName = TextEditingController();
  final password = TextEditingController();
  final firstName = TextEditingController();
  final phoneNumber = TextEditingController();
  GlobalKey<FormState> signupFormKey = GlobalKey<FormState>();

  // Sign Up Function
  Future<void> signup() async {
    try {
      // start loading
      MaranathaFullScreenLoader.openLoadingDialog(
        'We are processing your information...',
        MaranathaImages.animation,
      );

      // check Internet Connection
      final isConnected = await NetworkManager().isConnected();
      if (!isConnected) {
        MaranathaFullScreenLoader.stopLoading();
        return;
      }
      // Form validation
      if (signupFormKey.currentState!.validate()) {
        MaranathaFullScreenLoader.stopLoading();
        return;
      }
      // Privacy Policy check

      // Register user in the firebase Authentication & save user data in the firebase

      // save authentication user in the firebase firestore

      // show succes message

      // Route to the verify email screen
    } catch (e) {
      // show error message
      MaranathaLoaders.errorSnackBar(title: 'On Snap!', e.toString());
    } finally {
      //Remove loading
      MaranathaFullScreenLoader.stopLoading();
    }
  }
}
