import 'package:flutter/material.dart';
import 'package:personal_portfolio/Utils/Styles/app_colors.dart';
import 'package:personal_portfolio/Utils/Styles/app_text_styles.dart';

class AboutMeSection extends StatelessWidget {
  /// {@macro about_me_section}
  const AboutMeSection({
    super.key, // ignore: unused_element
  });

  @override
  Widget build(BuildContext context) => Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'About Me',
            style: AppTextStyles.bold30(context).copyWith(
                fontSize: getResponsiveFontSize(context, fontSize: 40)),
          ),
          const SizedBox(height: 10),
          Container(
            width: 85,
            height: 8,
            decoration: BoxDecoration(
              color: AppColors.kPrimaryYellow,
              borderRadius: BorderRadius.circular(20),
            ),
          ),
          const SizedBox(height: 20),
          SelectableText(
            'I have 1+ years of professional experience in mobile application development With Flutter Cross- platform'
            'building applications for both Android and iOS platforms. My skills includes:\n\n\n'
            '• Professional Experience in Dart & Flutter Framework.\n'
            '• Working knowledge with Android Studio, Java, SQLite, RESTful APIs,\n'
            '• Firebase (Authentication, Database, Storage, FCM),\n'
            '• Google Maps(Routes and directions, Geocoding, Places).\n'
            '• Experience with third-party libraries, Payment Gateway like Stipe, and APIs.\n'
            '• Experience in UI/UX design.\n'
            '• Collaborating with UI and UX Designers, as well as Software Testers,\n '
            '  to ensure that each app is presentable and in perfect working order.\n'
            '• Experience in Git Version Control , GitHub, and (CI/CD Pipeline).\n'
            '• Solid understanding of the full mobile app development life cycle.\n'
            '• Ability to write clean, efficient, and maintainable code.\n'
            '• Ability to work in a team environment.\n'
            '• Maintain quality and ensure responsiveness of applications.',
            style: AppTextStyles.regular18(context).copyWith(
                fontSize: getResponsiveFontSize(context, fontSize: 20)),
            enableInteractiveSelection: true,
            cursorColor: AppColors.kPrimaryYellow,
          ),
        ],
      );
}
