import 'package:bouncy_dots_loader/bouncy_dots_loader.dart';
import 'package:fit_volt/core/utils/app_colors.dart';
import 'package:flutter/material.dart';

// ignore: must_be_immutable
class CustomLogInLoadingButton extends StatelessWidget {
  CustomLogInLoadingButton({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 56,
      width: double.maxFinite,
      decoration: BoxDecoration(
        color: AppColors.authButtonBackGround,
        borderRadius: BorderRadius.circular(50),
      ),
      child: Center(
        child: ShaderMask(
          blendMode: BlendMode.srcIn,
          shaderCallback: (Rect bounds) {
            return const LinearGradient(
              colors: [
                AppColors.primaryColor,
                AppColors.shadowColor,
                Colors.red,
              ],
              stops: [0.33, 0.33, 0.66],
            ).createShader(bounds);
          },
          child: const BouncyDotsLoader(
            type: AnimatedLoaderType.waveDots,
            size: 40,
            color: Colors.white,
          ),
        ),
      ),
    );
  }
}
