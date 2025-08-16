import 'package:first/utils/constant/image_strings.dart';
import 'package:first/utils/helpers/helper_function.dart';
import 'package:flutter/material.dart';

import '../../../../utils/constant/sizes.dart';
import '../../../../utils/constant/text_string.dart';


class ResetPasswordScreen extends StatelessWidget {
  const ResetPasswordScreen({super.key,});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(TSizes.defaultSpace),
          child: Column(
            children: [
              Image(image: const AssetImage(TImages.onboarding1), width: THelperFunctions.screenWidth()),
              const SizedBox(height: TSizes.spacebtwSection),

              Text(TTexts.changeyourpasswordtitle,
                  style: Theme.of(context).textTheme.headlineMedium, textAlign: TextAlign.center),
              const SizedBox(height: TSizes.space),
              Text(TTexts.changeyourpasswordtitlesub,
                  style: Theme.of(context).textTheme.labelMedium, textAlign: TextAlign.center),
              const SizedBox(height: TSizes.space),

         SizedBox(width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {},
                  child: Text(TTexts.tcontinue),
                ),

              ),
               SizedBox(height: TSizes.spacebtwSection),
              SizedBox(
                child: TextButton(
                  onPressed: () {},
                  child: Text(TTexts.rsend),
                ),




              )

            ],
          ),
        ),
      ),
    );
  }
}
