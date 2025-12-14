import 'package:flutter/material.dart';
import 'package:maranatha/common/widgets/appbar/appbar.dart';
import 'package:maranatha/common/widgets/products_cart/sortable/sortable_products.dart';
import 'package:maranatha/utils/constants/sizes.dart';

class AllProducts extends StatelessWidget {
  const AllProducts({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const MaranathaAppBar(
        title: Text('Popular products'),
        showBackArrow: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(MaranathaSizes.defaultSpace),
        child: MaranathaSortableProducts(),
      ),
    );
  }
}
