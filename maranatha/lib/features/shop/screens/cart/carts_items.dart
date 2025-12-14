import 'package:flutter/material.dart';
import 'package:maranatha/common/widgets/products_cart/cart_item.dart';
import 'package:maranatha/common/widgets/texts/product_price_text.dart';
import 'package:maranatha/features/shop/screens/cart/add_remove_button.dart';
import 'package:maranatha/utils/constants/sizes.dart';

class MaranathaCartsItems extends StatelessWidget {
  const MaranathaCartsItems({super.key, this.showAddRemoveButtons = true});

  final bool showAddRemoveButtons;
  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      shrinkWrap: true,
      separatorBuilder:
          (_, __) => SizedBox(height: MaranathaSizes.spaceBtwItems),
      itemCount: 2,
      itemBuilder:
          (_, index) => Column(
            children: [
              MaranathaCartItem(),
              if (showAddRemoveButtons)
                const SizedBox(height: MaranathaSizes.spaceBtwItems),

              // <<< ------------ Add Remove Buttons & Price ------------>>>
              if (showAddRemoveButtons)
                const Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        SizedBox(width: 70),
                        // <<< ------------ Add Remove Buttons ------------>>>
                        MaranathaProductQuantityWithAddAndRemove(),
                      ],
                    ),

                    // <<< ------------ Product Price ------------>>>
                    MaranathaProductPriceText(price: '256'),
                  ],
                ),
            ],
          ),
    );
  }
}
