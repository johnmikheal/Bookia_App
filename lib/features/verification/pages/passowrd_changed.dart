import 'package:bookia/components/buttons/main_button.dart';
import 'package:bookia/core/constants/app_images.dart';
import 'package:bookia/core/routes/navigation.dart';
import 'package:bookia/core/routes/routes.dart';
import 'package:bookia/core/utils/colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';

class PassowrdChanged extends StatelessWidget {
  const PassowrdChanged({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              SvgPicture.asset(AppImages.successSvg, width: 150),
              Gap(30),
              Text(
                'OTP Verification',
                style: TextStyle(fontSize: 30, fontWeight: FontWeight.w400),
              ),
              Gap(10),
              Text(
                '   Your password has been changed successfully.',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w400,
                  color: AppColors.greyColor,
                ),
              ),
              Gap(20),
              MainButton(
                text: 'Back to Login',
                onPressed: () {
                  pushAndRemoveUntil(context, Routes.login);
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
