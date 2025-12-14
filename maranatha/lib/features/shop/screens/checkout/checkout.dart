import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:maranatha/common/widgets/appbar/appbar.dart';
import 'package:maranatha/common/widgets/products_cart/Maranatha_Rounded_container.dart';
import 'package:maranatha/common/widgets/success_screen/success_screen.dart';
import 'package:maranatha/features/shop/screens/cart/carts_items.dart';
import 'package:maranatha/features/shop/screens/cart/coupon_widget.dart';
import 'package:maranatha/features/shop/screens/checkout/widgets/billing_amount_section.dart';
import 'package:maranatha/features/shop/screens/checkout/widgets/billing_payment_section.dart';
import 'package:maranatha/navigation_menu.dart';
import 'package:maranatha/utils/constants/colors.dart';
import 'package:maranatha/utils/constants/image_strings.dart';
import 'package:maranatha/utils/constants/sizes.dart';
import 'package:maranatha/utils/helpers/helper_function.dart';

class CheckoutScreen extends StatelessWidget {
  const CheckoutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final dark = MaranathaHelperFunctions.isDarkMode(context);
    return Scaffold(
      appBar: MaranathaAppBar(
        showBackArrow: true,
        title: Text(
          'Order Review',
          style: Theme.of(context).textTheme.headlineSmall,
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsetsGeometry.all(MaranathaSizes.defaultSpace),
          child: Column(
            children: [
              // <<< ---------------- Items In Cart ---------------- >>>
              const MaranathaCartsItems(showAddRemoveButtons: false),
              const SizedBox(height: MaranathaSizes.spaceBtwSections),

              // <<< ------------------ Coupon TextField --------------->>>
              MaranathaCouponCode(),
              const SizedBox(height: MaranathaSizes.spaceBtwSections),

              // <<< ---------------- Billing Section -------------------->>>
              MaranathaRoundedContainer(
                showBorder: true,
                padding: const EdgeInsets.all(MaranathaSizes.sm),
                backgroundColor:
                    dark ? MaranathaColors.black : MaranathaColors.white,
                child: Column(
                  children: [
                    // <<< --------------- Pricing ----------------->>>
                    MaranathaBillingAmountSection(),
                    const SizedBox(height: MaranathaSizes.spaceBtwItems),

                    // <<< ------------- Divider -------------->>>
                    Divider(),
                    const SizedBox(height: MaranathaSizes.spaceBtwItems),

                    // <<<---------------Payment Section ----------------->>>
                    MaranathaBillingPaymentSection(),
                    const SizedBox(height: MaranathaSizes.spaceBtwItems),

                    // <<< ---------------- Address -------------->>>
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
      // <<< ------------ Checkout Button ------------>>>
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(MaranathaSizes.defaultSpace),
        child: ElevatedButton(
          onPressed:
              () => Get.to(
                () => SuccessScreen(
                  image: MaranathaImages.staticSuccessIllustration,
                  title: 'Payment Success',
                  subTitle: 'Your items will be shipped soon',
                  onPressed: () => Get.offAll(() => const NavigationMenu()),
                ),
              ),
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
