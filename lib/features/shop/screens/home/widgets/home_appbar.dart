import 'package:flutter/material.dart';
import 'package:maranatha/common/widgets/appbar/appbar.dart';
import 'package:maranatha/common/widgets/products_cart/cart_menu_icon.dart';
import 'package:maranatha/utils/constants/colors.dart';
import 'package:maranatha/utils/constants/text_strings.dart';


class MaranathaHomeAppBar extends StatelessWidget {
  const MaranathaHomeAppBar({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return MaranathaAppBar(
      title: Column(
        children: [
          Text(MaranathaTexts.homeAppbarTitle, style: Theme.of(context).textTheme.labelMedium!.apply(color: Theme.of(context).brightness == Brightness.dark ? Colors.white70 : Colors.black54)),
          Text(MaranathaTexts.homeAppbarSubTitle, style: Theme.of(context).textTheme.headlineSmall!.apply(color: Theme.of(context).brightness == Brightness.dark ? Colors.white : Colors.black),)
        ],
      ),
      actions: [
        MaranathaCartCounterIcon(onPressed: () {}, iconColor: MaranathaColors.white,)
      ],
    );
  }
}

