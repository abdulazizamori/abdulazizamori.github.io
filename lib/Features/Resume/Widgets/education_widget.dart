import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:personal_portfolio/Utils/Styles/app_colors.dart';
import 'package:personal_portfolio/Utils/Styles/app_text_styles.dart';
import 'package:timeline_tile/timeline_tile.dart';

class EducationWidget extends StatelessWidget {
  const EducationWidget({super.key});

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
                  FontAwesomeIcons.bookOpen,
                  color: AppColors.kPrimaryYellow,
                  size: 20,
                ),
              ),
              const SizedBox(width: 15),
              Text(
                'Education',
                style: AppTextStyles.bold18(context).copyWith(
                  fontSize: getResponsiveFontSize(context, fontSize: 20),
                ),
              ),
            ]),
            Padding(
              padding: const EdgeInsets.only(left: 10.0),
              child: Column(
                children: [
                  _buildTimelineTile(
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const SizedBox(height: 30),
                        Text(
                          'Nile University',
                          style: AppTextStyles.bold18(context),
                        ),
                        const SizedBox(height: 5),
                        Text(
                          'Giza, Egypt',
                          style: AppTextStyles.regular16(context,
                              color: AppColors.kPrimaryYellow),
                        ),
                        const SizedBox(height: 5),
                        Text(
                          'B.Sc. in Artificial Intelligence\nGraduated 2024',
                          style: AppTextStyles.regular16(context,
                              color: Colors.grey.shade400),
                        ),
                        const SizedBox(height: 5),
                      ],
                    ),
                  ),
                  // يمكنك إضافة تعليم سابق إذا كان موجودًا في الـ CV (مثل الثانوية)
                  // حاليًا لا يوجد في الـ CV سوى جامعة النيل
                ],
              ),
            ),
          ],
        ),
      );

  Widget _buildTimelineTile(Widget child) => TimelineTile(
        alignment: TimelineAlign.start,
        axis: TimelineAxis.vertical,
        indicatorStyle: IndicatorStyle(
          width: 20,
          height: 100,
          indicatorXY: 0.3,
          indicator: CircleAvatar(
            backgroundColor: const Color(0xFF383838),
            radius: 10,
            child: CircleAvatar(
              backgroundColor: AppColors.kPrimaryYellow,
              radius: 5,
            ),
          ),
          color: const Color(0xFF383838),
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
        ),
      );
}
