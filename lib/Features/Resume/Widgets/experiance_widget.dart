import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:personal_portfolio/Utils/Styles/app_colors.dart';
import 'package:personal_portfolio/Utils/Styles/app_text_styles.dart';
import 'package:timeline_tile/timeline_tile.dart';
import 'package:url_launcher/url_launcher.dart';

class ExperianceWidget extends StatelessWidget {
  /// {@macro education_widget}
  const ExperianceWidget({
    super.key, // ignore: unused_element
  });

  @override
  Widget build(BuildContext context) => SizedBox(
        width: double.infinity,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(mainAxisAlignment: MainAxisAlignment.start, children: [
              Container(
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: const Color(0xFF1A1A1A),
                  borderRadius: BorderRadius.circular(8),
                  border: BorderDirectional(
                    start: BorderSide(color: Color(0xFF3b3b3b), width: 1.5),
                    top: BorderSide(color: Color(0xFF3b3b3b), width: 1.5),
                  ),
                ),
                padding: const EdgeInsets.all(10),
                child: Icon(
                  FontAwesomeIcons.bookOpen, // Envelope icon
                  color: AppColors.kPrimaryYellow, // Yellow icon color
                  size: 20, // Adjust icon size if needed
                ),
              ),
              const SizedBox(width: 15),
              Text('Experiance',
                  style: AppTextStyles.bold18(context).copyWith(
                      fontSize: getResponsiveFontSize(context, fontSize: 20))),
            ]),
            Padding(
              padding: const EdgeInsets.only(left: 10.0),
              child: Column(
                children: [
                  _buildTimelineTile(
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        SizedBox(
                          height: 30,
                        ),
                        Text('Junior Flutter Developer',
                            style: AppTextStyles.bold18(context)),
                        SizedBox(
                          height: 5,
                        ),
                        InkWell(
                          onTap: () => launchUrl(
                            Uri.parse(
                                'https://www.linkedin.com/company/abs-ai/posts/?feedView=all'),
                          ),
                          child: Text('ABS.AI Technologies',
                              style: AppTextStyles.regular16(context,
                                  color: AppColors.kPrimaryYellow)),
                        ),
                        const SizedBox(height: 5),
                        Text(
                            'Aug 2024 - Mar 2025 • ${(DateTime(2025, 3).difference(DateTime(2024, 7)).inDays / 30).floor()} months',
                            style: AppTextStyles.regular16(context,
                                color: AppColors.kPrimaryYellow)),
                        const SizedBox(height: 5),
                        Text(
                            '• Developed multiple E-Commerce apps for multiple businesses\n'
                            '• Maintained an Existing Company Product (Mahlatko)\n'
                            '   • Shrink the App Size From 85 mb to 50 mb\n'
                            '• Developed E-commerce mobile app proposal for possible clients\n'
                            '• Developed E-commerce mobile app for a local company\n'
                            'Skills: Flutter, Firebase, CI/CD, Git, and Github\n',
                            style: AppTextStyles.regular16(context,
                                color: Colors.grey.shade400)),
                      ],
                    ),
                  ),
                  _buildTimelineTile(
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        SizedBox(
                          height: 30,
                        ),
                        Text('Flutter Developer',
                            style: AppTextStyles.bold18(context)),
                        SizedBox(
                          height: 5,
                        ),
                        InkWell(
                          onTap: () => launchUrl(Uri.parse(
                              'https://www.linkedin.com/company/shura-solutions/posts/?feedView=all')),
                          child: Text('Sheen Information Technology',
                              style: AppTextStyles.regular16(context,
                                  color: AppColors.kPrimaryYellow)),
                        ),
                        const SizedBox(height: 5),
                        Text(
                            'Mar 2025 - Present • ${(DateTime.now().difference(DateTime(2025, 2)).inDays / 30).floor()} months',
                            style: AppTextStyles.regular16(context,
                                color: AppColors.kPrimaryYellow)),
                        const SizedBox(height: 5),
                        Text(
                            '• Mobile App Development: Design, develop, and maintain high-quality mobile applications using Flutter framework for iOS, Android, and other platforms as applicable.\n'
                            '• Work with the QA team to ensure the mobile application is of high quality.\n'
                            '• Collaborate with designers to create user-friendly interfaces and improve user experience.\n'
                            'Skills: Flutter, Agile Methodology, Scrum, CI/CD, Git, and Github\n',
                            style: AppTextStyles.regular16(context,
                                color: Colors.grey.shade400)),
                      ],
                    ),
                  ),
                ],
              ),
            )
          ],
        ),
      );

  Widget _buildTimelineTile(Widget child) => TimelineTile(
      alignment: TimelineAlign.start,
      axis: TimelineAxis.vertical,
      indicatorStyle: IndicatorStyle(
        width: 20,
        height: 100,
        indicatorXY: 0,
        indicator: CircleAvatar(
            backgroundColor: Color(0xFF383838),
            radius: 10,
            child: CircleAvatar(
              backgroundColor: AppColors.kPrimaryYellow,
              radius: 5,
            )),
        color: Color(0xFF383838),
      ),
      beforeLineStyle: const LineStyle(
        color: Color(0xFF383838),
        thickness: 1,
      ),
      afterLineStyle: const LineStyle(
        color: Color(0xFF383838),
        thickness: 1,
      ),
      endChild: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 25.0, vertical: 8),
        child: child,
      ));
}
