import 'package:flutter/material.dart';

import '../../../utils/constant/sizes.dart';



class TRoundImage extends StatelessWidget {
  const TRoundImage({
    super.key,
    this.width ,
    this.height ,
    required this.imageurl,
    this.applyImageRadius =true,
    this.border,
    this.backroundColor = Colors.white,
    this.fit = BoxFit.cover,
    this.padding,
    this.isNetworkImage = false,
    this.onPressed,
    this.borderRadius =TSizes.paddingSmall,
  });


  final double? width , height ;
  final String imageurl ;
  final bool applyImageRadius ;
  final BoxBorder? border ;
  final Color backroundColor ;
  final BoxFit ? fit ;
  final EdgeInsetsGeometry? padding;
  final bool isNetworkImage ;
  final VoidCallback? onPressed ;
  final double borderRadius;


  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onPressed,
      child: Container(
        width: width,
        height: height,
        decoration: BoxDecoration(border: border , color: backroundColor, borderRadius: BorderRadius.circular(borderRadius),
        ),
        clipBehavior: Clip.antiAlias, // Required to enable borderRadius clipping
        child: ClipRRect(
          borderRadius:applyImageRadius ?  BorderRadius.circular(borderRadius): BorderRadius.zero,

          child: Image (image: isNetworkImage ? NetworkImage(imageurl) : AssetImage(imageurl) as ImageProvider, fit: fit, width: double.infinity, height: 200,),
        ),
      ),
    );
  }
}
