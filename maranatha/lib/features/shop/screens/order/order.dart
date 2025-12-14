import 'package:flutter/material.dart';
import 'package:maranatha/common/widgets/appbar/appbar.dart';
import 'package:maranatha/features/shop/screens/order/orders_list.dart';
import 'package:maranatha/utils/constants/sizes.dart';

class OrderScreen extends StatelessWidget {
  const OrderScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // <<< ------------------ Appbar ------------------>>>
      appBar: MaranathaAppBar(
        title: Text(
          'My Orders',
          style: Theme.of(context).textTheme.headlineSmall,
        ),
        showBackArrow: true,
      ),
      body: const Padding(
        padding: EdgeInsets.all(MaranathaSizes.defaultSpace),

        // <<< ----------------- Orders ------------------->>>
        child: MaranathaOrdersList(),
      ),
    );
  }
}
