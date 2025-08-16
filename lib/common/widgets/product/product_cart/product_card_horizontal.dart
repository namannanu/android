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

class TProductCardHorizontal extends StatelessWidget {
  const TProductCardHorizontal({super.key});

  @override
  Widget build(BuildContext context) {
    final dark = THelperFunctions.isDarkMode(context);
    return Container(
      width: 310,
      padding: const EdgeInsets.all(1),
      decoration: BoxDecoration(
        color: dark ? TColors.lightblack : TColors.white,
        borderRadius: BorderRadius.circular(TSizes.productImageRadius),
      ),
      child: Row(
        children: [
          /// Thumbnail
          TRoundedContainer(
            height: 120,
            padding: const EdgeInsets.all(TSizes.paddingSmall),
            backgroundColor: dark ? TColors.black : TColors.white,
            child: Stack(
              children: [
                /// Thumbnail Image
                const SizedBox(
                  height: 120,
                  width: 120,
                  child: TRoundImage(
                    imageurl: TImages.chair,
                    applyImageRadius: true,
                  ),
                ),

                /// Sale Tag
                Positioned(
                  top: 12,
                  child: TRoundedContainer(
                    radius: TSizes.paddingSmall,
                    backgroundColor: TColors.secondary.withValues(alpha: 0.8),
                    padding: const EdgeInsets.symmetric(
                      horizontal: TSizes.paddingSmall,
                      vertical: TSizes.paddingtooSmall,
                    ),
                    child: Text(
                      '25%',
                      style: Theme.of(context)
                          .textTheme
                          .labelLarge!
                          .apply(color: TColors.black),
                    ),
                  ),
                ),

                /// Favourite Icon Button
                Positioned(
                  top: 0,
                  right: 0,
                  child: TCircularIconheart(
                    icon: Iconsax.heart5,
                    color: TColors.error,
                  ),
                ),
              ],
            ),
          ),

          /// Details
          SizedBox(
            width: 172,
            child: Padding(
              padding: const EdgeInsets.only(top: TSizes.paddingSmall, left: TSizes.paddingSmall),
              child: Column(
                children: [
                  const Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      TProductTitleText(
                        title: 'Green Nike Half Sleeves Shirt',
                        smallSize: true,
                      ),
                      SizedBox(height: TSizes.spacebtwitems / 2),
                      TBrandTitleWithVerifiedIcon(title: 'Nike'),
                    ],
                  ),
                  
                  const Spacer(),
                  
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      /// Pricing
                      const Flexible(
                        child: TProductPriceText(price: '256.0'),
                      ),
                      
                      /// Add to Cart Button
                      TAddtoCarticon(),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
