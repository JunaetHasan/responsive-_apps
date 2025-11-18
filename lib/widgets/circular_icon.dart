import 'package:flutter/material.dart';
import 'package:flutter_app/models/constants.dart';

import '../models/helpers.dart';

class CircularIcon extends StatelessWidget {
  const CircularIcon({super.key, required this.icon});

  final IconData icon;

  @override
  Widget build(BuildContext context) {
    final isDark = HelperFunctions.isDark(context);
    return Container(
      padding: EdgeInsets.all(5),
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(
          color: isDark ? UPConstants.light : UPConstants.dark,
        ),
      ),
      child: Icon(icon,size: 18,),
    );
  }
}
