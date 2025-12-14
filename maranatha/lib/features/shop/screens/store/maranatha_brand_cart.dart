import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import 'package:maranatha/common/styles/images/maranatha_circular_image.dart';
import 'package:maranatha/common/widgets/products_cart/Maranatha_Rounded_container.dart';
import 'package:maranatha/common/widgets/texts/Maranatha_brand_title_text.dart';
import 'package:maranatha/utils/constants/colors.dart';
import 'package:maranatha/utils/constants/enums.dart';
import 'package:maranatha/utils/constants/image_strings.dart';
import 'package:maranatha/utils/constants/sizes.dart';
import 'package:maranatha/utils/helpers/helper_function.dart';

class MaranathaBrandCart extends StatelessWidget {
  const MaranathaBrandCart({super.key, this.onTap, required this.showBorder});

  final bool showBorder;
  final void Function()? onTap;

  @override
  Widget build(BuildContext context) {
    final dark = MaranathaHelperFunctions.isDarkMode(context);
    return GestureDetector(
      onTap: () {},
      child: MaranathaRoundedContainer(
        padding: const EdgeInsets.all(12),
        showBorder: true,
        backgroundColor: Colors.transparent,

        constraints: const BoxConstraints(minHeight: 70, maxHeight: 90),

        child: Row(
          children: [
            // Icon
            SizedBox(
              height: 32,
              width: 32,
              child: MaranathaCircularImage(
                image: MaranathaImages.clothIcon,
                backgroundColor: Colors.transparent,
                overlayColor:
                    dark ? MaranathaColors.white : MaranathaColors.black,
              ),
            ),

            const SizedBox(width: MaranathaSizes.spaceBtwItems / 2),

            // Text Section
            Expanded(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const MaranathaBrandTitleText(
                    title: 'Nike',
                    brandTextSize: TextSizes.large,
                  ),
                  const Icon(
                    Iconsax.verify5,
                    size: 16,
                    color: MaranathaColors.primaryColor,
                  ),
                  Text(
                    '256 products available',
                    style: Theme.of(context).textTheme.labelMedium,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
