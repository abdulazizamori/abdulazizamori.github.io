import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:personal_portfolio/Utils/Styles/app_colors.dart';
import 'package:personal_portfolio/Utils/Styles/app_text_styles.dart';
import 'package:timeline_tile/timeline_tile.dart';
import 'package:url_launcher/url_launcher.dart';

class ExperienceWidget extends StatelessWidget {
  const ExperienceWidget({super.key});

  String _calculateDuration(DateTime start, DateTime? end) {
    final endDate = end ?? DateTime.now();
    final months =
        ((endDate.year - start.year) * 12) + endDate.month - start.month;
    return '$months month${months != 1 ? 's' : ''}';
  }

  @override
  Widget build(BuildContext context) => SizedBox(
        width: double.infinity,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Container(
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: const Color(0xFF1A1A1A),
                    borderRadius: BorderRadius.circular(8),
                    border: BorderDirectional(
                      start: const BorderSide(
                          color: Color(0xFF3b3b3b), width: 1.5),
                      top: const BorderSide(
                          color: Color(0xFF3b3b3b), width: 1.5),
                    ),
                  ),
                  padding: const EdgeInsets.all(10),
                  child: const Icon(
                    FontAwesomeIcons.briefcase,
                    color: AppColors.kPrimaryYellow,
                    size: 20,
                  ),
                ),
                const SizedBox(width: 15),
                Text(
                  'Experience',
                  style: AppTextStyles.bold18(context).copyWith(
                    fontSize: getResponsiveFontSize(context, fontSize: 20),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 16),

            // Timeline Content
            Padding(
              padding: const EdgeInsets.only(left: 10.0),
              child: Column(
                children: [
                  // === ABS.AI Technologies ===
                  _buildTimelineTile(
                    isFirst: true,
                    isLast: false,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const SizedBox(height: 30),
                        Text(
                          'Flutter Developer',
                          style: AppTextStyles.bold18(context),
                        ),
                        const SizedBox(height: 5),
                        InkWell(
                          onTap: () => launchUrl(
                            Uri.parse(
                                'https://www.linkedin.com/company/abs-ai/'),
                          ),
                          child: Text(
                            'ABS.AI Technologies',
                            style: AppTextStyles.regular16(context,
                                color: AppColors.kPrimaryYellow),
                          ),
                        ),
                        const SizedBox(height: 5),
                        Text(
                          'Aug 2024 – Present • ${_calculateDuration(DateTime(2024, 8), null)} • Cairo, Egypt (On-site)',
                          style: AppTextStyles.regular16(context,
                              color: AppColors.kPrimaryYellow),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          '• Built and launched production Flutter apps integrated with Firebase, Google Maps, and PayMob.\n'
                          '• Developed responsive web dashboards with real-time data and Firebase backend.\n'
                          '• Automated deployments using GitHub Actions and improved app startup performance.',
                          style: AppTextStyles.regular16(context,
                              color: Colors.grey.shade400),
                        ),
                      ],
                    ),
                  ),

                  // === TechnoColab Inc. ===
                  _buildTimelineTile(
                    isFirst: false,
                    isLast: true,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const SizedBox(height: 30),
                        Text(
                          'Machine Learning Intern',
                          style: AppTextStyles.bold18(context),
                        ),
                        const SizedBox(height: 5),
                        InkWell(
                          onTap: () => launchUrl(
                            Uri.parse(
                                'https://www.linkedin.com/company/technocolab/'),
                          ),
                          child: Text(
                            'TechnoColab Inc.',
                            style: AppTextStyles.regular16(context,
                                color: AppColors.kPrimaryYellow),
                          ),
                        ),
                        const SizedBox(height: 5),
                        Text(
                          'Jul 2023 – Nov 2023 • 5 months • Remote, India',
                          style: AppTextStyles.regular16(context,
                              color: AppColors.kPrimaryYellow),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          '• Built predictive ML models and optimized data pipelines using TensorFlow and Scikit-learn.\n'
                          '• Applied data preprocessing, feature selection, and model evaluation for real-world datasets.',
                          style: AppTextStyles.regular16(context,
                              color: Colors.grey.shade400),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      );

  Widget _buildTimelineTile({
    required Widget child,
    required bool isFirst,
    required bool isLast,
  }) =>
      TimelineTile(
        alignment: TimelineAlign.start,
        axis: TimelineAxis.vertical,
        isFirst: isFirst,
        isLast: isLast,
        indicatorStyle: IndicatorStyle(
          width: 20,
          height: 100,
          indicatorXY: 0.3,
          indicator: const CircleAvatar(
            backgroundColor: Color(0xFF383838),
            radius: 10,
            child: CircleAvatar(
              backgroundColor: AppColors.kPrimaryYellow,
              radius: 5,
            ),
          ),
          color: const Color(0xFF383838),
        ),
        beforeLineStyle: LineStyle(
          color: isFirst ? Colors.transparent : const Color(0xFF383838),
          thickness: 1,
        ),
        afterLineStyle: LineStyle(
          color: isLast ? Colors.transparent : const Color(0xFF383838),
          thickness: 1,
        ),
        endChild: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 25.0, vertical: 8),
          child: child,
        ),
      );
}
