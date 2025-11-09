import 'package:flutter/material.dart';
import 'package:media_kit/media_kit.dart';
import 'package:media_kit_video/media_kit_video.dart';
import 'package:personal_portfolio/Utils/Styles/app_colors.dart';
import 'package:personal_portfolio/Utils/Styles/app_text_styles.dart';

class MediaWidget extends StatefulWidget {
  const MediaWidget({
    super.key,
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
  late final PageController pageController;
  late final Player player;
  late final VideoController _controller;
  late Playable media;

  @override
  void initState() {
    super.initState();
    pageController = PageController(initialPage: widget.index);
    player = Player();

    // Only create media if video path is not empty
    media = widget.video.isNotEmpty ? Media(widget.video) : Media('');

    _controller = VideoController(player);
  }

  @override
  void dispose() {
    pageController.dispose();
    player.dispose();
    super.dispose();
  }

  void _openMedia() {
    try {
      if (widget.video.isNotEmpty) {
        final videoMedia = Media(widget.video);
        player.open(videoMedia, play: true);
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('No video available to play')),
        );
      }
    } catch (e, st) {
      debugPrint('Error opening media: $e\n$st');
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Failed to play video')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        _openMedia();
        showDialog(
          context: context,
          builder: (context) => Center(
            child: Container(
              decoration: BoxDecoration(
                color: AppColors.kCardBlack,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: AppColors.kLightCardBlack),
              ),
              width: 600,
              height: MediaQuery.sizeOf(context).width > 600 ? 700 : 400,
              padding: const EdgeInsets.all(20),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Media', style: AppTextStyles.bold30(context)),
                  const SizedBox(height: 20),
                  Expanded(
                    child: Row(
                      children: [
                        _buildArrowButton(
                          icon: Icons.arrow_back_ios,
                          onPressed: () => pageController.previousPage(
                              duration: const Duration(milliseconds: 500),
                              curve: Curves.easeInOut),
                        ),
                        const SizedBox(width: 15),
                        Expanded(
                          child: PageView.builder(
                            controller: pageController,
                            itemCount: widget.media.length,
                            itemBuilder: (context, index) {
                              if (index == 0 && widget.video.isNotEmpty) {
                                return Video(controller: _controller);
                              }
                              // Safety check for index bounds
                              if (index < widget.media.length) {
                                return ClipRRect(
                                  borderRadius: BorderRadius.circular(8),
                                  child: Image.asset(
                                    widget.media[index],
                                    fit: BoxFit.contain,
                                  ),
                                );
                              }
                              return const SizedBox.shrink();
                            },
                          ),
                        ),
                        const SizedBox(width: 15),
                        _buildArrowButton(
                          icon: Icons.arrow_forward_ios,
                          onPressed: () => pageController.nextPage(
                              duration: const Duration(milliseconds: 500),
                              curve: Curves.easeInOut),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
      child: Stack(
        alignment: Alignment.center,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: Image.asset(
              widget.media[widget.index],
              fit: BoxFit.fill,
              errorBuilder: (context, error, stackTrace) {
                return Container(
                  color: Colors.grey,
                  child: const Center(child: Icon(Icons.error)),
                );
              },
            ),
          ),
          if (widget.index == 0 && widget.video.isNotEmpty)
            Container(
              height: 40,
              width: 40,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: AppColors.kPrimaryYellow,
              ),
              child:
                  const Icon(Icons.play_arrow, color: Colors.black, size: 30),
            ),
        ],
      ),
    );
  }

  Widget _buildArrowButton(
      {required IconData icon, required VoidCallback onPressed}) {
    return Container(
      width: 40,
      height: 40,
      decoration: BoxDecoration(
        color: AppColors.kPrimaryYellow,
        shape: BoxShape.circle,
      ),
      child: IconButton(
        onPressed: onPressed,
        icon: Icon(icon, color: AppColors.kCardBlack),
      ),
    );
  }
}
