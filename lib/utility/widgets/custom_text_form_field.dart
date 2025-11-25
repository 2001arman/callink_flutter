import 'package:flutter/material.dart';
import 'package:voice_to_talk/utility/constants/color_constant.dart';

class CustomTextFormField extends StatefulWidget {
  const CustomTextFormField({
    super.key,
    this.hintText,
    this.isPassword = false,
    this.title,
    this.minLines = 1,
    required this.controller,
    this.onChanged,
    this.isReadOnly = false,
    this.textInputType = TextInputType.text,
    this.validator,
    this.fontSize = 16,
    this.textAlign,
    this.suffixIcon,
    this.elevation,
    this.backgroundColor,
  });

  final String? hintText, title;
  final bool isPassword, isReadOnly;
  final int minLines;
  final TextEditingController controller;
  final Function(String)? onChanged;
  final TextInputType textInputType;
  final String? Function(String?)? validator;
  final double fontSize;
  final TextAlign? textAlign;
  final Widget? suffixIcon;
  final double? elevation;
  final Color? backgroundColor;

  @override
  // ignore: library_private_types_in_public_api
  _CustomTextFormFieldState createState() => _CustomTextFormFieldState();
}

class _CustomTextFormFieldState extends State<CustomTextFormField> {
  bool obscure = true;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (widget.title != null)
          Text(
            widget.title!,
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
        const SizedBox(height: 10),
        widget.isPassword
            ? TextFormField(
                controller: widget.controller,
                obscureText: obscure,
                onChanged: widget.onChanged,
                validator: widget.validator,
                textAlign: widget.textAlign ?? TextAlign.start,
                style: TextStyle(color: Colors.white),
                decoration: InputDecoration(
                  hintText: widget.hintText,
                  suffixIcon: GestureDetector(
                    onTap: () {
                      if (obscure == false) {
                        obscure = true;
                      } else {
                        obscure = false;
                      }
                      setState(() {});
                    },
                    child: obscure
                        ? Icon(Icons.visibility_off, color: Colors.white)
                        : Icon(Icons.visibility, color: Colors.white),
                  ),
                  fillColor: widget.backgroundColor ?? Colors.white,
                  filled: true,
                  contentPadding: const EdgeInsets.symmetric(
                    vertical: 9,
                    horizontal: 14,
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(13),
                    borderSide: BorderSide.none,
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(13),
                    borderSide: BorderSide.none,
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(13),
                    borderSide: BorderSide.none,
                  ),
                ),
              )
            : Material(
                elevation: widget.elevation ?? 0,
                borderOnForeground: false,
                borderRadius: BorderRadius.circular(16),
                color: widget.backgroundColor ?? Colors.white,
                type: widget.elevation == null
                    ? MaterialType.transparency
                    : MaterialType.canvas,
                shadowColor: Colors.white,
                child: TextFormField(
                  controller: widget.controller,
                  onChanged: widget.onChanged,
                  validator: widget.validator,
                  textAlign: widget.textAlign ?? TextAlign.start,
                  style: TextStyle(color: Colors.white),
                  decoration: InputDecoration(
                    contentPadding: const EdgeInsets.symmetric(
                      vertical: 9,
                      horizontal: 14,
                    ),
                    suffixIcon: widget.suffixIcon,
                    hintText: widget.hintText,
                    fillColor: widget.backgroundColor ?? Colors.white,
                    hintStyle: TextStyle(
                      color: ColorConstant.secondaryWhiteColor,
                      fontSize: 14,
                    ),
                    filled: true,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(16),
                      borderSide: BorderSide.none,
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(16),
                      borderSide: BorderSide.none,
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(16),
                      borderSide: BorderSide.none,
                    ),
                  ),
                  maxLines: widget.minLines,
                  keyboardType: widget.textInputType,
                ),
              ),
        const SizedBox(height: 14),
      ],
    );
  }
}
