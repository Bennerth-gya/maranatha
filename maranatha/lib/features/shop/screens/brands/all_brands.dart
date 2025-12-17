import 'package:flutter/material.dart';
import 'package:maranatha/common/widgets/appbar/appbar.dart';
import 'package:maranatha/common/widgets/products_cart/layouts/grid_layout.dart';
import 'package:maranatha/common/widgets/texts/section_heading.dart';
import 'package:maranatha/features/shop/screens/store/maranatha_grid_layout.dart';
import 'package:maranatha/utils/constants/sizes.dart';

class AllBrandsScreen extends StatelessWidget {
  const AllBrandsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const MaranathaAppBar(title: Text('Brands'), showBackArrow: true),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(MaranathaSizes.defaultSpace),
          child: Column(
            children: [
              // <<< ------------------- Heading -------------------->>>
              const MaranathaSectionHeading(
                title: 'Brands',
                showActionButton: false,
              ),
              const SizedBox(height: MaranathaSizes.spaceBtwItems),

              // <<< ------------------ Brands ------------------- >>>
              MaranathaGridLayout(
                itemCount: 10,
                mainAxisExtent: 80,
                itemBuilder:
                    (context, index) => MaranathaBrandCard(showBorder: true),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
