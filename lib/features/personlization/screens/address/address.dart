import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:iconsax/iconsax.dart';
import 'package:maranatha/common/widgets/appbar/appbar.dart';
import 'package:maranatha/common/widgets/products_cart/Maranatha_Rounded_container.dart';
import 'package:maranatha/features/personlization/screens/address/add_new_address.dart';
import 'package:maranatha/features/personlization/screens/address/widgets/single_address.dart';
import 'package:maranatha/utils/constants/colors.dart';
import 'package:maranatha/utils/constants/sizes.dart';

class UserAddressScreen extends StatelessWidget {
  const UserAddressScreen({super.key});

  @override
  Widget build(BuildContext context) {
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
        body: const SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.all(MaranathaSizes.defaultSpace),
            child: Column(
              children: [
               MaranathaSingleAddress(selectedAddress: true),
               MaranathaSingleAddress(selectedAddress: false),
              ],
            ),
          ),
        ),

    );
  }
}