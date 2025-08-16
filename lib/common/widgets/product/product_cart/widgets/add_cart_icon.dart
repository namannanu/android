import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';

import '../../../../../utils/constant/colors.dart';
import '../../../../../utils/constant/sizes.dart';
import '../../../../../utils/helpers/helper_function.dart';



class TAddtoCarticon extends StatelessWidget {
  const TAddtoCarticon({
    super.key,
  });


  @override
  Widget build(BuildContext context) {
    final dark = THelperFunctions.isDarkMode(context);
    return Container(
      decoration: BoxDecoration(
        color: dark ? TColors.white : Colors.black,
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(TSizes.iconsmall),
          bottomRight: Radius.circular(TSizes.paddingMedium),
        ),
      ),
      width: 30,
      height: 30,
      child:  Icon(Iconsax.add,
        color: dark ?TColors.black : TColors.white , size: TSizes.iconMedium,),
    );
  }
}
