import 'package:flutter/material.dart';
import 'package:voice_to_talk/utility/constants/color_constant.dart';

class MyButton extends StatelessWidget {
  const MyButton({
    super.key,
    required this.text,
    required this.ontTap,
    this.backgroundColor,
    this.textColor,
    this.paddingVertical,
  });
  final String text;
  final VoidCallback ontTap;
  final Color? backgroundColor, textColor;
  final double? paddingVertical;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: ontTap,
      child: Container(
        width: double.infinity,
        padding: EdgeInsets.symmetric(vertical: paddingVertical ?? 14),
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: backgroundColor ?? ColorConstant.blueTextColor,
          borderRadius: BorderRadius.circular(18),
          boxShadow: [
            BoxShadow(
              offset: const Offset(0, 4),
              blurRadius: 4,
              color: Colors.black.withValues(alpha: 0.20),
            ),
          ],
        ),
        child: Text(
          text,
          style: TextStyle(fontWeight: FontWeight.bold, color: textColor),
        ),
      ),
    );
  }
}
