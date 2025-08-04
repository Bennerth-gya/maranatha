import 'package:flutter/material.dart';

class MaranathaSectionHeading extends StatelessWidget {
  const MaranathaSectionHeading({
    super.key,
    this.textColor,
    this.showActionButton = true,
    required this.title,
    this.buttonTitle = 'View all',
    this.onPressed,
  });

  final Color? textColor;
  final bool showActionButton;
  final String title, buttonTitle;
  final void Function()? onPressed;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: textColor != null 
            ? Theme.of(context).textTheme.headlineSmall!.apply(color: textColor)
            : Theme.of(context).textTheme.headlineSmall,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        if (showActionButton)
          TextButton(
            onPressed: onPressed,
            child: Text(buttonTitle, style: TextStyle(color: textColor ?? Colors.black)),
          ),
      ],
    );
  }
}
