import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';

import '../../../../utils/constant/colors.dart';
import '../../../../utils/constant/sizes.dart';
import '../../../../utils/device/device_utility.dart';
import '../../../../utils/helpers/helper_function.dart';



class TSearchContainer extends StatelessWidget {
  const TSearchContainer({
    super.key,
    required this.text,
    this.icon = Iconsax.search_normal ,
    this.showBackground = true,
    this.showborder = true,
    this.onTap,
    required this.textcolor,
    required this.searchcolor,
    this.padding = const EdgeInsets.symmetric(horizontal: TSizes.defaultSpace),
  });

  final String  text ;
  final IconData? icon;
  final bool showBackground , showborder;
  final VoidCallback? onTap;
  final Color textcolor ;
  final Color searchcolor ;
  final EdgeInsetsGeometry padding ;

  @override
  Widget build(BuildContext context) {
    final dark = THelperFunctions.isDarkMode(context);
    return GestureDetector(
      onTap: onTap,
      child: Padding(
      
        padding: padding,
        child: Container(
          width: TDeviceUtils.getScreenWidth(context),
          padding: const EdgeInsets.all(TSizes.spaceofsearch),
          decoration: BoxDecoration(    //////////////////////////
            color: showBackground ? dark ? TColors.darkBackground : TColors.lightclay : Colors.transparent,
            borderRadius: BorderRadius.circular(TSizes.cardRadiuslarge),
            border: showborder ? Border.all(color: Colors.grey) : null,
          ),
          child: Row(
            children: [
              Icon(icon , color: searchcolor),
              const SizedBox(width: TSizes.spacebtwitems),
              Text(text, style: Theme.of(context).textTheme.bodySmall!.apply(color: textcolor))
            ],
          ),
        ),
      ),
    );
  }
}