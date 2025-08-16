import 'package:flutter/material.dart';


class TCircularContainer extends StatelessWidget {
  const TCircularContainer({
    super.key,
    this.radius = 400,
    this.child,
    this.width = 400,
    this.height = 400,
    this.padding = 0,
    this.backgroundColor,
    this.margin,
  });

  final double radius;
  final Widget? child;
  final double? width;
  final double? height;
  final Color? backgroundColor;
  final double padding;
  final EdgeInsets? margin;


  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height,
      margin: margin,
      padding: EdgeInsets.all(padding), // <-- Fix: removed `const`
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(radius),
        color: backgroundColor,
      ),
      child: child,
    );
  }
}
