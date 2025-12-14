import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import 'package:maranatha/common/widgets/products_cart/layouts/grid_layout.dart';
import 'package:maranatha/common/widgets/products_cart/product_cart_vertical.dart';
import 'package:maranatha/utils/constants/image_strings.dart'
    show MaranathaImages;
import 'package:maranatha/utils/constants/sizes.dart';

class MaranathaSortableProducts extends StatelessWidget {
  const MaranathaSortableProducts({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // <<< ------------------- Dropdown------------------>>>
        DropdownButtonFormField(
          decoration: const InputDecoration(prefixIcon: Icon(Iconsax.sort)),
          onChanged: (value) {},
          items:
              [
                    'Name',
                    'Higher price',
                    'Lower price',
                    'Sale',
                    'Newest',
                    'Popularity',
                  ]
                  .map(
                    (option) =>
                        DropdownMenuItem(value: option, child: Text(option)),
                  )
                  .toList(),
        ),
        const SizedBox(height: MaranathaSizes.spaceBtwSections),

        // <<< -------------------- Maranatha Products ----------------->>>
        MaranathaGridLayout(
          itemCount: 10,
          itemBuilder:
              (_, index) =>
                  MaranathaProductCartVertical(imageUrl: MaranathaImages.iron),
        ),
      ],
    );
  }
}
