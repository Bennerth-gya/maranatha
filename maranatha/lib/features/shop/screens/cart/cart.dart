import 'package:flutter/material.dart';
import 'package:get/get_core/get_core.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:maranatha/common/widgets/appbar/appbar.dart';
import 'package:maranatha/features/shop/screens/cart/carts_items.dart';
import 'package:maranatha/features/shop/screens/checkout/checkout.dart';
import 'package:maranatha/utils/constants/colors.dart';
import 'package:maranatha/utils/constants/sizes.dart';

class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: MaranathaAppBar(
        showBackArrow: true,
        title: Text('Cart', style: Theme.of(context).textTheme.headlineMedium),
      ),
      body: Padding(
        padding: EdgeInsets.all(MaranathaSizes.defaultSpace),
        // <<< ------------ Cart Items ------------>>>
        child: MaranathaCartsItems(),
      ),

      // <<< ------------ Checkout Button ------------>>>
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(MaranathaSizes.defaultSpace),
        child: ElevatedButton(
          onPressed: () => Get.to(() => const CheckoutScreen()),
          child: Text(
            'Checkout \$256',
            style: Theme.of(context).textTheme.headlineMedium!.apply(
              color:
                  Theme.of(context).brightness == Brightness.dark
                      ? MaranathaColors
                          .white // Dark mode
                      : MaranathaColors.black, // Light mode
            ),
          ),
        ),
      ),
    );
  }
}
