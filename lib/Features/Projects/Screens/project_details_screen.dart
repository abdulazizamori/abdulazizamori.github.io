import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:personal_portfolio/Features/Projects/Widgets/media_widget.dart';
import 'package:personal_portfolio/Utils/Data/projects_data.dart';
import 'package:personal_portfolio/Utils/Styles/app_colors.dart';
import 'package:personal_portfolio/Utils/Styles/app_text_styles.dart';
import 'package:url_launcher/url_launcher.dart';

/// {@template project_details_screen}
/// ProjectDetailsScreen widget.
/// {@endtemplate}
class ProjectDetailsScreen extends StatelessWidget {
  /// {@macro project_details_screen}
  const ProjectDetailsScreen(
      {super.key, // ignore: unused_element
      required this.projectId});

  final String projectId;

  @override
  Widget build(BuildContext context) {
    Map<String, dynamic> project =
        projectsList.firstWhere((p) => p['id'] == projectId);
    return Container(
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
                project['title'],
                style: AppTextStyles.bold30(context),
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
              Text(
                'Summary',
                style: AppTextStyles.bold24(context),
              ),
              SelectableText('${project['summary']}',
                  style: AppTextStyles.regular18(context, color: Colors.grey),
                  enableInteractiveSelection: true,
                  textAlign: TextAlign.justify),
              const SizedBox(height: 20),
              Text(
                'Description',
                style: AppTextStyles.bold24(context),
              ),
              SelectableText('${project['description']}',
                  style: AppTextStyles.regular18(context, color: Colors.grey),
                  enableInteractiveSelection: true,
                  textAlign: TextAlign.justify),
              const SizedBox(height: 15),
              Text(
                'Technologies',
                style: AppTextStyles.bold24(context),
              ),
              SelectableText('${project['technologies']}',
                  style: AppTextStyles.regular18(context, color: Colors.grey),
                  enableInteractiveSelection: true,
                  textAlign: TextAlign.justify),
              const SizedBox(height: 20),

              /// Media
              Text(
                'Media',
                style: AppTextStyles.bold24(context),
              ),
              SizedBox(height: 10),

              SizedBox(
                height: 200,
                child: ListView.separated(
                    shrinkWrap: true,
                    scrollDirection: Axis.horizontal,
                    itemCount: (project['featureGraphics'] as List).length,
                    separatorBuilder: (context, index) => const SizedBox(
                          width: 20,
                        ),
                    itemBuilder: (context, index) {
                      return MediaWidget(
                          video: project['video'],
                          media: project['featureGraphics'],
                          index: index);
                    }),
              ),
              const SizedBox(height: 20),
              Text(
                'Links',
                style: AppTextStyles.bold24(context),
              ),
              SizedBox(height: 10),
              Wrap(
                  //runAlignment: WrapAlignment.spaceEvenly,
                  spacing: 50,
                  runSpacing: 20,
                  alignment: WrapAlignment.spaceEvenly,
                  children: [
                    if (project['github'] != null)
                      _buildLinkButton(
                        context,
                        'Github',
                        project['github'],
                        FontAwesomeIcons.github,
                      ),
                    if (project['appstore'] != null)
                      _buildLinkButton(
                        context,
                        'App Store',
                        project['appstore'],
                        FontAwesomeIcons.appStoreIos,
                      ),
                    if (project['playstore'] != null)
                      _buildLinkButton(
                        context,
                        'Google Play',
                        project['playstore'],
                        FontAwesomeIcons.googlePlay,
                      ),
                  ])
            ]));
  }

  Widget _buildLinkButton(
    BuildContext context,
    String label,
    String link,
    IconData icon,
  ) {
    return MouseRegion(
        cursor: SystemMouseCursors.click,
        child: InkWell(
            onTap: () {
              if (link == '') {
                showDialog(
                    context: context,
                    builder: (context) => AlertDialog(
                          title: Row(
                            children: [
                              Icon(
                                icon,
                                color: AppColors.kPrimaryYellow,
                              ),
                              const SizedBox(width: 10),
                              Text(label, style: AppTextStyles.bold24(context)),
                            ],
                          ),
                          backgroundColor: AppColors.kCardBlack,
                          content: Text('$label link is not available',
                              style: AppTextStyles.regular18(context)),
                        ));
              } else {
                Uri url = Uri.parse(link);
                launchUrl(url);
              }
            },
            child: Row(mainAxisSize: MainAxisSize.min, children: [
              Icon(
                icon,
                color: AppColors.kPrimaryYellow,
                size: 25,
              ),
              const SizedBox(width: 10),
              Text(label,
                  style: AppTextStyles.bold24(context,
                      color: AppColors.kPrimaryYellow),
                  textAlign: TextAlign.justify),
            ])));
  }
}
