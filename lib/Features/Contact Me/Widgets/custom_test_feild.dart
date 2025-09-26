import 'package:flutter/material.dart';
import 'package:personal_portfolio/Utils/Styles/app_colors.dart';
import 'package:personal_portfolio/Utils/Styles/app_text_styles.dart';

class CustomTestFeild extends StatelessWidget {
  /// {@macro custom_test_feild}
  const CustomTestFeild({
    super.key, // ignore: unused_element
    required this.hintText,
    required this.controller,
    this.isEmail = false,
  });

  final String hintText;
  final TextEditingController controller;
  final bool isEmail;

  @override
  Widget build(BuildContext context) => TextFormField(
        decoration: InputDecoration(
          border: OutlineInputBorder(
            borderRadius: BorderRadius.all(Radius.circular(10)),
            borderSide: BorderSide(color: AppColors.kLightCardBlack),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.all(Radius.circular(10)),
            borderSide: BorderSide(color: AppColors.kPrimaryYellow),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.all(Radius.circular(10)),
            borderSide: BorderSide(color: AppColors.kLightCardBlack),
          ),
          errorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.all(Radius.circular(10)),
            borderSide: BorderSide(color: Colors.red),
          ),
          hintText: hintText,
          hintStyle: AppTextStyles.regular16(context, color: Colors.grey),
        ),
        cursorColor: AppColors.kPrimaryYellow,
        autovalidateMode: AutovalidateMode.onUnfocus,
        validator: (value) {
          if (value == null || value.isEmpty) {
            return 'Required';
          }
          if (isEmail && isEmailValid(value) == false) {
            return 'Invalid email';
          }
          return null;
        },
        controller: controller,
        style: AppTextStyles.regular16(context, color: Colors.grey),
        maxLines: hintText == 'Your Message' ? 5 : 1,
      );

  bool isEmailValid(String email) {
    return RegExp(r'^.+@[a-zA-Z]+\.{1}[a-zA-Z]+(\.{0,1}[a-zA-Z]+)$')
        .hasMatch(email);
  }
}
