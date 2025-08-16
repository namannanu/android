import 'package:flutter/material.dart';

import '../../../utils/constant/colors.dart';
import '../../../utils/constant/sizes.dart';
import '../../../utils/helpers/helper_function.dart';

class TCircularIconheart extends StatelessWidget {
  const TCircularIconheart({
    super.key,
    this.width  ,
    this.height ,
    this.size = TSizes.iconMedium,
    this.color,
    required this.icon,
    this.backgroundColor,
    this.onPressed,
  });

  final double? width, height, size;
  final Color? color;
  final IconData? icon;
  final Color? backgroundColor;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    final dark = THelperFunctions.isDarkMode(context);
    final bgColor = backgroundColor ??
        (dark
            ? TColors.black.withValues(alpha: 0.3)
            : TColors.white.withValues(alpha: 0.3));

    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(100),
      ),
      child: IconButton(
        onPressed: onPressed,
        icon: Icon(icon, color: color, size: size),
      ),
    );
  }
}
