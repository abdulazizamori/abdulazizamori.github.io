import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:personal_portfolio/Features/About/Widget/about_me_section.dart';
import 'package:personal_portfolio/Features/About/Widget/testimonials_section.dart';
import 'package:personal_portfolio/Features/About/Widget/what_am_doing_section.dart';
import 'package:personal_portfolio/Utils/Styles/app_colors.dart';

class AboutMeScreen extends StatelessWidget {
  const AboutMeScreen({
    super.key, // ignore: unused_element
  });

  @override
  Widget build(BuildContext context) => Container(
        width: double.infinity,
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
            color: AppColors.kCardBlack,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(
              color: AppColors.kLightCardBlack,
            )),
        child: Column(
          spacing: 50,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            AboutMeSection(),
            WhatAmDoingSection(),
            TestimonialsSection()
          ],
        ),
      );
}
