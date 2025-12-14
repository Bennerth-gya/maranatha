import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import 'package:maranatha/common/widgets/Icons/Maranatha_circular_icon.dart';
import 'package:maranatha/utils/constants/colors.dart';
import 'package:maranatha/utils/constants/sizes.dart';
import 'package:maranatha/utils/helpers/helper_function.dart';

class MaranathaProductQuantityWithAddAndRemove extends StatelessWidget {
  const MaranathaProductQuantityWithAddAndRemove({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        MaranathaCircularIcon(
          width: 32,
          height: 32,
          icon: Iconsax.minus,
          size: MaranathaSizes.md,
          color:
              MaranathaHelperFunctions.isDarkMode(context)
                  ? MaranathaColors.white
                  : MaranathaColors.black,
        ),
        const SizedBox(width: MaranathaSizes.spaceBtwItems),
        Text('2', style: Theme.of(context).textTheme.titleSmall),
        const SizedBox(width: MaranathaSizes.spaceBtwItems),

        MaranathaCircularIcon(
          width: 32,
          height: 32,
          icon: Iconsax.add,
          size: MaranathaSizes.md,
          color:
              MaranathaHelperFunctions.isDarkMode(context)
                  ? MaranathaColors.white
                  : MaranathaColors.black,
          backgroundColor: MaranathaColors.primaryColor,
        ),
      ],
    );
  }
}
