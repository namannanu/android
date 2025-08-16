import 'package:first/utils/constant/sizes.dart';
import 'package:flutter/material.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

import '../../../../../utils/constant/colors.dart';
import '../../../../../utils/device/device_utility.dart';
import '../../../../../utils/helpers/helper_function.dart';
import '../../authentication/controllers.onboarding/onboarding_controller.dart';


class OnBoardingDotNavigation extends StatelessWidget {
  const OnBoardingDotNavigation({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final controller= OnBoardingController.instance;
    final dark =THelperFunctions.isDarkMode(context);
    return Positioned(
        bottom: TDeviceUtils.getBottomNavigationBarHeight() + 25,
        left: TSizes.defaultSpace,

        child: SmoothPageIndicator(
          controller: controller.pageController,
          onDotClicked: controller.dotNavigatorClick,
          count: 3,
          effect: ExpandingDotsEffect(activeDotColor: dark ? TColors.lightGray : TColors.darkGray , dotHeight: 6),
        )
    );
  }
}

