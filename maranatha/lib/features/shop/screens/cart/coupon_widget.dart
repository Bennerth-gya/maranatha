import 'package:flutter/material.dart';
import 'package:maranatha/common/widgets/products_cart/Maranatha_Rounded_container.dart';
import 'package:maranatha/utils/constants/colors.dart';
import 'package:maranatha/utils/constants/sizes.dart';
import 'package:maranatha/utils/helpers/helper_function.dart';

class MaranathaCouponCode extends StatelessWidget {
  const MaranathaCouponCode({super.key});

  @override
  Widget build(BuildContext context) {
    final dark = MaranathaHelperFunctions.isDarkMode(context);
    return MaranathaRoundedContainer(
      showBorder: true,
      backgroundColor: dark ? MaranathaColors.dark : MaranathaColors.white,
      padding: const EdgeInsets.only(
        top: MaranathaSizes.sm,
        bottom: MaranathaSizes.sm,
        right: MaranathaSizes.sm,
        left: MaranathaSizes.md,
      ),
      child: Row(
        children: [
          // <<< --------------- TextField ------------------->>>
          Flexible(
            child: TextFormField(
              decoration: InputDecoration(
                hintText: 'Have a promo code? Enter here...',
                border: InputBorder.none,
                focusedBorder: InputBorder.none,
                enabledBorder: InputBorder.none,
                errorBorder: InputBorder.none,
                disabledBorder: InputBorder.none,
              ),
            ),
          ),

          // <<< ---------------- Button ------------------->>>
          SizedBox(
            width: 60,
            child: ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(
                foregroundColor:
                    dark
                        ? MaranathaColors.white.withOpacity(0.5)
                        : MaranathaColors.dark.withOpacity(0.5),
                backgroundColor: Colors.grey.withOpacity(0.2),
                side: BorderSide(color: Colors.grey.withOpacity(0.2)),
              ),
              child: const Text('Apply'),
            ),
          ),
        ],
      ),
    );
  }
}
