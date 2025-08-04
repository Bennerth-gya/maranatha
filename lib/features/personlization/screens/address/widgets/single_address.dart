import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import 'package:maranatha/common/widgets/products_cart/Maranatha_Rounded_container.dart';
import 'package:maranatha/features/personlization/models/address_model.dart';
import 'package:maranatha/utils/constants/colors.dart';
import 'package:maranatha/utils/constants/sizes.dart';
import 'package:maranatha/utils/helpers/helper_function.dart';
import 'package:maranatha/features/personlization/controllers/address_controller.dart';

class MaranathaSingleAddress extends StatelessWidget {
  const MaranathaSingleAddress({
    super.key, 
    required this.selectedAddress,
    required this.address,
    this.onTap,
    this.onEdit,
    this.onDelete,
  });
  
  final bool selectedAddress;
  final AddressModel address;
  final VoidCallback? onTap;
  final VoidCallback? onEdit;
  final VoidCallback? onDelete;

  @override
  Widget build(BuildContext context) {
    final dark = MaranathaHelperFunctions.isDarkMode(context);
    
    return MaranathaRoundedContainer(
      width: double.infinity,
      showBorder: true,
      backgroundColor: selectedAddress 
          ? MaranathaColors.primaryColor.withOpacity(0.1) 
          : Colors.transparent,
      borderColor: selectedAddress
          ? MaranathaColors.primaryColor
          : dark
              ? MaranathaColors.darkerGrey
              : MaranathaColors.grey,
      margin: const EdgeInsets.only(bottom: MaranathaSizes.spaceBtwItems),
      child: Stack(
        children: [
          // Main content
          Padding(
            padding: const EdgeInsets.all(MaranathaSizes.md),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Header with name and default badge
                Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            address.name,
                            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: MaranathaSizes.xs),
                          Text(
                            address.phoneNumber,
                            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                              color: MaranathaColors.grey,
                            ),
                          ),
                        ],
                      ),
                    ),
                    if (address.isDefault)
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: MaranathaSizes.sm,
                          vertical: MaranathaSizes.xs,
                        ),
                        decoration: BoxDecoration(
                          color: MaranathaColors.primaryColor,
                          borderRadius: BorderRadius.circular(MaranathaSizes.sm),
                        ),
                        child: Text(
                          'Default',
                          style: Theme.of(context).textTheme.labelSmall?.copyWith(
                            color: MaranathaColors.white,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                  ],
                ),
                
                const SizedBox(height: MaranathaSizes.sm),
                
                // Address details
                Text(
                  address.street,
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
                const SizedBox(height: MaranathaSizes.xs),
                Text(
                  '${address.city}, ${address.state} ${address.postalCode}',
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
                const SizedBox(height: MaranathaSizes.xs),
                Text(
                  address.country,
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
                
                const SizedBox(height: MaranathaSizes.sm),
                
                // Action buttons
                Row(
                  children: [
                    if (!address.isDefault)
                      Expanded(
                        child: OutlinedButton(
                          onPressed: () {
                            // Set as default
                            Get.find<AddressController>().setDefaultAddress(address.id);
                          },
                          style: OutlinedButton.styleFrom(
                            side: BorderSide(color: MaranathaColors.primaryColor),
                          ),
                          child: Text(
                            'Set as Default',
                            style: TextStyle(color: MaranathaColors.primaryColor),
                          ),
                        ),
                      ),
                    if (!address.isDefault && onEdit != null)
                      const SizedBox(width: MaranathaSizes.sm),
                    if (onEdit != null)
                      Expanded(
                        child: OutlinedButton(
                          onPressed: onEdit,
                          style: OutlinedButton.styleFrom(
                            side: BorderSide(color: MaranathaColors.grey),
                          ),
                          child: Text(
                            'Edit',
                            style: TextStyle(color: MaranathaColors.grey),
                          ),
                        ),
                      ),
                    if (onEdit != null && onDelete != null)
                      const SizedBox(width: MaranathaSizes.sm),
                    if (onDelete != null)
                      Expanded(
                        child: OutlinedButton(
                          onPressed: () {
                            Get.dialog(
                              AlertDialog(
                                title: const Text('Delete Address'),
                                content: const Text('Are you sure you want to delete this address?'),
                                actions: [
                                  TextButton(
                                    onPressed: () => Get.back(),
                                    child: const Text('Cancel'),
                                  ),
                                  TextButton(
                                    onPressed: () {
                                      Get.back();
                                      onDelete!();
                                    },
                                    style: TextButton.styleFrom(
                                      foregroundColor: Colors.red,
                                    ),
                                    child: const Text('Delete'),
                                  ),
                                ],
                              ),
                            );
                          },
                          style: OutlinedButton.styleFrom(
                            side: BorderSide(color: Colors.red),
                          ),
                          child: const Text(
                            'Delete',
                            style: TextStyle(color: Colors.red),
                          ),
                        ),
                      ),
                  ],
                ),
              ],
            ),
          ),
          
          // Selected indicator
          if (selectedAddress)
            Positioned(
              top: MaranathaSizes.sm,
              right: MaranathaSizes.sm,
              child: Container(
                padding: const EdgeInsets.all(MaranathaSizes.xs),
                decoration: BoxDecoration(
                  color: MaranathaColors.primaryColor,
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Iconsax.tick_circle5,
                  color: MaranathaColors.white,
                  size: 16,
                ),
              ),
            ),
        ],
      ),
    );
  }
}