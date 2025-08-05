import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import 'package:maranatha/common/widgets/products_cart/Maranatha_Rounded_container.dart';
import 'package:maranatha/utils/constants/colors.dart';
import 'package:maranatha/utils/constants/sizes.dart';
import 'package:maranatha/utils/helpers/helper_function.dart';

class MaranathaSingleAddress extends StatelessWidget {
  const MaranathaSingleAddress({
    super.key, required this.selectedAddress,
    });
  final bool selectedAddress;

  @override
  Widget build(BuildContext context) {
    final dark = MaranathaHelperFunctions.isDarkMode(context);
    return  MaranathaRoundedContainer(
                  width: double.infinity,
                  showBorder: true,
                  backgroundColor: selectedAddress ? MaranathaColors.primaryColor.withOpacity(0.5) : Colors.transparent,
                  borderColor: selectedAddress
                  ? Colors.transparent
                  : dark
                  ? MaranathaColors.darkerGrey
                  : MaranathaColors.grey,
              margin: const EdgeInsets.only(bottom: MaranathaSizes.spaceBtwItems),
              child: Stack(
                children: [
                  Positioned(
                    right
                  )
                ],
              ),
    );
    
  }
}