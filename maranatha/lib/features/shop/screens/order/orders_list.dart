import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import 'package:maranatha/common/widgets/products_cart/Maranatha_Rounded_container.dart';
import 'package:maranatha/utils/constants/colors.dart';
import 'package:maranatha/utils/constants/sizes.dart';
import 'package:maranatha/utils/helpers/helper_function.dart';

class MaranathaOrdersList extends StatelessWidget {
  const MaranathaOrdersList({super.key});

  @override
  Widget build(BuildContext context) {
    final dark = MaranathaHelperFunctions.isDarkMode(context);
    return ListView.separated(
      shrinkWrap: true,
      itemCount: 10,
      separatorBuilder:
          (_, _) => const SizedBox(height: MaranathaSizes.spaceBtwItems),
      itemBuilder:
          (_, index) => MaranathaRoundedContainer(
            showBorder: true,
            padding: const EdgeInsets.all(MaranathaSizes.md),
            backgroundColor:
                dark ? MaranathaColors.grey : MaranathaColors.light,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Row(
                  children: [
                    // <<< ------------- 1 Icon --------------->>>
                    Icon(Iconsax.ship),
                    SizedBox(width: MaranathaSizes.spaceBtwItems / 2),

                    // <<< ----------------- 2 Status and Date ---------------->>>
                    Expanded(
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'processing',
                            style: Theme.of(context).textTheme.bodyLarge!.apply(
                              color: MaranathaColors.primaryColor,
                              fontWeightDelta: 1,
                            ),
                          ),
                          Text(
                            '13 Dec 2025',
                            style: Theme.of(context).textTheme.headlineSmall,
                          ),
                        ],
                      ),
                    ),
                    IconButton(
                      onPressed: () {},
                      icon: const Icon(
                        Iconsax.arrow_right_34,
                        size: MaranathaSizes.Iconsm,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: MaranathaSizes.spaceBtwItems),

                // <<< ---------------- Row 2 --------------------->>>
                Row(
                  children: [
                    Expanded(
                      child: Row(
                        children: [
                          // <<< ------------- 1 Icon --------------->>>
                          Icon(Iconsax.tag),
                          SizedBox(width: MaranathaSizes.spaceBtwItems / 2),

                          // <<< ----------------- 2 Status and Date ---------------->>>
                          Expanded(
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Order',
                                  style: Theme.of(
                                    context,
                                  ).textTheme.bodyLarge!.apply(
                                    color: MaranathaColors.primaryColor,
                                    fontWeightDelta: 1,
                                  ),
                                ),
                                Text(
                                  '#1254343',
                                  style:
                                      Theme.of(context).textTheme.headlineSmall,
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),

                    Expanded(
                      child: Row(
                        children: [
                          // <<< ------------- 1 Icon --------------->>>
                          Icon(Iconsax.calendar),
                          SizedBox(width: MaranathaSizes.spaceBtwItems / 2),

                          // <<< ----------------- 2 Status and Date ---------------->>>
                          Expanded(
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Shipping Date',
                                  style: Theme.of(
                                    context,
                                  ).textTheme.bodyLarge!.apply(
                                    color: MaranathaColors.primaryColor,
                                    fontWeightDelta: 1,
                                  ),
                                ),
                                Text(
                                  '13 Dec 2025',
                                  style:
                                      Theme.of(context).textTheme.headlineSmall,
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
    );
  }
}
