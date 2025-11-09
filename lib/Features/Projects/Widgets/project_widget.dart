import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:personal_portfolio/Utils/Routes/routes.dart';
import 'package:personal_portfolio/Utils/Styles/app_colors.dart';
import 'package:personal_portfolio/Utils/Styles/app_text_styles.dart';

// ignore: must_be_immutable
class NewProjectWidget extends StatefulWidget {
  NewProjectWidget({
    super.key,
    required this.project,
  });
  final Map<String, dynamic> project;

  bool isHovering = false;

  @override
  State<NewProjectWidget> createState() => _NewProjectWidgetState();
}

class _NewProjectWidgetState extends State<NewProjectWidget> {
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        MouseRegion(
          onEnter: (_) => setState(() => widget.isHovering = true),
          onExit: (_) => setState(() => widget.isHovering = false),
          child: Stack(
            alignment: Alignment.center,
            children: [
              AnimatedOpacity(
                duration: const Duration(milliseconds: 300),
                opacity:
                    widget.isHovering ? 0.7 : 1.0, // Reduce opacity on hover
                child: InkWell(
                  onTap: () {
                    context.go(
                        '${Routes.projectsDetails}/${widget.project['id']}');
                  },
                  child: Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: AnimatedScale(
                        duration: Duration(milliseconds: 300),
                        scale: widget.isHovering ? 1.2 : 1.0,
                        child: Image.network(
                          widget.project['image'],
                          fit: BoxFit.fill,
                          width: 200, // Adjust width as needed
                          height: 200, // Adjust height as needed
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              if (widget.isHovering) // Show eye icon only when hovered
                AnimatedOpacity(
                  duration: const Duration(milliseconds: 300),
                  opacity: widget.isHovering ? 1.0 : 0.0,
                  child: Container(
                    decoration: BoxDecoration(
                      color: AppColors.kCardBlack,
                      borderRadius: BorderRadius.circular(15),
                    ),
                    padding: const EdgeInsets.all(5),
                    child: IconButton(
                      onPressed: () {
                        context.go(
                            '${Routes.projectsDetails}/${widget.project['id']}');
                      },
                      icon: Icon(
                        Icons.remove_red_eye,
                        size: 20,
                        color: AppColors.kPrimaryYellow,
                      ),
                    ),
                  ),
                ),
            ],
          ),
        ),
        const SizedBox(height: 10),
        Text(
          maxLines: 1,
          widget.project['title'],
          style: AppTextStyles.bold18(context, color: AppColors.kPrimaryYellow),
        ),
        const SizedBox(height: 5),
        Text(
          maxLines: 1,
          widget.project['subtitle'],
          style: AppTextStyles.regular16(context, color: Colors.white),
        ),
      ],
    );
    // : Column(
    //     crossAxisAlignment: CrossAxisAlignment.start,
    //     children: [
    //       SlideTransition(
    //         position: Tween<Offset>(
    //           begin:
    //               widget.rtl ? const Offset(2, 0) : const Offset(-2, 0),
    //           end: Offset.zero,
    //         ).animate(widget.animation),
    //         child: SizedBox(
    //           width: MediaQuery.sizeOf(context).width,
    //           height: 300,
    //           child: ClipRRect(
    //             borderRadius: BorderRadius.circular(15),
    //             child: Image(
    //               image: AssetImage(widget.project['image']),
    //               height: 300,
    //               width: 500,
    //               fit: BoxFit.cover,
    //             ),
    //           ),
    //         ),
    //       ),
    //       CustomizedNormalText(
    //         text: widget.project['title'],
    //         color: primaryColor,
    //         fontSize: 20,
    //         fontWeight: FontWeight.bold,
    //       ),
    //       CustomizedNormalText(
    //         text: widget.project['subtitle'],
    //         color: white,
    //         fontSize: 16,
    //       ),
    //       Card(
    //         color: HexColor('#112240'),
    //         child: Container(
    //           padding: const EdgeInsets.all(15),
    //           width: 600,
    //           child: CustomizedNormalText(
    //             text: widget.project['description'],
    //           ),
    //         ),
    //       ),
    //       IconButton(
    //           onPressed: () async =>
    //               launchUrl(Uri.parse(widget.project['github'])),
    //           icon: Icon(
    //             Icons.link,
    //             size: 20.sp,
    //             color: primaryColor,
    //           )),
    //     ],
    //   ));
  }
}
