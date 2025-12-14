import 'package:flutter/material.dart';
import 'package:maranatha/common/styles/images/Maranatha_Rounded_images.dart';
import 'package:maranatha/common/widgets/appbar/appbar.dart';
import 'package:maranatha/common/widgets/products_cart/product_cart_horizontal.dart';
import 'package:maranatha/common/widgets/texts/section_heading.dart';
import 'package:maranatha/utils/constants/image_strings.dart';
import 'package:maranatha/utils/constants/sizes.dart';

class SubCategoriesScreen extends StatelessWidget {
  const SubCategoriesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const MaranathaAppBar(title: Text('Sports'), showBackArrow: true),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(MaranathaSizes.defaultSpace),
          child: Column(
            children: [
              // <<< ------------------ Banner ---------------->>>
              const MaranathaRoundImage(
                width: double.infinity,
                height: null,
                imageUrl: MaranathaImages.blackjordan,
                applyImagesRadius: true,
              ),
              const SizedBox(height: MaranathaSizes.spaceBtwSections),

              // <<< --------------------- sub-categories ------------------>>>
              Column(
                children: [
                  // <<< ------------------- Heading ---------------------->>>
                  MaranathaSectionHeading(
                    title: 'Sports Shirts',
                    onPressed: () {},
                  ),
                  const SizedBox(height: MaranathaSizes.spaceBtwItems / 2),

                  SizedBox(
                    height: 120,
                    child: ListView.separated(
                      itemCount: 4,
                      scrollDirection: Axis.horizontal,
                      separatorBuilder:
                          (context, index) =>
                              SizedBox(width: MaranathaSizes.spaceBtwItems),
                      itemBuilder:
                          (context, index) =>
                              const MaranathaProductCardHorizontal(),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
