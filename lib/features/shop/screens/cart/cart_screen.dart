import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import 'package:maranatha/common/widgets/appbar/appbar.dart';
import 'package:maranatha/common/widgets/products_cart/Maranatha_Rounded_container.dart';
import 'package:maranatha/features/shop/controllers/cart_controller.dart';
import 'package:maranatha/features/shop/screens/cart/widgets/cart_item.dart';
import 'package:maranatha/utils/constants/colors.dart';
import 'package:maranatha/utils/constants/sizes.dart';
import 'package:maranatha/utils/helpers/helper_function.dart';

class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final cartController = Get.put(CartController());

    return Scaffold(
      appBar: MaranathaAppBar(
        showBackArrow: true,
        title: Text(
          'Shopping Cart',
          style: Theme.of(context).textTheme.headlineSmall,
        ),
        actions: [
          Obx(() {
            if (!cartController.isCartEmpty) {
              return IconButton(
                onPressed: () {
                  Get.dialog(
                    AlertDialog(
                      title: const Text('Clear Cart'),
                      content: const Text('Are you sure you want to clear your entire cart?'),
                      actions: [
                        TextButton(
                          onPressed: () => Get.back(),
                          child: const Text('Cancel'),
                        ),
                        TextButton(
                          onPressed: () {
                            Get.back();
                            cartController.clearCart();
                          },
                          style: TextButton.styleFrom(
                            foregroundColor: Colors.red,
                          ),
                          child: const Text('Clear'),
                        ),
                      ],
                    ),
                  );
                },
                icon: const Icon(Iconsax.trash),
              );
            }
            return const SizedBox.shrink();
          }),
        ],
      ),
      body: Obx(() {
        if (cartController.isCartEmpty) {
          return _buildEmptyCart(context);
        }

        return Column(
          children: [
            // Cart Items List
            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.all(MaranathaSizes.defaultSpace),
                itemCount: cartController.cartItems.length,
                itemBuilder: (context, index) {
                  return CartItemWidget(
                    cartItem: cartController.cartItems[index],
                  );
                },
              ),
            ),

            // Cart Summary
            _buildCartSummary(context, cartController),
          ],
        );
      }),
    );
  }

  Widget _buildEmptyCart(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(MaranathaSizes.defaultSpace),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(
              Iconsax.shopping_bag,
              size: 80,
              color: MaranathaColors.grey,
            ),
            const SizedBox(height: MaranathaSizes.spaceBtwItems),
            Text(
              'Your cart is empty',
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                color: MaranathaColors.grey,
              ),
            ),
            const SizedBox(height: MaranathaSizes.sm),
            Text(
              'Add some products to get started',
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: MaranathaColors.grey,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: MaranathaSizes.spaceBtwSections),
            ElevatedButton.icon(
              onPressed: () => Get.back(),
              icon: const Icon(Iconsax.shop),
              label: const Text('Start Shopping'),
              style: ElevatedButton.styleFrom(
                backgroundColor: MaranathaColors.primaryColor,
                foregroundColor: MaranathaColors.white,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCartSummary(BuildContext context, CartController cartController) {
    final dark = MaranathaHelperFunctions.isDarkMode(context);

    return MaranathaRoundedContainer(
      showBorder: true,
      borderColor: dark ? MaranathaColors.darkerGrey : MaranathaColors.grey,
      backgroundColor: dark ? MaranathaColors.black : MaranathaColors.white,
      child: Padding(
        padding: const EdgeInsets.all(MaranathaSizes.defaultSpace),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Summary Title
            Text(
              'Order Summary',
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: MaranathaSizes.spaceBtwItems),

            // Summary Details
            _buildSummaryRow('Subtotal', '\$${cartController.subtotal.toStringAsFixed(2)}'),
            
            if (cartController.totalSavings > 0)
              _buildSummaryRow(
                'Savings',
                '-\$${cartController.totalSavings.toStringAsFixed(2)}',
                valueColor: Colors.green,
              ),
            
            _buildSummaryRow('Tax', '\$${cartController.taxAmount.toStringAsFixed(2)}'),
            
            _buildSummaryRow(
              'Shipping',
              cartController.isEligibleForFreeShipping ? 'Free' : '\$${cartController.shippingCost.toStringAsFixed(2)}',
              valueColor: cartController.isEligibleForFreeShipping ? Colors.green : null,
            ),

            // Free shipping message
            if (!cartController.isEligibleForFreeShipping)
              Container(
                margin: const EdgeInsets.only(top: MaranathaSizes.sm),
                padding: const EdgeInsets.all(MaranathaSizes.sm),
                decoration: BoxDecoration(
                  // ignore: deprecated_member_use
                  color: MaranathaColors.primaryColor.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(MaranathaSizes.borderRadiusSm),
                ),
                child: Row(
                  children: [
                    const Icon(
                      Iconsax.truck,
                      size: 16,
                      color: MaranathaColors.primaryColor,
                    ),
                    const SizedBox(width: MaranathaSizes.xs),
                    Expanded(
                      child: Text(
                        'Add \$${(50.0 - cartController.subtotal).toStringAsFixed(2)} more for free shipping',
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: MaranathaColors.primaryColor,
                        ),
                      ),
                    ),
                  ],
                ),
              ),

            const Divider(height: MaranathaSizes.spaceBtwSections),

            // Total
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Total',
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  '\$${cartController.totalAmount.toStringAsFixed(2)}',
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: MaranathaColors.primaryColor,
                  ),
                ),
              ],
            ),

            const SizedBox(height: MaranathaSizes.spaceBtwSections),

            // Checkout Button
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  // TODO: Navigate to checkout screen
                  Get.snackbar(
                    'Coming Soon',
                    'Checkout functionality will be implemented soon!',
                    snackPosition: SnackPosition.BOTTOM,
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: MaranathaColors.primaryColor,
                  foregroundColor: MaranathaColors.white,
                  padding: const EdgeInsets.symmetric(vertical: MaranathaSizes.md),
                ),
                child: Text(
                  'Proceed to Checkout',
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),

            const SizedBox(height: MaranathaSizes.sm),

            // Continue Shopping Button
            SizedBox(
              width: double.infinity,
              child: OutlinedButton(
                onPressed: () => Get.back(),
                style: OutlinedButton.styleFrom(
                  side: const BorderSide(color: MaranathaColors.primaryColor),
                  padding: const EdgeInsets.symmetric(vertical: MaranathaSizes.md),
                ),
                child: const Text(
                  'Continue Shopping',
                  style: TextStyle(
                    color: MaranathaColors.primaryColor,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSummaryRow(String label, String value, {Color? valueColor}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: MaranathaSizes.sm),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: const TextStyle(fontSize: 16),
          ),
          Text(
            value,
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: valueColor,
            ),
          ),
        ],
      ),
    );
  }
} 