import 'package:flutter/material.dart';
import 'package:movies/core/constants/app_colors.dart';

class MyButton extends StatelessWidget {
  final String text;
  final Function()? onTap;
  final double height;
  final double width;
  final Color backgroundColor;
  final Color? borderColor;
  final Color? shadowColor;
  final double borderRadius;
  final Widget? child;
  const MyButton({
    super.key,
    required this.text,
    required this.onTap,
    this.height = 60,
    this.width = double.infinity,
    this.backgroundColor = AppColors.blueColor,
    this.borderColor,
    this.shadowColor,
    this.borderRadius = 10,
    this.child,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
          boxShadow: [
            BoxShadow(
                offset: const Offset(0, 4),
                spreadRadius: 1,
                blurRadius: 2,
                color: shadowColor ??
                    AppColors.primaryColor.withValues(alpha: 0.2))
          ],
          borderRadius: BorderRadius.all(Radius.circular(borderRadius + 1)),
          border: Border.all(color: borderColor ?? backgroundColor)),
      child: ElevatedButton(
        style: ButtonStyle(
            backgroundColor: WidgetStateProperty.all<Color>(backgroundColor),
            shadowColor: WidgetStateProperty.all<Color>(Colors.transparent),
            shape: WidgetStateProperty.all<RoundedRectangleBorder>(
                RoundedRectangleBorder(
                    borderRadius:
                        BorderRadius.all(Radius.circular(borderRadius))))),
        child: child ??
            Text(text,
                style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                    color: Colors.white)),
        onPressed: () => onTap!(),
      ),
    );
  }
}
