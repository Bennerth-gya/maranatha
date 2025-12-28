import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:maranatha/utils/constants/colors.dart';
import 'package:maranatha/utils/constants/sizes.dart';

class MaranathaAnimationLoaderWidget extends StatelessWidget {
  const MaranathaAnimationLoaderWidget({
    super.key,
    required this.text,
    required this.animation, 
    this.showAction =false, 
    this.actionText, 
    this.onActionPressed,
    
    });

    final String text;
    final String animation;
    final bool showAction;
    final String? actionText;
    final VoidCallback? onActionPressed;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Lottie.asset(animation, width: MediaQuery.of(context).size.width * 0.5),
          const SizedBox(height: MaranathaSizes.defaultSpace,),
          Text(
            text,
            style: Theme.of(context).textTheme.bodyMedium,
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: MaranathaSizes.defaultSpace,),
          showAction ? SizedBox(
            width: 250,
            child: OutlinedButton(
              onPressed: onActionPressed,
              style: OutlinedButton.styleFrom(backgroundColor: MaranathaColors.dark),
              child: Text(
                actionText!,
                style: Theme.of(context).textTheme.bodyMedium!.apply(color: MaranathaColors.light),
              ),
              ),
            )
          : const SizedBox(),
        ]
      ),
    );
  }
}