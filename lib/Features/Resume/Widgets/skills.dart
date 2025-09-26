import 'package:flutter/material.dart';
import 'package:personal_portfolio/Features/Resume/Widgets/skills_widget.dart';
import 'package:personal_portfolio/Utils/Styles/app_colors.dart';
import 'package:personal_portfolio/Utils/Styles/app_text_styles.dart';

class Skills extends StatelessWidget {
  const Skills({super.key});

  @override
  Widget build(BuildContext context) => Center(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsetsDirectional.only(start: 8.0),
              child: Text('My Skills', style: AppTextStyles.bold30(context)),
            ),
            Card(
              margin: const EdgeInsets.all(20),
              color: AppColors.kLightCardBlack,
              elevation: 20,
              child: Padding(
                padding: const EdgeInsets.all(20.0),
                child: ListView.separated(
                  shrinkWrap: true,
                  itemCount: getSkills().length,
                  itemBuilder: (context, index) => SkillsWidget(
                    title: getSkills()[index]['title'],
                    percent: getSkills()[index]['persentage'],
                  ),
                  separatorBuilder: (context, index) => const SizedBox(
                    height: 20,
                  ),
                ),
              ),
            ),
          ],
        ),
      );

  List<Map<String, dynamic>> getSkills() => [
        {
          'title': 'Flutter & Dart',
          'persentage': 80,
        },
        {
          'title': 'Firebase',
          'persentage': 70,
        },
        {
          'title': 'Hive & SQLite',
          'persentage': 80,
        },
        {
          'title': 'Rest API',
          'persentage': 90,
        },
        {
          'title': 'Git & Github',
          'persentage': 90,
        },
        {
          'title': 'Payment Gateways',
          'persentage': 40,
        },
      ];
}
