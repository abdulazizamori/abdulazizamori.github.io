import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:personal_portfolio/Utils/Styles/app_colors.dart';
import 'package:personal_portfolio/Utils/Styles/app_text_styles.dart';

/// {@template what_am_doing_section}
/// WhatAmDoingSection widget.
/// {@endtemplate}
class WhatAmDoingSection extends StatelessWidget {
  /// {@macro what_am_doing_section}
  const WhatAmDoingSection({
    super.key, // ignore: unused_element
  });

  @override
  Widget build(BuildContext context) =>
      Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text('What I\'m Doing', style: AppTextStyles.bold30(context)),
        const SizedBox(height: 30),
        Wrap(spacing: 20, runSpacing: 20, children: [
          Container(
            width: 400,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: const Color(0xFF1A1A1A),
              borderRadius: BorderRadius.circular(8),
              border: BorderDirectional(
                start: BorderSide(color: Color(0xFF3b3b3b), width: 1.5),
                top: BorderSide(color: Color(0xFF3b3b3b), width: 1.5),
              ),
            ),
            padding: const EdgeInsets.all(20),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(
                  FontAwesomeIcons.mobileScreen, // Envelope icon
                  color: AppColors.kPrimaryYellow, // Yellow icon color
                  size: 50, // Adjust icon size if needed
                ),
                const SizedBox(width: 20),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Mobile Applications', // Replace with your name
                        style: AppTextStyles.bold18(context),
                      ),
                      const SizedBox(height: 5),
                      Text(
                        'Professional development of applications for iOS and Android.',
                        style: AppTextStyles.regular18(context),
                      ),
                    ],
                  ),
                )
              ],
            ),
          ),
          Container(
            width: 400,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: const Color(0xFF1A1A1A),
              borderRadius: BorderRadius.circular(8),
              border: BorderDirectional(
                start: BorderSide(color: Color(0xFF3b3b3b), width: 1.5),
                top: BorderSide(color: Color(0xFF3b3b3b), width: 1.5),
              ),
            ),
            padding: const EdgeInsets.all(20),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(
                  FontAwesomeIcons.laptop, // Envelope icon
                  color: AppColors.kPrimaryYellow, // Yellow icon color
                  size: 50, // Adjust icon size if needed
                ),
                const SizedBox(width: 20),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Web Applications', // Replace with your name
                        style: AppTextStyles.bold18(context),
                      ),
                      const SizedBox(height: 5),
                      Text(
                        'Professional development of Responsive applications for web.',
                        style: AppTextStyles.regular18(context),
                      ),
                    ],
                  ),
                )
              ],
            ),
          ),
        ])
      ]);
}
