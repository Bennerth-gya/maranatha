import 'package:flutter/material.dart';
import 'package:maranatha/common/styles/images/Maranatha_Rounded_images.dart';
import 'package:maranatha/common/widgets/texts/Maranatha_brand_title_text_with_verified_icon.dart';
import 'package:maranatha/common/widgets/texts/product_title_text.dart';
import 'package:maranatha/utils/constants/colors.dart';
import 'package:maranatha/utils/constants/image_strings.dart';
import 'package:maranatha/utils/constants/sizes.dart';
import 'package:maranatha/utils/helpers/helper_function.dart';

class MaranathaCartItem extends StatelessWidget {
  const MaranathaCartItem({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // <<< -------- Image -------- >>>
        MaranathaRoundImage(
          width: 60,
          height: 60,
          imageUrl: MaranathaImages.product1,
          padding: EdgeInsets.all(MaranathaSizes.sm),
          backgroundColor:
              MaranathaHelperFunctions.isDarkMode(context)
                  ? MaranathaColors.darkerGrey
                  : MaranathaColors.light,
        ),

        const SizedBox(width: MaranathaSizes.spaceBtwItems),

        // <<< -------- Texts -------- >>>
        Expanded(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              MaranathaBrandTitleTextWithVerifiedIcon(title: 'Nike'),
              Flexible(
                child: MaranathaProductTitleText(
                  title: 'Green sports shoes',
                  maxLines: 1,
                ),
              ),

              // <<< ------------ Attributes ------------>>>
              Text.rich(
                TextSpan(
                  children: [
                    TextSpan(
                      text: 'Color',
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                    TextSpan(
                      text: 'Green',
                      style: Theme.of(context).textTheme.bodyLarge,
                    ),
                    TextSpan(
                      text: 'Size',
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                    TextSpan(
                      text: 'UK 88',
                      style: Theme.of(context).textTheme.bodyLarge,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
