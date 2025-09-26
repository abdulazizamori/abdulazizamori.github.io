import 'package:flutter/material.dart';
import 'package:media_kit/media_kit.dart';
import 'package:media_kit_video/media_kit_video.dart';
import 'package:personal_portfolio/Utils/Styles/app_colors.dart';
import 'package:personal_portfolio/Utils/Styles/app_text_styles.dart';

class MediaWidget extends StatefulWidget {
  const MediaWidget({
    super.key, // ignore: unused_element
    required this.media,
    required this.index,
    required this.video,
  });

  final List<String> media;
  final String video;
  final int index;

  @override
  State<MediaWidget> createState() => _MediaWidgetState();
}

class _MediaWidgetState extends State<MediaWidget> {
  PageController pageController = PageController();
  late final player = Player();
  // Create a [VideoController] to handle video output from [Player].
  late final VideoController _controller;

  Playable media = Media('');

  @override
  initState() {
    pageController = PageController(initialPage: widget.index);
    media = (Media(widget.video));

    // https://drive.google.com/file/d/1ojoRvrJj_34DD_tIHWLXLGFw-PK5aeBV/view?usp=drive_link

    _controller = VideoController(
      player,
    );

    super.initState();
  }

  @override
  void dispose() {
    pageController.dispose();

    player.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => InkWell(
        onTap: () {
          try {
            player.open(media, play: true);
          } catch (e) {
            debugPrint(e.toString());
          }
          showAdaptiveDialog(
              context: context,
              builder: (context) => Center(
                    child: Container(
                      decoration: BoxDecoration(
                          color: AppColors.kCardBlack,
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(color: AppColors.kLightCardBlack)),
                      width: 600,
                      height:
                          MediaQuery.sizeOf(context).width > 600 ? 700 : 400,
                      padding: EdgeInsets.all(20),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Media',
                            style: AppTextStyles.bold30(context),
                          ),
                          const SizedBox(height: 20),
                          Expanded(
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Container(
                                  width: 40,
                                  height: 40,
                                  decoration: BoxDecoration(
                                    color: AppColors.kPrimaryYellow,
                                    shape: BoxShape.circle,
                                  ),
                                  alignment: Alignment.center,
                                  child: IconButton(
                                    onPressed: () => {
                                      pageController.previousPage(
                                          duration:
                                              const Duration(milliseconds: 500),
                                          curve: Curves.easeInOut)
                                    },
                                    icon: Icon(Icons.arrow_back_ios,
                                        color: AppColors.kCardBlack),
                                  ),
                                ),
                                SizedBox(width: 15),
                                Expanded(
                                  child: PageView(
                                    controller: pageController,
                                    children: List.generate(widget.media.length,
                                        (index) {
                                      if (index == 0 && widget.video != '') {
                                        return Video(controller: _controller);
                                      }
                                      return ClipRRect(
                                        borderRadius: BorderRadius.circular(8),
                                        child: Image.asset(widget.media[index],
                                            fit: BoxFit.contain),
                                      );
                                    }),
                                  ),
                                ),
                                SizedBox(width: 15),
                                Container(
                                  width: 40,
                                  height: 40,
                                  decoration: BoxDecoration(
                                    color: AppColors.kPrimaryYellow,
                                    shape: BoxShape.circle,
                                  ),
                                  alignment: Alignment.center,
                                  child: IconButton(
                                    onPressed: () => {
                                      pageController.nextPage(
                                          duration:
                                              const Duration(milliseconds: 500),
                                          curve: Curves.easeInOut)
                                    },
                                    icon: Icon(Icons.arrow_forward_ios,
                                        color: AppColors.kCardBlack),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ));
        },
        child: Stack(
          alignment: Alignment.center,
          children: [
            Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(8),
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: Image(
                    fit: BoxFit.fill,
                    image: AssetImage(widget.media[widget.index])),
              ),
            ),
            if (widget.index == 0 && widget.video != '')
              Center(
                child: Container(
                  height: 40,
                  width: 40,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: AppColors.kPrimaryYellow,
                  ),
                  child: Icon(
                    Icons.play_arrow,
                    color: AppColors.kBackgroundBlack,
                    size: 30,
                  ),
                ),
              ),
          ],
        ),
      );
}
