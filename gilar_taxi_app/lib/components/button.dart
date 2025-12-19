import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:gilar_taxi_app/style/style.dart';

class CustomButton1 extends StatelessWidget {
  String title;
  Color? bgColor;
  Color? border;
  bool isLoading = false;
  VoidCallback callback;
  CustomButton1({
    super.key,
    required this.title,
    required this.callback,
    this.bgColor,
    this.border,
    this.isLoading = false,
  });

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: callback,
      style: AppButtonStyles.primaryButton.copyWith(
        backgroundColor: bgColor != null
            ? WidgetStateProperty.all(bgColor)
            : WidgetStateProperty.all(AppColors.primaryBlack),
        shape: WidgetStateProperty.all(
          RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(5.0),
            side: BorderSide(
              color: border != null ? border! : AppColors.primaryBlack,
            ),
          ),
        ),
      ),
      child: Center(
        child: isLoading
            ? SpinKitFadingCircle(color: Colors.white, size: 20.0)
            : Text(title, style: AppTextStyles.buttonText),
      ),
    );
  }
}
