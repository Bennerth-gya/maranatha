import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import 'package:maranatha/common/widgets/products_cart/Maranatha_Rounded_container.dart';
import 'package:maranatha/utils/constants/colors.dart';
import 'package:maranatha/utils/constants/sizes.dart';

class MaranathaSingleAddress extends StatelessWidget {
  const MaranathaSingleAddress({super.key, required this.selectedAddress});

  final bool selectedAddress;

  @override
  Widget build(BuildContext context) {
    final bool isDarkMode = Theme.of(context).brightness == Brightness.dark;

    return MaranathaRoundedContainer(
      width: double.infinity,
      padding: const EdgeInsets.all(MaranathaSizes.md),
      showBorder: true,
      backgroundColor:
          selectedAddress
              ? MaranathaColors.primaryColor.withOpacity(0.5)
              : Colors.transparent,
      borderColor:
          selectedAddress
              ? Colors.transparent
              : (isDarkMode
                  ? MaranathaColors.darkerGrey
                  : MaranathaColors.grey),
      margin: const EdgeInsets.only(bottom: MaranathaSizes.spaceBtwItems),
      child: Stack(
        children: [
          Positioned(
            right: 5,
            top: 0,
            child: Icon(
              Iconsax.location5,
              size: 22,
              color:
                  selectedAddress
                      ? (isDarkMode
                          ? MaranathaColors.white
                          : MaranathaColors.primaryColor)
                      : Colors.transparent,
            ),
          ),
          Column(
            children: [
              Text(
                'John Doe',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: Theme.of(context).textTheme.titleLarge,
              ),
              const SizedBox(height: MaranathaSizes.sm / 2),
              const Text(
                '(+233) 245678901',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
              const SizedBox(height: MaranathaSizes.sm / 2),
              Text(
                'Prestea, Huni-Valley, Abease',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: Theme.of(context).textTheme.titleLarge,
                softWrap: true,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
