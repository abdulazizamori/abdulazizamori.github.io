import 'package:flutter/material.dart';
import 'package:personal_portfolio/Features/Projects/Widgets/project_widget.dart';
import 'package:personal_portfolio/Utils/Data/projects_data.dart';
import 'package:personal_portfolio/Utils/Styles/app_colors.dart';
import 'package:personal_portfolio/Utils/Styles/app_text_styles.dart';
import 'package:responsive_grid_list/responsive_grid_list.dart';

class ProjectsScreen extends StatelessWidget {
  /// {@macro resume_screen}
  const ProjectsScreen({
    super.key, // ignore: unused_element
  });

  @override
  Widget build(BuildContext context) => DefaultTabController(
        length: 3,
        child: Container(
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
                'Projects',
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
              TabBar(
                  unselectedLabelColor: Colors.grey,
                  unselectedLabelStyle: AppTextStyles.bold16(context),
                  indicatorColor: AppColors.kPrimaryYellow,
                  dividerHeight: 0,
                  labelColor: AppColors.kPrimaryYellow,
                  labelStyle: AppTextStyles.bold16(context),
                  tabs: const [
                    Tab(
                      text: 'All',
                    ),
                    Tab(
                      text: 'Mobile',
                    ),
                    Tab(
                      text: 'Web',
                    )
                  ]),
              SizedBox(
                height: context.height,
                child: TabBarView(
                    key: ValueKey(
                        'Tab-${DateTime.now().millisecondsSinceEpoch}'),
                    children: List.generate(
                      3,
                      (index) => LayoutBuilder(
                        builder: (context, constraints) {
                          if (constraints.maxWidth <= 0 ||
                              constraints.maxHeight <= 0) {
                            return Center(child: CircularProgressIndicator());
                          }
                          return ResponsiveGridList(
                              horizontalGridSpacing:
                                  25, // Horizontal space between grid items
                              verticalGridSpacing:
                                  16, // Vertical space between grid items
                              horizontalGridMargin:
                                  20, // Horizontal space around the grid
                              verticalGridMargin:
                                  50, // Vertical space around the grid
                              minItemWidth:
                                  200, // The minimum item width (can be smaller, if the layout constraints are smaller)
                              minItemsPerRow:
                                  1, // The minimum items to show in a single row. Takes precedence over minItemWidth
                              maxItemsPerRow:
                                  3, // The maximum items to show in a single row. Can be useful on large screens
                              listViewBuilderOptions: ListViewBuilderOptions(
                                  // Options that are getting passed to the ListView.builder() function
                                  ),
                              children: filterProject(index)
                                  .map((project) =>
                                      NewProjectWidget(project: project))
                                  .toList()
                                  .reversed
                                  .toList());
                        },
                      ),
                    )),
              ),
            ],
          ),
        ),
      );

  List<Map<String, dynamic>> filterProject(int index) {
    if (index == 0) {
      return projectsList;
    } else if (index == 1) {
      return projectsList
          .where((element) => element['platform'].contains('Android'))
          .toList();
    } else if (index == 2) {
      return projectsList
          .where((element) => element['platform'].contains('Web'))
          .toList();
    } else {
      return projectsList;
    }
  }
}

extension on BuildContext {
  get height => MediaQuery.sizeOf(this).height;
}
