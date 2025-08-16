// ignore_for_file: unnecessary_import

import 'package:first/features/authentication/screens/password_configuration/reset_password.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:iconsax/iconsax.dart';

import '../../../../utils/constant/sizes.dart';
import '../../../../utils/constant/text_string.dart';



class ForgotPasswordScreen extends StatelessWidget {
  const ForgotPasswordScreen({super.key,});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(TSizes.defaultSpace),
          child: Column(
            children: [
              Text(TTexts.forgotpassword , style: Theme.of(context).textTheme.headlineMedium),
              const SizedBox(height: TSizes.spacebtwitems),
              Text(TTexts.forgotpasswordSubtitle , style: Theme.of(context).textTheme.titleSmall),
              const SizedBox(height: TSizes.spacebtwitems*2),

              TextFormField(
                decoration: InputDecoration(
                  labelText: TTexts.email,
                  prefixIcon: Icon(Icons.email),
                  suffixIcon: Icon(Iconsax.direct_right),
                ),

              ),
              SizedBox(height: TSizes.spacebtwitems),

              SizedBox(width: double.infinity,child: ElevatedButton(onPressed: ()=> Get.to(()=> ResetPasswordScreen()),child:  Text(TTexts.tcontinue)),),




            ],
          ),
        ),
      ),
    );
  }
}


