import 'package:flutter/material.dart';
import 'package:flutter_app/models/constants.dart';

import 'circular_icon.dart';

class HomeAppBar extends StatelessWidget {
  const HomeAppBar({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: Colors.transparent,
      title: Row(
        children: [
          CircleAvatar(),
          const SizedBox(width: UPConstants.spaceBtwItems),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Welcome back', style: TextStyle(fontSize: 13)),
              Text('Junaet Hasan'),
            ],
          ),
        ],
      ),
      actions: [
        CircularIcon(icon: Icons.notifications_rounded),
        const SizedBox(width: UPConstants.spaceBtwItems),
        CircularIcon(icon: Icons.account_circle_outlined),
      ],
    );
  }
}