import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:maranatha/common/widgets/loaders/animation_loader.dart';
import 'package:maranatha/utils/constants/colors.dart';
import 'package:maranatha/utils/helpers/helper_function.dart';

class MaranathaFullScreenLoader {







  static void openLoadingDialog(String text, String animation) {
    showDialog(
      context: Get.overlayContext!,
      barrierDismissible: false, 
      builder: (_) => PopScope(
        child: Container(
          color: MaranathaHelperFunctions.isDarkMode(Get.context!) ? MaranathaColors.dark : MaranathaColors.white,
          width: double.infinity,
          height: double.infinity,
          child: Column(
            children: [
              const SizedBox(height: 256,),
              MaranathaAnimationLoaderWidget(text: text, animation: animation),
            ],
          ),
        )
        )
      );
  }

  static stopLoading() {
    Navigator.of(Get.overlayContext!).pop();
    // Implement logic to hide the full screen loader
  }
}