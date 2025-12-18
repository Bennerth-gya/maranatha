import 'package:flutter/material.dart';
import 'package:maranatha/common/widgets/products_cart/Maranatha_Rounded_container.dart';
import 'package:maranatha/common/widgets/texts/section_heading.dart';
import 'package:maranatha/utils/constants/colors.dart';
import 'package:maranatha/utils/constants/image_strings.dart';
import 'package:maranatha/utils/constants/sizes.dart';
import 'package:maranatha/utils/helpers/helper_function.dart';

class MaranathaBillingPaymentSection extends StatelessWidget {
  const MaranathaBillingPaymentSection({super.key});

  @override
  Widget build(BuildContext context) {
    final dark = MaranathaHelperFunctions.isDarkMode(context);
    return Column(
      children: [
        // <<< ------------- Heading ----------->>>
        MaranathaSectionHeading(
          title: 'Payment Method',
          buttonTitle: 'Change',
          onPressed: () {},
        ),
        const SizedBox(height: MaranathaSizes.spaceBtwItems / 2),
        Row(
          children: [
            MaranathaRoundedContainer(
              width: 60,
              height: 60,
              backgroundColor:
                  dark ? MaranathaColors.light : MaranathaColors.white,
              padding: const EdgeInsets.all(MaranathaSizes.sm),
              child: const Image(
                image: AssetImage(MaranathaImages.paypallogo),
                fit: BoxFit.contain,
              ),
            ),
            const SizedBox(width: MaranathaSizes.spaceBtwItems / 2),
            Text('Paypal', style: Theme.of(context).textTheme.bodyLarge),
          ],
        ),
      ],
    );
  }
}
