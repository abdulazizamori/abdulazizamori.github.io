// ignore_for_file: use_build_context_synchronously

import 'dart:ui';
// import 'package:firebase_phone_auth_handler/firebase_phone_auth_handler.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:personal_portfolio/Utils/Styles/app_colors.dart';
import 'package:personal_portfolio/Utils/Styles/app_text_styles.dart';

// Imports remain the same

class TestimonialsPopUp extends StatelessWidget {
  void showPopup(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => TestimonialsPopUp(
        testimony: testimony,
      ),
    );
  }

  const TestimonialsPopUp({super.key, required this.testimony});

  final String testimony;

  @override
  Widget build(BuildContext context) {
    return Center(
        child: Material(
      color: Colors.transparent,
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 7.0, sigmaY: 7.0),
        child: Container(
          width: MediaQuery.sizeOf(context).width > 600 ? 700 : 400,
          margin: const EdgeInsets.symmetric(horizontal: 15),
          padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 30),
          decoration: BoxDecoration(
              color: const Color(0xFF1A1A1A),
              borderRadius: BorderRadius.circular(15),
              border: Border.all(color: Color(0xFF3b3b3b), width: 1.5)),
          child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Column(mainAxisSize: MainAxisSize.min, children: [
              Container(
                height: MediaQuery.sizeOf(context).width < 600 ? 50 : 80,
                width: MediaQuery.sizeOf(context).width < 600 ? 50 : 80,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: AppColors.kLightCardBlack,
                  borderRadius: BorderRadius.circular(12),
                  border: BorderDirectional(
                    start: BorderSide(color: Color(0xFF3b3b3b), width: 1.5),
                    top: BorderSide(color: Color(0xFF3b3b3b), width: 1.5),
                  ),
                  image: DecorationImage(
                      image: Image.asset('assets/images/avatar.png').image),
                ),
              ),
              const SizedBox(height: 20),
              Icon(
                FontAwesomeIcons.quoteLeft,
                color: AppColors.kPrimaryYellow,
                size: 50,
              ),
            ]),
            const SizedBox(width: 20),
            Expanded(
                child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                  Text(
                    'Yousef Abbas',
                    style: AppTextStyles.bold30(context),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    '30 Feb 2025',
                    style: AppTextStyles.bold18(context, color: Colors.grey),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    testimony,
                    style: AppTextStyles.regular18(context,
                        color: Colors.grey.shade500),
                  )
                ]))
          ]),
        ),
      ),
    ));
  }
}
