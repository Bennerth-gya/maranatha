import 'package:flutter/material.dart';
import 'package:maranatha/common/widgets/texts/section_heading.dart';
import 'package:maranatha/utils/constants/sizes.dart';

class MaranathaBillingAddressSection extends StatelessWidget {
  const MaranathaBillingAddressSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        MaranathaSectionHeading(
          title: 'Shipping Address',
          buttonTitle: 'Change',
          onPressed: () {},
        ),
        Text('NG Technology', style: Theme.of(context).textTheme.bodyLarge),
        const SizedBox(height: MaranathaSizes.spaceBtwItems / 2),
        Row(
          children: [
            const Icon(Icons.phone, color: Colors.grey, size: 16),
            const SizedBox(width: MaranathaSizes.spaceBtwItems),
            Text(
              '(+233) 537355068',
              style: Theme.of(context).textTheme.bodyMedium,
            ),
          ],
        ),
        const SizedBox(height: MaranathaSizes.spaceBtwItems / 2),
        Row(
          children: [
            const Icon(Icons.location_history, color: Colors.grey, size: 16),
            const SizedBox(width: MaranathaSizes.spaceBtwItems),
            Expanded(
              child: Text(
                'Prestea, Huni-Valley',
                style: Theme.of(context).textTheme.bodyMedium,
                softWrap: true,
              ),
            ),
          ],
        ),
      ],
    );
  }
}
