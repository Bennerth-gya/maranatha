import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import 'package:maranatha/features/shop/controllers/cart_controller.dart';
import 'package:maranatha/features/shop/screens/cart/cart_screen.dart';
import 'package:maranatha/utils/constants/colors.dart';

class MaranathaCartCounterIcon extends StatelessWidget {
  const MaranathaCartCounterIcon({
    super.key,
    required this.onPressed,
    required this.iconColor,
  });

  final Color iconColor;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final cartController = Get.find<CartController>();

    return Obx(() {
      final itemCount = cartController.cartItemCount;
      
      return Stack(
        children: [
          IconButton(
            onPressed: () => Get.to(() => const CartScreen()),
            icon: Icon(Iconsax.shopping_bag, color: iconColor),
          ),
          if (itemCount > 0)
            Positioned(
              right: 0,
              child: Container(
                width: 18,
                height: 18,
                decoration: BoxDecoration(
                  color: MaranathaColors.primaryColor,
                  borderRadius: BorderRadius.circular(100),
                ),
                child: Center(
                  child: Text(
                    itemCount.toString(),
                    style: Theme.of(context).textTheme.labelLarge!.apply(
                      color: MaranathaColors.white,
                      fontSizeFactor: 0.8,
                    ),
                  ),
                ),
              ),
            ),
        ],
      );
    });
  }
}