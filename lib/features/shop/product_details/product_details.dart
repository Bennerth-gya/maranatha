import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import 'package:maranatha/common/widgets/texts/section_heading.dart';
import 'package:maranatha/features/shop/product_details/product_attributes.dart';
import 'package:maranatha/features/shop/product_details/product_details_image_slider.dart';
import 'package:maranatha/features/shop/product_details/product_meta_data.dart';
import 'package:maranatha/features/shop/product_details/rating_share_widget.dart';
import 'package:maranatha/features/shop/screens/product_review_screen.dart';
import 'package:maranatha/features/shop/screens/product_details/widgets/add_to_cart_widget.dart';
import 'package:maranatha/utils/constants/sizes.dart';
import 'package:maranatha/utils/helpers/helper_function.dart';
import 'package:readmore/readmore.dart';

class ProductDetailsScreen extends StatelessWidget {
  const ProductDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final dark = MaranathaHelperFunctions.isDarkMode(context);
    return Scaffold(
      bottomNavigationBar: const AddToCartWidget(
        productId: 'demo_product_1',
        productName: 'Nike Air Max 270',
        productImage: 'assets/images/products/nike_air_max.jpg',
        price: 129.99,
        originalPrice: 159.99,
        discountPercentage: 18.75,
        availableSizes: ['40', '41', '42', '43', '44'],
        availableColors: ['Black', 'White', 'Red', 'Blue'],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // <<------------product Image---------->>
            const MaranathaImageSlider(),

            // <<-------product Details----------->>
            Padding(
              padding: const EdgeInsets.only(
                right: MaranathaSizes.defaultSpace,
                left: MaranathaSizes.defaultSpace,
                bottom: MaranathaSizes.defaultSpace,
              ),
              child: Column(
                children: [
                  // <<--------------Rating & share------------------>>
                  const MaranathaRatingAndShare(),

                  // <<------------------------Price--------------------------->
                  const MaranathaProductMetaData(),

                  // <<---------------------Attributes------------------>>
                  const MaranathaProductAttributes(),


                  //<<----------------------Description------------------>>
                  const MaranathaSectionHeading(title: 'Description'),
                  const SizedBox(height: MaranathaSizes.spaceBtwItems,),
                  const ReadMoreText(
                    "This is a description for Blue Nike Steve less vest. There are more things that can be added but 1",
                    trimLines: 1,
                    trimMode: TrimMode.Line,
                    trimCollapsedText: 'Show more',
                    trimExpandedText: 'Less',
                    moreStyle: TextStyle(fontSize: 14, fontWeight: FontWeight.w800),
                    lessStyle: TextStyle(fontSize: 14, fontWeight: FontWeight.w800),
                  ),

                  //<<---------------------Reviews--------------------->>
                  const Divider(),
                  const SizedBox(height: MaranathaSizes.spaceBtwItems,),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const MaranathaSectionHeading(title: 'Reviews(199)', showActionButton: false,),
                      IconButton(onPressed: () => Get.to(() => const MaranathaProductReviewScreen()), icon: const Icon(Iconsax.arrow_right_3, size: 18,))
                    ],
                  ),
                  const SizedBox(height: MaranathaSizes.spaceBtwSections,)
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
