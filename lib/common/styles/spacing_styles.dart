import 'package:flutter/material.dart';

import '../../utils/constant/sizes.dart';

class   TSpacingStyle {
  static const EdgeInsetsGeometry
  paddingwithappbarheight =EdgeInsets.only(
    top: TSizes.appBarHeight,
    right: TSizes.defaultSpace,
    bottom: TSizes.defaultSpace,
    left: TSizes.defaultSpace,

  ),
  paddingwithappbarheightwidth =EdgeInsets.only(
  top: TSizes.appBarHeight,
  right: TSizes.spacewidth,
  bottom: TSizes.defaultSpace,
  left: TSizes.defaultSpace,

  );
}
