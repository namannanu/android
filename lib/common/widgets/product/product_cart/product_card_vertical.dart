import 'package:first/common/widgets/banner/t_rounded_image.dart';
import 'package:first/common/widgets/product/product_cart/widgets/add_cart_icon.dart';
import 'package:first/utils/helpers/helper_function.dart';
import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import '../../../../utils/constant/colors.dart';
import '../../../../utils/constant/image_strings.dart';
import '../../../../utils/constant/sizes.dart';
import '../../banner/brand_title_verifiy.dart';
import '../../custom_shapes/container/rounded_container.dart';
import '../../icon/t_circular_icon.dart';
import '../../layout/product_price_text.dart';
import '../../texts/product_title_text.dart';





class TProductCardVertical extends StatelessWidget {
  const TProductCardVertical({super.key});

  @override
  Widget build(BuildContext context) {
    final dark = THelperFunctions.isDarkMode(context);
    return   GestureDetector(
      onTap: () {},
      child: Container(
        width: 180 ,
        padding: const EdgeInsets.all(1),
        decoration: BoxDecoration(
         // boxShadow: [TShadowstyle.verticalProductShadow],
          color: dark ? TColors.lightblack : TColors.white,
          borderRadius: BorderRadius.circular(TSizes.productImageRadius),
        ),
        child: Column(
          children: [

            TRoundedContainer(
              height: 180,
              padding: const EdgeInsets.all(TSizes.paddingSmall),
              backgroundColor: dark? TColors.black : TColors.white ,
              child: Stack(
                children: [
                  const TRoundImage(imageurl: TImages.chair,applyImageRadius: true,),

                  Positioned(
                    top: 12,
                    child: TRoundedContainer(
                      radius: TSizes.paddingSmall,
                      backgroundColor: TColors.secondary.withValues(alpha: 0.8),
                      padding: const EdgeInsets.symmetric(horizontal: TSizes.paddingSmall, vertical: TSizes.paddingtooSmall),
                      child: Text(' 25%', style: Theme.of(context).textTheme.labelLarge!.apply(color: TColors.black),
                    )
                    ),
                  ),

                  Positioned(
                      top:0 ,
                      right:0 ,
                      child: TCircularIconheart(icon: Iconsax.heart5, color: TColors.error,)),


                ],
              ),
            ),
             const SizedBox(height: TSizes.spacebtwitems/2,),


              Padding(
                 padding: EdgeInsets.only(left: TSizes.paddingSmall),
                 child:Column(
                   crossAxisAlignment: CrossAxisAlignment.start,
                   children: [
                     TProductTitleText(title: 'hii',smallSize: false,),
                     SizedBox(height: TSizes.spacebtwitems/2,),
                     TBrandTitleWithVerifiedIcon(title: 'Nikr',),


                   ]
                 )
             ),
            Spacer(),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [

                Padding(
                  padding: const EdgeInsets.only(left: TSizes.paddingSmall),
                  child: TProductPriceText(price: '50'),
                ),
                const SizedBox(width: TSizes.paddingMediumLarge),

                TAddtoCarticon(),
              ],
            ),

          ],
        ),
      ),
    );
  }
}


