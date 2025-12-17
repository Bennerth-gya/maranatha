import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:maranatha/common/widgets/appbar/appbar.dart';
import 'package:maranatha/common/widgets/appbar/tabbar.dart';
import 'package:maranatha/common/widgets/custom_shapes/containers/search_container.dart';
import 'package:maranatha/common/widgets/products_cart/cart_menu_icon.dart';
import 'package:maranatha/common/widgets/products_cart/layouts/grid_layout.dart';
import 'package:maranatha/common/widgets/texts/section_heading.dart';
import 'package:maranatha/features/shop/screens/store/maranatha_brand_cart.dart';
import 'package:maranatha/features/shop/screens/store/maranatha_grid_layout.dart';
import 'package:maranatha/features/shop/screens/store/widgets/category_tab.dart';
import 'package:maranatha/utils/constants/colors.dart';
import 'package:maranatha/utils/constants/sizes.dart';
import 'package:maranatha/utils/helpers/helper_function.dart';

class StoreScreen extends StatelessWidget {
  const StoreScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final dark = MaranathaHelperFunctions.isDarkMode(context);

    return DefaultTabController(
      length: 5,
      child: Scaffold(
        appBar: MaranathaAppBar(
          title: Text(
            'Store',
            style: Theme.of(context).textTheme.headlineMedium,
          ),
          actions: [
            MaranathaCartCounterIcon(
              onPressed: () => const MaranathaBrandCard(showBorder: false),
            ),
          ],
        ),

        body: NestedScrollView(
          headerSliverBuilder: (_, innerBoxScrolled) {
            return [
              SliverAppBar(
                automaticallyImplyLeading: false,
                pinned: true,
                floating: true,
                backgroundColor:
                    dark ? MaranathaColors.black : MaranathaColors.white,
                expandedHeight: 420,

                flexibleSpace: Padding(
                  padding: const EdgeInsets.all(MaranathaSizes.defaultSpace),
                  child: ListView(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    children: [
                      const SizedBox(height: MaranathaSizes.spaceBtwItems),

                      // Search Bar
                      const MaranathaSearchContainer(
                        text: 'Search in store...',
                        showBorder: true,
                        showBackground: false,
                      ),
                      const SizedBox(height: MaranathaSizes.spaceBtwItems),

                      // Featured Brands Title
                      MaranathaSectionHeading(
                        title: 'Featured Brands',
                        showActionButton: true,
                        onPressed: () {},
                      ),
                      const SizedBox(
                        height: MaranathaSizes.spaceBtwItems / 1.5,
                      ),

                      // Featured Brands Grid
                      MaranathaGridLayout(
                        itemCount: 4,
                        mainAxisExtent: 80,
                        itemBuilder: (_, index) {
                          return const MaranathaBrandCart(showBorder: true);
                        },
                      ),
                    ],
                  ),
                ),

                // <<<----------------- TabBars ----------------->>>
                bottom: const MaranathaTabBar(
                  tabs: [
                    Tab(child: Text('Sports')),
                    Tab(child: Text('Clothes')),
                    Tab(child: Text('Cosmetics')),
                    Tab(child: Text('Computer')),
                    Tab(child: Text('Electronics')),
                  ],
                ),
              ),
            ];
          },

          //<<< -------------------- Body ------------------->>>
          body: TabBarView(
            children: [
              MaranathaCategoryTab(),
              MaranathaCategoryTab(),
              MaranathaCategoryTab(),
              MaranathaCategoryTab(),
              MaranathaCategoryTab(),
            ],
          ), // Add other content here if needed
        ),
      ),
    );
  }
}
