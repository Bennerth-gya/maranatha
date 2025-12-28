import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:maranatha/features/authentication/screens/login/login.dart';

class OnBoardingController extends GetxController {
  static OnBoardingController get instance => Get.find();

  final pageController = PageController();
  final Rx<int> currentPageIndex = 0.obs;

  final storage = GetStorage();

  // Update Current Index when Page scroll
  void updatePageIndicator(int index) {
    currentPageIndex.value = index;
  }

  // Jump to selected dot page
  void dotNavigationClick(int index) {
    currentPageIndex.value = index;
    pageController.jumpToPage(index);
  }

  // Next page or finish onboarding
  void nextPage() {
    if (currentPageIndex.value == 2) {
      if (kDebugMode) {
        print('Before write: ${storage.read('IsFirstTime')}');
      }

      // Mark onboarding as completed
      storage.write('IsFirstTime', false);

      if (kDebugMode) {
        print('After write: ${storage.read('IsFirstTime')}');
      }

      // Go to Login
      Get.offAll(() => const LoginScreen());
    } else {
      pageController.jumpToPage(currentPageIndex.value + 1);
    }
  }

  // Skip to last page
  void skipPage() {
    currentPageIndex.value = 2;
    pageController.jumpToPage(2);
  }
}
