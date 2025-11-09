import 'package:flutter/material.dart';
import 'package:personal_portfolio/Utils/Styles/app_colors.dart';
import 'package:personal_portfolio/Utils/Styles/app_text_styles.dart';

class AboutMeSection extends StatelessWidget {
  const AboutMeSection({super.key});

  @override
  Widget build(BuildContext context) => Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'About Me',
            style: AppTextStyles.bold30(context).copyWith(
              fontSize: getResponsiveFontSize(context, fontSize: 40),
            ),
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
            'I am a passionate Flutter Developer with over 1 year of hands-on experience in building high-quality, cross-platform mobile applications for both Android and iOS. '
            'I focus on crafting scalable, responsive, and user-centric apps with clean architecture and strong attention to performance.\n\n'
            'My technical expertise includes:\n\n'
            '• Proficient in Flutter & Dart for mobile and web development.\n'
            '• Strong experience with Android Studio, RESTful APIs, and SQLite.\n'
            '• Skilled in Firebase (Authentication, Firestore, Realtime DB, Storage, FCM).\n'
            '• Experienced with Google Maps integrations (Directions, Geocoding, Places APIs).\n'
            '• Integrated payment solutions such as Paymob and Stripe.\n'
            '• Solid understanding of UI/UX principles and responsive design.\n'
            '• Proficient in Git, GitHub, and CI/CD automation (GitHub Actions).\n'
            '• Strong teamwork, problem-solving, and debugging skills.\n'
            '• Dedicated to writing clean, maintainable, and efficient code.\n'
            '• Deep understanding of the full mobile app development lifecycle.\n',
            style: AppTextStyles.regular18(context).copyWith(
              fontSize: getResponsiveFontSize(context, fontSize: 20),
            ),
            enableInteractiveSelection: true,
            cursorColor: AppColors.kPrimaryYellow,
          ),
        ],
      );
}
