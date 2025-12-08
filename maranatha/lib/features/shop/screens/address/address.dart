import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import 'package:maranatha/common/widgets/appbar/appbar.dart';
import 'package:maranatha/features/shop/screens/address/add_new_address.dart';
import 'package:maranatha/features/shop/screens/address/widgets/single_adddress.dart';
import 'package:maranatha/utils/constants/sizes.dart';

class UserAddressScreen extends StatelessWidget {
  const UserAddressScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => const AddNewAddressScreen(),
            ),
          );
        },
        backgroundColor: Colors.blue,
        child: const Icon(Iconsax.add, color: Colors.white),
      ),
      appBar: MaranathaAppBar(
        showBackArrow: true,
        title: Text(
          'Addresses',
          style: Theme.of(context).textTheme.headlineSmall,
        ),
      ),
      //  remove const here
      body: const SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(MaranathaSizes.defaultSpace),
          child: Column(
            children: [
              MaranathaSingleAddress(selectedAddress: true),
              MaranathaSingleAddress(selectedAddress: false),
              MaranathaSingleAddress(selectedAddress: true),
            ],
          ),
        ),
      ),
    );
  }
}
