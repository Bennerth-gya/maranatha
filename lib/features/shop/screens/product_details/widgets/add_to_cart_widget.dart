import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import 'package:maranatha/common/widgets/Icons/Maranatha_circular_icon.dart';
import 'package:maranatha/features/shop/controllers/cart_controller.dart';
import 'package:maranatha/features/shop/models/cart_item_model.dart';
import 'package:maranatha/utils/constants/colors.dart';
import 'package:maranatha/utils/constants/sizes.dart';

class AddToCartWidget extends StatefulWidget {
  final String productId;
  final String productName;
  final String productImage;
  final double price;
  final double? originalPrice;
  final double? discountPercentage;
  final List<String>? availableSizes;
  final List<String>? availableColors;

  const AddToCartWidget({
    super.key,
    required this.productId,
    required this.productName,
    required this.productImage,
    required this.price,
    this.originalPrice,
    this.discountPercentage,
    this.availableSizes,
    this.availableColors,
  });

  @override
  State<AddToCartWidget> createState() => _AddToCartWidgetState();
}

class _AddToCartWidgetState extends State<AddToCartWidget> {
  int quantity = 1;
  String? selectedSize;
  String? selectedColor;
  bool isAddingToCart = false;

  @override
  void initState() {
    super.initState();
    // Set default selections if available
    if (widget.availableSizes != null && widget.availableSizes!.isNotEmpty) {
      selectedSize = widget.availableSizes!.first;
    }
    if (widget.availableColors != null && widget.availableColors!.isNotEmpty) {
      selectedColor = widget.availableColors!.first;
    }
  }

  void _addToCart() {
    if (widget.availableSizes != null && selectedSize == null) {
      Get.snackbar(
        'Size Required',
        'Please select a size',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red,
        colorText: MaranathaColors.white,
      );
      return;
    }

    if (widget.availableColors != null && selectedColor == null) {
      Get.snackbar(
        'Color Required',
        'Please select a color',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red,
        colorText: MaranathaColors.white,
      );
      return;
    }

    setState(() {
      isAddingToCart = true;
    });

    try {
      final cartController = Get.find<CartController>();
      
      final cartItem = CartItemModel(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        productId: widget.productId,
        productName: widget.productName,
        productImage: widget.productImage,
        price: widget.price,
        quantity: quantity,
        selectedSize: selectedSize,
        selectedColor: selectedColor,
        originalPrice: widget.originalPrice,
        discountPercentage: widget.discountPercentage,
      );

      cartController.addToCart(cartItem);

      Get.snackbar(
        'Success',
        'Added to cart successfully!',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: MaranathaColors.primaryColor,
        colorText: MaranathaColors.white,
        duration: const Duration(seconds: 2),
      );
    } catch (e) {
      Get.snackbar(
        'Error',
        'Failed to add item to cart',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red,
        colorText: MaranathaColors.white,
      );
    } finally {
      setState(() {
        isAddingToCart = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(MaranathaSizes.defaultSpace),
      decoration: BoxDecoration(
        color: Theme.of(context).brightness == Brightness.dark 
            ? MaranathaColors.black 
            : MaranathaColors.white,
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(MaranathaSizes.cardRadiusLg),
          topRight: Radius.circular(MaranathaSizes.cardRadiusLg),
        ),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Size Selection
          if (widget.availableSizes != null && widget.availableSizes!.isNotEmpty) ...[
            _buildSelectionSection(
              'Size',
              widget.availableSizes!,
              selectedSize,
              (size) => setState(() => selectedSize = size),
            ),
            const SizedBox(height: MaranathaSizes.spaceBtwItems),
          ],

          // Color Selection
          if (widget.availableColors != null && widget.availableColors!.isNotEmpty) ...[
            _buildSelectionSection(
              'Color',
              widget.availableColors!,
              selectedColor,
              (color) => setState(() => selectedColor = color),
            ),
            const SizedBox(height: MaranathaSizes.spaceBtwItems),
          ],

          // Quantity Selection
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Quantity',
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              Row(
                children: [
                  MaranathaCircularIcon(
                    icon: Iconsax.minus,
                    backgroundColor: MaranathaColors.darkerGrey,
                    width: 40,
                    height: 40,
                    color: MaranathaColors.white,
                    onPressed: () {
                      if (quantity > 1) {
                        setState(() => quantity--);
                      }
                    },
                  ),
                  const SizedBox(width: MaranathaSizes.spaceBtwItems),
                  Text(
                    quantity.toString(),
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(width: MaranathaSizes.spaceBtwItems),
                  MaranathaCircularIcon(
                    icon: Iconsax.add,
                    backgroundColor: MaranathaColors.black,
                    width: 40,
                    height: 40,
                    color: MaranathaColors.white,
                    onPressed: () {
                      setState(() => quantity++);
                    },
                  ),
                ],
              ),
            ],
          ),

          const SizedBox(height: MaranathaSizes.spaceBtwSections),

          // Add to Cart Button
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: isAddingToCart ? null : _addToCart,
              style: ElevatedButton.styleFrom(
                backgroundColor: MaranathaColors.primaryColor,
                foregroundColor: MaranathaColors.white,
                padding: const EdgeInsets.symmetric(vertical: MaranathaSizes.md),
              ),
              child: isAddingToCart
                  ? const SizedBox(
                      height: 20,
                      width: 20,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        valueColor: AlwaysStoppedAnimation<Color>(MaranathaColors.white),
                      ),
                    )
                  : Text(
                      'Add to Cart',
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSelectionSection(
    String title,
    List<String> options,
    String? selectedValue,
    Function(String) onChanged,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: Theme.of(context).textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: MaranathaSizes.sm),
        Wrap(
          spacing: MaranathaSizes.sm,
          children: options.map((option) {
            final isSelected = selectedValue == option;
            return GestureDetector(
              onTap: () => onChanged(option),
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: MaranathaSizes.md,
                  vertical: MaranathaSizes.sm,
                ),
                decoration: BoxDecoration(
                  color: isSelected 
                      ? MaranathaColors.primaryColor 
                      : Colors.transparent,
                  border: Border.all(
                    color: isSelected 
                        ? MaranathaColors.primaryColor 
                        : MaranathaColors.grey,
                  ),
                  borderRadius: BorderRadius.circular(MaranathaSizes.borderRadiusSm),
                ),
                child: Text(
                  option,
                  style: TextStyle(
                    color: isSelected 
                        ? MaranathaColors.white 
                        : MaranathaColors.grey,
                    fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                  ),
                ),
              ),
            );
          }).toList(),
        ),
      ],
    );
  }
} 