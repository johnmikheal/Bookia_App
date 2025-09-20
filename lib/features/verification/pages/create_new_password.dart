import 'package:bookia/components/buttons/main_button.dart';
import 'package:bookia/components/inputs/custom_text_field.dart';
import 'package:bookia/core/constants/app_images.dart';
import 'package:bookia/core/routes/navigation.dart';
import 'package:bookia/core/routes/routes.dart';
import 'package:bookia/core/utils/colors.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

class CreateNewPassword extends StatelessWidget {
  CreateNewPassword({super.key});

  final passwordController = TextEditingController();
  final passwordConfirmationController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: false,
        automaticallyImplyLeading: false,
        title: GestureDetector(
          onTap: () {
            pop(context);
          },
          child: Image.asset(AppImages.back, width: 41, height: 41),
        ),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(30),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Create new password',
                style: TextStyle(fontSize: 30, fontWeight: FontWeight.w400),
              ),
              Gap(10),
              Text(
                'Your new password must be unique from those previously used.',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w400,
                  color: AppColors.greyColor,
                ),
              ),
              Gap(25),
              CustomTextField(
                controller: passwordController,
                hintText: 'New Password',
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter your new password';
                  }
                  return null;
                },
              ),
              Gap(20),
              CustomTextField(
                controller: passwordConfirmationController,
                hintText: 'Confirm Password ',
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter your confirm password';
                  }
                  return null;
                },
              ),
              Gap(20),
              MainButton(
                text: 'Reset Password',
                onPressed: () {
                  pushTo(context, Routes.passowrdChanged);
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}