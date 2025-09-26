import 'package:flutter/material.dart';
import 'package:personal_portfolio/Utils/Styles/app_colors.dart';
import 'package:personal_portfolio/Utils/Styles/app_text_styles.dart';

class SkillsWidget extends StatelessWidget {
  const SkillsWidget({
    super.key,
    required this.title,
    required this.percent,
  });

  final String title;
  final double percent;

  @override
  Widget build(BuildContext context) => Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                title,
                style: AppTextStyles.bold16(context, color: Colors.grey[500])
                    .copyWith(
                  fontSize: getResponsiveFontSize(context, fontSize: 15),
                ),
              ),
              SizedBox(
                width: 10,
              ),
              Text(
                ' $percent%',
                style: AppTextStyles.regular16(context, color: Colors.grey)
                    .copyWith(
                  fontSize: getResponsiveFontSize(context, fontSize: 13),
                ),
              ),
            ],
          ),
          const SizedBox(
            height: 10,
          ),
          LinearProgressIndicator(
            value: percent / 100,
            minHeight: 10,
            borderRadius: BorderRadius.circular(15),
            color: AppColors.kPrimaryYellow,
            backgroundColor: Colors.grey.withOpacity(0.2),
          )
        ],
      );
}
