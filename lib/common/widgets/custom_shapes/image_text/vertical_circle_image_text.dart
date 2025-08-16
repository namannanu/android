import 'package:flutter/material.dart';

import '../../../../utils/constant/colors.dart';
import '../../../../utils/constant/sizes.dart';
import '../../../../utils/helpers/helper_function.dart';



class TVerticalImageText extends StatelessWidget {
  const TVerticalImageText({
    super.key,
    required this.image,
    required this.title,
    this.textcolor = TColors.textOnPrimary,
    this.backgroundColor ,
    this.onTap,
  });

  final String image, title;
  final Color textcolor  ;
  final Color? backgroundColor;
  final void Function ()? onTap ;



  @override
  Widget build(BuildContext context) {
    final dark = THelperFunctions.isDarkMode(context);
    return GestureDetector(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.only(right: TSizes.spacebtwitems),
        child: Column(
          children: [
            Container(
              width: 56,
              height: 56,
              padding: EdgeInsets.all(TSizes.paddingSmall),
              decoration: BoxDecoration(
                color: backgroundColor ?? (dark ? TColors.darkBackground : TColors.white),
                borderRadius: BorderRadius.circular(100),
              ),
              child: Center(
                child: Image(
                  image: AssetImage(image), fit: BoxFit.cover, color: dark ? TColors.white : TColors.darkBackground,
                ),
              ),
            ),
            const SizedBox(height: TSizes.spacebtwitems / 2),
            SizedBox(
              width: 55,
              child: Text(
                title,
                style: Theme.of(context)
                    .textTheme
                    .bodySmall!
                    .apply(color: textcolor),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            )
          ],
        ),
      ),
    );
  }
}
