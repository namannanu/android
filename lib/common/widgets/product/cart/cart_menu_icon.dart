import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';

import '../../../../utils/constant/colors.dart';
 



class TCartCounterIcon extends StatelessWidget {
  const TCartCounterIcon({
    super.key,
    required this.onPressed,
     this.iconColor = TColors.textOnPrimary ,
  });
  final VoidCallback onPressed;
  final Color? iconColor;

  @override
  Widget build(BuildContext context) {

    return
      Stack(
      children: [
        IconButton(onPressed: onPressed, icon:  Icon(Iconsax.shopping_cart,color:iconColor ,)),
        Positioned(
            right: 0,
            child: Container(
              width: 18,
              height:18,
              decoration: BoxDecoration(
                color: TColors.lightclay,
                borderRadius: BorderRadius.circular(100),

              ),
              child: Center(
                child: Text('2',style: Theme.of(context).textTheme.bodySmall!.apply(color:TColors.textOnPrimary),
                ),
              ),
            )

        )],
    );
  }
}
