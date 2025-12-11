import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:maranatha/common/widgets/appbar/appbar.dart';
import 'package:maranatha/common/widgets/custom_shapes/containers/primary_header_container.dart';
import 'package:maranatha/common/widgets/custom_shapes/containers/search_container.dart';
import 'package:maranatha/common/widgets/texts/section_heading.dart';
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
                  MaranathaAppBar(),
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
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(MaranathaSizes.Iconmd),
                ),
                child: const MaranathaPromoSlider(
                  banners: [
                    MaranathaImages.promoBanner1,
                    MaranathaImages.promoBanner2,
                    MaranathaImages.promoBanner4,
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
