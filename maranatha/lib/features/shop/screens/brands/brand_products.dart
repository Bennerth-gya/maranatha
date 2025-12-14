import 'package:flutter/material.dart';
import 'package:maranatha/common/widgets/appbar/appbar.dart';
import 'package:maranatha/common/widgets/products_cart/sortable/sortable_products.dart';
import 'package:maranatha/features/shop/screens/store/maranatha_grid_layout.dart';
import 'package:maranatha/utils/constants/sizes.dart';

class BrandProducts extends StatelessWidget {
  const BrandProducts({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: MaranathaAppBar(title: Text('Nike')),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(MaranathaSizes.defaultSpace),
          child: Column(
            children: [
              // <<< ----------------------- Brands Details --------------------->>>
              MaranathaBrandCard(showBorder: true),
              SizedBox(height: MaranathaSizes.spaceBtwSections),

              MaranathaSortableProducts(),
            ],
          ),
        ),
      ),
    );
  }
}
