import 'package:flutter/widgets.dart';
import 'package:personal_portfolio/Features/Resume/Widgets/education_widget.dart';
import 'package:personal_portfolio/Features/Resume/Widgets/experiance_widget.dart';
import 'package:personal_portfolio/Features/Resume/Widgets/skills.dart';
import 'package:personal_portfolio/Utils/Styles/app_colors.dart';
import 'package:personal_portfolio/Utils/Styles/app_text_styles.dart';

/// {@template resume_screen}
/// ResumeScreen widget.
/// {@endtemplate}
class ResumeScreen extends StatelessWidget {
  /// {@macro resume_screen}
  const ResumeScreen({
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
        spacing: 0,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Resume',
            style: AppTextStyles.bold30(context).copyWith(
                fontSize: getResponsiveFontSize(context, fontSize: 35)),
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
          EducationWidget(),
          const SizedBox(height: 20),
          ExperienceWidget(),
          const SizedBox(height: 20),
          Skills(),
        ],
      ));
}
