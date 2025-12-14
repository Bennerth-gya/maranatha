import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import 'package:maranatha/common/styles/images/Maranatha_Rounded_images.dart';
import 'package:maranatha/common/widgets/Icons/Maranatha_circular_icon.dart';
import 'package:maranatha/common/widgets/products_cart/Maranatha_Rounded_container.dart';
import 'package:maranatha/common/widgets/texts/Maranatha_brand_title_text_with_verified_icon.dart';
import 'package:maranatha/common/widgets/texts/product_price_text.dart';
import 'package:maranatha/common/widgets/texts/product_title_text.dart';
import 'package:maranatha/utils/constants/colors.dart';
import 'package:maranatha/utils/constants/image_strings.dart';
import 'package:maranatha/utils/constants/sizes.dart';
import 'package:maranatha/utils/helpers/helper_function.dart';

class MaranathaProductCardHorizontal extends StatelessWidget {
  const MaranathaProductCardHorizontal({super.key});

  @override
  Widget build(BuildContext context) {
    final dark = MaranathaHelperFunctions.isDarkMode(context);
    return Container(
      width: 310,
      padding: const EdgeInsets.all(1),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(MaranathaSizes.productImageRadius),
        color: dark ? MaranathaColors.darkerGrey : MaranathaColors.softBery,
      ),
      child: Row(
        children: [
          // <<< ---------------------- Thumbnail Image ---------------------->>>
          MaranathaRoundedContainer(
            height: 120,
            padding: const EdgeInsets.all(MaranathaSizes.sm),
            backgroundColor:
                dark ? MaranathaColors.darkerGrey : MaranathaColors.light,
            child: Stack(
              children: [
                const SizedBox(
                  child: MaranathaRoundImage(
                    height: 120,
                    width: 120,
                    imageUrl: MaranathaImages.promoBanner1,
                    applyImagesRadius: true,
                  ),
                ),
                //<<------------Sale Tag------------>>
                Positioned(
                  top: 12,
                  child: MaranathaRoundedContainer(
                    radius: MaranathaSizes.sm,
                    backgroundColor: MaranathaColors.secondaryColor.withOpacity(
                      0.8,
                    ),
                    padding: const EdgeInsets.symmetric(
                      horizontal: MaranathaSizes.sm,
                      vertical: MaranathaSizes.xs,
                    ),

                    child: Text(
                      '25%',
                      style: Theme.of(context).textTheme.labelLarge!.apply(
                        color: MaranathaColors.black,
                      ),
                    ),
                  ),
                ),
                const Positioned(
                  top: 0,
                  right: 0,
                  child: MaranathaCircularIcon(
                    icon: Iconsax.heart5,
                    color: Colors.red,
                  ),
                ),
              ],
            ),
          ),

          // <<< -------------------- Details --------------------->>>
          SizedBox(
            width: 172,
            child: Padding(
              padding: const EdgeInsets.only(
                top: MaranathaSizes.sm,
                left: MaranathaSizes.sm,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      MaranathaProductTitleText(
                        title: 'Black Nike Half Sleeves Shirt',
                        smallSize: true,
                      ),
                      SizedBox(height: MaranathaSizes.spaceBtwItems / 2),
                      MaranathaBrandTitleTextWithVerifiedIcon(title: 'Nike'),
                    ],
                  ),

                  const Spacer(),

                  // <<< -------------------- Price --------------------->>>
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      // <<< --------------------- Pricing ---------------------->>>
                      Flexible(
                        child: MaranathaProductPriceText(price: '256.0'),
                      ),

                      // <<< ----------------------- Add to cart ------------------->>>
                      Container(
                        decoration: const BoxDecoration(
                          color: MaranathaColors.dark,
                          borderRadius: BorderRadius.only(
                            topLeft: Radius.circular(MaranathaSizes.sm),
                            bottomRight: Radius.circular(
                              MaranathaSizes.productImageRadius,
                            ),
                          ),
                        ),
                        child: const SizedBox(
                          width: MaranathaSizes.Iconslg * 1.2,
                          height: MaranathaSizes.Iconslg * 1.2,
                          child: Center(
                            child: Icon(
                              Iconsax.add,
                              color: MaranathaColors.white,
                              size: MaranathaSizes.Iconsm,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
