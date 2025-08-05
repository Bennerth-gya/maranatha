import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import 'package:maranatha/common/styles/images/Maranatha_Rounded_images.dart';
import 'package:maranatha/common/widgets/Icons/Maranatha_circular_icon.dart';
import 'package:maranatha/common/widgets/products_cart/Maranatha_Rounded_container.dart';
import 'package:maranatha/common/widgets/texts/product_price_text.dart';
import 'package:maranatha/features/shop/controllers/cart_controller.dart';
import 'package:maranatha/features/shop/models/cart_item_model.dart';
import 'package:maranatha/utils/constants/colors.dart';
import 'package:maranatha/utils/constants/sizes.dart';
import 'package:maranatha/utils/helpers/helper_function.dart';

class CartItemWidget extends StatelessWidget {
  const CartItemWidget({
    super.key,
    required this.cartItem,
  });

  final CartItemModel cartItem;

  @override
  Widget build(BuildContext context) {
    final dark = MaranathaHelperFunctions.isDarkMode(context);
    final cartController = Get.find<CartController>();

    return MaranathaRoundedContainer(
      showBorder: true,
      borderColor: dark ? MaranathaColors.darkerGrey : MaranathaColors.grey,
      backgroundColor: Colors.transparent,
      margin: const EdgeInsets.only(bottom: MaranathaSizes.spaceBtwItems),
      child: Padding(
        padding: const EdgeInsets.all(MaranathaSizes.sm),
        child: Row(
          children: [
            // Product Image
            MaranathaRoundedContainer(
              width: 80,
              height: 80,
              backgroundColor: dark ? MaranathaColors.dark : MaranathaColors.light,
              child: MaranathaRoundImage(
                imageUrl: cartItem.productImage,
                applyImagesRadius: true,
              ),
            ),
            const SizedBox(width: MaranathaSizes.spaceBtwItems),

            // Product Details
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Product Name
                  Text(
                    cartItem.productName,
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: MaranathaSizes.xs),

                  // Size and Color
                  if (cartItem.selectedSize != null || cartItem.selectedColor != null)
                    Row(
                      children: [
                        if (cartItem.selectedSize != null) ...[
                          Text(
                            'Size: ${cartItem.selectedSize}',
                            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                              color: MaranathaColors.grey,
                            ),
                          ),
                          if (cartItem.selectedColor != null)
                            const SizedBox(width: MaranathaSizes.sm),
                        ],
                        if (cartItem.selectedColor != null)
                          Text(
                            'Color: ${cartItem.selectedColor}',
                            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                              color: MaranathaColors.grey,
                            ),
                          ),
                      ],
                    ),

                  const SizedBox(height: MaranathaSizes.sm),

                  // Price and Quantity Controls
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      // Price
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          if (cartItem.hasDiscount) ...[
                            Text(
                              '\$${cartItem.originalPrice!.toStringAsFixed(2)}',
                              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                                decoration: TextDecoration.lineThrough,
                                color: MaranathaColors.grey,
                              ),
                            ),
                            const SizedBox(height: MaranathaSizes.xs),
                          ],
                          MaranathaProductPriceText(
                            price: cartItem.price.toString(),
                            isLarge: true,
                          ),
                        ],
                      ),

                      // Quantity Controls
                      Row(
                        children: [
                          MaranathaCircularIcon(
                            icon: Iconsax.minus,
                            backgroundColor: MaranathaColors.darkerGrey,
                            width: 32,
                            height: 32,
                            color: MaranathaColors.white,
                            onPressed: () => cartController.decreaseQuantity(cartItem.id),
                          ),
                          const SizedBox(width: MaranathaSizes.sm),
                          Text(
                            cartItem.quantity.toString(),
                            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(width: MaranathaSizes.sm),
                          MaranathaCircularIcon(
                            icon: Iconsax.add,
                            backgroundColor: MaranathaColors.black,
                            width: 32,
                            height: 32,
                            color: MaranathaColors.white,
                            onPressed: () => cartController.increaseQuantity(cartItem.id),
                          ),
                        ],
                      ),
                    ],
                  ),

                  const SizedBox(height: MaranathaSizes.sm),

                  // Total Price for this item
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Total: \$${cartItem.totalPrice.toStringAsFixed(2)}',
                        style: Theme.of(context).textTheme.titleSmall?.copyWith(
                          fontWeight: FontWeight.bold,
                          color: MaranathaColors.primaryColor,
                        ),
                      ),
                      
                      // Remove Button
                      TextButton.icon(
                        onPressed: () {
                          Get.dialog(
                            AlertDialog(
                              title: const Text('Remove Item'),
                              content: Text('Are you sure you want to remove ${cartItem.productName} from your cart?'),
                              actions: [
                                TextButton(
                                  onPressed: () => Get.back(),
                                  child: const Text('Cancel'),
                                ),
                                TextButton(
                                  onPressed: () {
                                    Get.back();
                                    cartController.removeFromCart(cartItem.id);
                                  },
                                  style: TextButton.styleFrom(
                                    foregroundColor: Colors.red,
                                  ),
                                  child: const Text('Remove'),
                                ),
                              ],
                            ),
                          );
                        },
                        icon: const Icon(Iconsax.trash, size: 16),
                        label: const Text('Remove'),
                        style: TextButton.styleFrom(
                          foregroundColor: Colors.red,
                          padding: const EdgeInsets.symmetric(horizontal: MaranathaSizes.sm),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
} 