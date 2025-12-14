import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:maranatha/common/widgets/custom_shapes/containers/primary_header_container.dart';
import 'package:maranatha/common/widgets/custom_shapes/containers/search_container.dart';
import 'package:maranatha/common/widgets/products_cart/layouts/grid_layout.dart';
import 'package:maranatha/common/widgets/products_cart/product_cart_vertical.dart';
import 'package:maranatha/common/widgets/texts/section_heading.dart';
import 'package:maranatha/features/shop/screens/all_products/all_products.dart';
import 'package:maranatha/features/shop/screens/home/widgets/home_appbar.dart';
import 'package:maranatha/features/shop/screens/home/widgets/home_categories.dart';
import 'package:maranatha/features/shop/screens/home/widgets/promo_slider.dart';
import 'package:maranatha/utils/constants/image_strings.dart';
import 'package:maranatha/utils/constants/sizes.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            // <<------------- Header ------------->>
            const MaranathaPrimaryHeaderContainer(
              child: Column(
                children: [
                  // <<< --------------------Appbar------------------ >>>
                  MaranathaHomeAppBar(),
                  SizedBox(height: MaranathaSizes.spaceBtwSections),

                  // <<<----------- Search Bar ---------->>>
                  MaranathaSearchContainer(text: 'Search for products'),
                  SizedBox(height: MaranathaSizes.spaceBtwSections),

                  // <<-------------- Categories -------------->>
                  Padding(
                    padding: EdgeInsets.only(left: MaranathaSizes.defaultSpace),
                    child: Column(
                      children: [
                        // <<<------------Heading------------>>>
                        MaranathaSectionHeading(
                          title: 'Popular Categories',
                          showActionButton: false,
                          textColor: Colors.white,
                        ),
                        SizedBox(height: MaranathaSizes.spaceBtwItems),

                        // <<<------------ Categories List ------------>>>
                        MaranathaHomeCategories(),
                        SizedBox(height: 30),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            // <<<---------------Body Content -------------->>>
            Padding(
              padding: const EdgeInsets.all(MaranathaSizes.defaultSpace),
              child: Column(
                children: [
                  // <<<------------ Promo Slider ------------>>>
                  const MaranathaPromoSlider(
                    banners: [
                      MaranathaImages.africanslippers,
                      MaranathaImages.perfume,
                      MaranathaImages.laptops,
                    ],
                  ),

                  // <<< -------------Heading ------------->>
                  MaranathaSectionHeading(
                    title: 'Popular products',
                    onPressed: () => Get.to(() => const AllProducts()),
                  ),
                  const SizedBox(height: MaranathaSizes.spaceBtwSections),
                  MaranathaGridLayout(
                    itemCount: 2,
                    itemBuilder:
                        (_, index) => const MaranathaProductCartVertical(
                          imageUrl: MaranathaImages.promoBanner1,
                        ),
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
