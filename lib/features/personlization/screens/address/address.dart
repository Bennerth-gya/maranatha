import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import 'package:maranatha/common/widgets/appbar/appbar.dart';
import 'package:maranatha/features/personlization/controllers/address_controller.dart';
import 'package:maranatha/features/personlization/screens/address/add_new_address.dart';
import 'package:maranatha/features/personlization/screens/address/widgets/single_address.dart';
import 'package:maranatha/utils/constants/colors.dart';
import 'package:maranatha/utils/constants/sizes.dart';

class UserAddressScreen extends StatelessWidget {
  const UserAddressScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Initialize the address controller
    final addressController = Get.put(AddressController());

    return Scaffold(
      floatingActionButton: FloatingActionButton(
        backgroundColor: MaranathaColors.primaryColor,
        onPressed: () => Get.to(() => const AddNewAddressScreen()),
        child: const Icon(Iconsax.add, color: MaranathaColors.white,),
      ),
      appBar: MaranathaAppBar(
        showBackArrow: true,
        title: Text('Addresses', style: Theme.of(context).textTheme.headlineSmall,),
      ),
      body: Obx(() {
        if (addressController.addresses.isEmpty) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(
                  Iconsax.location,
                  size: 80,
                  color: MaranathaColors.grey,
                ),
                const SizedBox(height: MaranathaSizes.spaceBtwItems),
                Text(
                  'No addresses found',
                  style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                    color: MaranathaColors.grey,
                  ),
                ),
                const SizedBox(height: MaranathaSizes.sm),
                Text(
                  'Add your first address to get started',
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: MaranathaColors.grey,
                  ),
                ),
                const SizedBox(height: MaranathaSizes.spaceBtwSections),
                ElevatedButton.icon(
                  onPressed: () => Get.to(() => const AddNewAddressScreen()),
                  icon: const Icon(Iconsax.add),
                  label: const Text('Add Address'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: MaranathaColors.primaryColor,
                    foregroundColor: MaranathaColors.white,
                  ),
                ),
              ],
            ),
          );
        }

        return SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(MaranathaSizes.defaultSpace),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Your Addresses',
                  style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: MaranathaSizes.sm),
                Text(
                  'Manage your delivery addresses',
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: MaranathaColors.grey,
                  ),
                ),
                const SizedBox(height: MaranathaSizes.spaceBtwSections),
                
                // Address list
                ...addressController.addresses.map((address) {
                  final isSelected = addressController.selectedAddress.value?.id == address.id;
                  
                  return MaranathaSingleAddress(
                    selectedAddress: isSelected,
                    address: address,
                    onTap: () => addressController.selectAddress(address),
                    onEdit: () => Get.to(() => AddNewAddressScreen(addressToEdit: address)),
                    onDelete: () => addressController.deleteAddress(address.id),
                  );
                }).toList(),
                
                const SizedBox(height: MaranathaSizes.spaceBtwSections),
                
                // Selected address info
                if (addressController.selectedAddress.value != null)
                  Container(
                    padding: const EdgeInsets.all(MaranathaSizes.md),
                    decoration: BoxDecoration(
                      // ignore: deprecated_member_use
                      color: MaranathaColors.primaryColor.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(MaranathaSizes.borderRadiusMd),
                      border: Border.all(color: MaranathaColors.primaryColor),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            const Icon(
                              Iconsax.tick_circle5,
                              color: MaranathaColors.primaryColor,
                              size: 20,
                            ),
                            const SizedBox(width: MaranathaSizes.sm),
                            Text(
                              'Selected Address',
                              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                                fontWeight: FontWeight.bold,
                                color: MaranathaColors.primaryColor,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: MaranathaSizes.sm),
                        Text(
                          addressController.selectedAddress.value!.fullAddress,
                          style: Theme.of(context).textTheme.bodyMedium,
                        ),
                      ],
                    ),
                  ),
              ],
            ),
          ),
        );
      }),
    );
  }
}