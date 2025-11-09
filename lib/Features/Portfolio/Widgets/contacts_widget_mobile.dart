import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:personal_portfolio/Utils/Styles/app_colors.dart';
import 'package:personal_portfolio/Utils/Styles/app_text_styles.dart';
import 'package:url_launcher/url_launcher.dart';

class ContactsWidgetMobile extends StatelessWidget {
  ContactsWidgetMobile({super.key});

  final ValueNotifier<bool> isExpanded = ValueNotifier(false);
  final ExpansionTileController expansionTileController =
      ExpansionTileController();

  @override
  Widget build(BuildContext context) => Stack(
        children: [
          ExpansionTile(
            showTrailingIcon: false,
            dense: true,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
              side: BorderSide.none,
            ),
            collapsedShape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
              side: BorderSide.none,
            ),
            controller: expansionTileController,
            visualDensity: const VisualDensity(vertical: -4, horizontal: -4),
            childrenPadding: EdgeInsets.zero,
            backgroundColor: AppColors.kCardBlack,
            tilePadding: EdgeInsets.zero,
            maintainState: false,
            title: Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: AppColors.kCardBlack,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(
                  color: AppColors.kLightCardBlack,
                ),
              ),
              child: Column(
                children: [
                  Row(
                    children: [
                      Container(
                        height: 100,
                        width: 100,
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          color: AppColors.kLightCardBlack,
                          borderRadius: BorderRadius.circular(12),
                          border: const BorderDirectional(
                            start: BorderSide(
                                color: Color(0xFF3b3b3b), width: 1.5),
                            top: BorderSide(
                                color: Color(0xFF3b3b3b), width: 1.5),
                          ),
                          image: DecorationImage(
                            image: Image.asset('assets/images/me.jpeg').image,
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                      const SizedBox(width: 20),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Abdulaziz Amori',
                            style: AppTextStyles.bold30(context),
                          ),
                          const SizedBox(height: 10),
                          Container(
                            width: MediaQuery.sizeOf(context).width * 0.4,
                            alignment: Alignment.centerLeft,
                            decoration: BoxDecoration(
                              color: AppColors.kLightCardBlack,
                              borderRadius: BorderRadius.circular(8),
                              border: Border.all(color: Colors.black38),
                            ),
                            padding: const EdgeInsets.all(10),
                            child: FittedBox(
                              fit: BoxFit.contain,
                              child: Text(
                                'Flutter Developer',
                                style: AppTextStyles.regular18(context),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
            ),
            children: [
              _buildContactItem(Icons.email_outlined, 'Email',
                  'abdulaziz.amori10@gmail.com', context),
              _buildMultiPhoneItem(context),
              _buildContactItem(Icons.calendar_today_outlined, 'Birthday',
                  'July 15, 2000', context),
              _buildContactItem(
                  Icons.location_pin, 'Location', 'Giza, Egypt', context),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                spacing: 20,
                children: [
                  IconButton(
                    icon: const FaIcon(FontAwesomeIcons.github,
                        color: Colors.grey),
                    onPressed: () async {
                      final url =
                          Uri.parse('https://github.com/abdulazizamori');
                      if (await canLaunchUrl(url)) await launchUrl(url);
                    },
                  ),
                  IconButton(
                    icon: const FaIcon(FontAwesomeIcons.linkedin,
                        color: Colors.grey),
                    onPressed: () async {
                      final url = Uri.parse(
                          'https://www.linkedin.com/in/abdulaziz-amori-414592332/');
                      if (await canLaunchUrl(url)) await launchUrl(url);
                    },
                  ),
                  // IconButton(
                  //   icon: const FaIcon(FontAwesomeIcons.facebook,
                  //       color: Colors.grey),
                  //   onPressed: () async {
                  //     final url = Uri.parse(
                  //         'https://www.facebook.com/profile.php?id=100007026016499');
                  //     if (await canLaunchUrl(url)) await launchUrl(url);
                  //   },
                  // ),
                ],
              ),
              const SizedBox(height: 20),
            ],
          ),

          /// Floating "Show Contacts" button
          Positioned(
            top: 10,
            right: 0,
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              decoration: BoxDecoration(
                color: AppColors.kLightCardBlack,
                borderRadius: const BorderRadius.only(
                  bottomLeft: Radius.circular(15),
                  topRight: Radius.circular(15),
                ),
                border: const BorderDirectional(
                  start: BorderSide(color: Color(0xFF3b3b3b), width: 1.5),
                  bottom: BorderSide(color: Color(0xFF3b3b3b), width: 1.5),
                ),
              ),
              padding: const EdgeInsets.all(10),
              child: MediaQuery.sizeOf(context).width > 600
                  ? InkWell(
                      onTap: () => expansionTileController.isExpanded
                          ? expansionTileController.collapse()
                          : expansionTileController.expand(),
                      child: Text(
                        'Show Contacts',
                        style: AppTextStyles.regular18(context),
                      ),
                    )
                  : InkWell(
                      onTap: () => expansionTileController.isExpanded
                          ? expansionTileController.collapse()
                          : expansionTileController.expand(),
                      child: Icon(
                        Icons.keyboard_arrow_down_rounded,
                        color: AppColors.kPrimaryYellow,
                        size: 20,
                      ),
                    ),
            ),
          ),
        ],
      );

  /// Reusable single contact item
  Widget _buildContactItem(
          IconData icon, String title, String info, BuildContext context) =>
      Padding(
        padding: const EdgeInsets.all(15.0),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: const Color(0xFF1A1A1A),
                borderRadius: BorderRadius.circular(8),
                border: const BorderDirectional(
                  start: BorderSide(color: Color(0xFF3b3b3b), width: 1.5),
                  top: BorderSide(color: Color(0xFF3b3b3b), width: 1.5),
                ),
              ),
              padding: const EdgeInsets.all(10),
              child: Icon(
                icon,
                color: AppColors.kPrimaryYellow,
                size: 20,
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title.toUpperCase(),
                    style: AppTextStyles.regular18(context, color: Colors.grey),
                  ),
                  const SizedBox(height: 5),
                  SelectableText(
                    info,
                    maxLines: 2,
                    cursorColor: AppColors.kPrimaryYellow,
                    style: AppTextStyles.regular18(context),
                    onTap: () async {
                      if (title == 'Email') {
                        await launchUrl(Uri.parse('mailto:$info'));
                      } else if (title == 'Location') {
                        await launchUrl(Uri.parse(
                            'https://www.google.com/maps/search/?api=1&query=Giza,Egypt'));
                      }
                    },
                  ),
                ],
              ),
            ),
          ],
        ),
      );

  /// Custom multi-phone contact item
  Widget _buildMultiPhoneItem(BuildContext context) => Padding(
        padding: const EdgeInsets.all(15.0),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: const Color(0xFF1A1A1A),
                borderRadius: BorderRadius.circular(8),
                border: const BorderDirectional(
                  start: BorderSide(color: Color(0xFF3b3b3b), width: 1.5),
                  top: BorderSide(color: Color(0xFF3b3b3b), width: 1.5),
                ),
              ),
              padding: const EdgeInsets.all(10),
              child: Icon(
                Icons.phone,
                color: AppColors.kPrimaryYellow,
                size: 20,
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'PHONE',
                    style: AppTextStyles.regular18(context, color: Colors.grey),
                  ),
                  const SizedBox(height: 5),
                  SelectableText(
                    '+20 101 289 6867',
                    cursorColor: AppColors.kPrimaryYellow,
                    style: AppTextStyles.regular18(context),
                    onTap: () async {
                      await launchUrl(Uri.parse(
                          'https://api.whatsapp.com/send?phone=201012896867'));
                    },
                  ),
                  const SizedBox(height: 8),
                  SelectableText(
                    '+966 55 730 0044',
                    cursorColor: AppColors.kPrimaryYellow,
                    style: AppTextStyles.regular18(context),
                    onTap: () async {
                      await launchUrl(Uri.parse(
                          'https://api.whatsapp.com/send?phone=966557300044'));
                    },
                  ),
                ],
              ),
            ),
          ],
        ),
      );
}
