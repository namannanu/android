
import 'package:flutter/material.dart';

import '../../../utils/constant/colors.dart';
import '../../../utils/helpers/helper_function.dart';


class TProductPriceText extends StatelessWidget {
  const TProductPriceText({
    super.key,
     this.currency = "₹",
    required this.price,
     this.maxlines=1,
     this.isLarge = false,
     this.lineThrough = false,
  });
final String currency , price;
final int maxlines ;
final bool isLarge ;
final bool lineThrough ;

  @override
  Widget build(BuildContext context) {
    final dark = THelperFunctions.isDarkMode(context);
    return
      Text(currency + price,
      maxLines: maxlines,
      overflow: TextOverflow.ellipsis,
      style: isLarge ?
            dark
                ? Theme.of(context).textTheme.headlineMedium!.apply(decoration: lineThrough? TextDecoration.lineThrough : null,color: TColors.white)
                : Theme.of(context).textTheme.headlineMedium!.apply(decoration: lineThrough? TextDecoration.lineThrough : null,color: TColors.black)


          :
      dark
          ? Theme.of(context).textTheme.headlineMedium!.apply(decoration: lineThrough? TextDecoration.lineThrough : null,color: TColors.white)
          : Theme.of(context).textTheme.headlineMedium!.apply(decoration: lineThrough? TextDecoration.lineThrough : null,color: TColors.black)
      );
  }
}
