import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:personal_portfolio/Utils/Styles/app_colors.dart';
import 'package:personal_portfolio/Utils/Styles/app_text_styles.dart';
import 'package:url_launcher/url_launcher.dart';

class ContactsWidgetMobile extends StatelessWidget {
  /// {@macro contacts_widget_mobile}
  ContactsWidgetMobile({
    super.key, // ignore: unused_element
  });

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
                borderRadius: BorderRadius.circular(20), side: BorderSide.none),
            collapsedShape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20), side: BorderSide.none),
            controller: expansionTileController,
            visualDensity: VisualDensity(vertical: -4, horizontal: -4),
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
                    )),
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
                            border: BorderDirectional(
                              start: BorderSide(
                                  color: Color(0xFF3b3b3b), width: 1.5),
                              top: BorderSide(
                                  color: Color(0xFF3b3b3b), width: 1.5),
                            ),
                            image: DecorationImage(
                                image:
                                    Image.asset('assets/images/me.png').image),
                          ),
                        ),
                        const SizedBox(width: 20),
                        Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Omar Sherif',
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
                                    'Mobile Application Developer',
                                    style: AppTextStyles.regular18(context),
                                  ),
                                ),
                              ),
                            ])
                      ],
                    ),
                  ],
                )),
            children: [
              _buildContactItem(Icons.email_outlined, 'Email',
                  'Omarsherifmetwaly@gmail.com', context),
              _buildContactItem(Icons.phone, 'Phone', '+201010387741', context),
              _buildContactItem(Icons.calendar_view_day_outlined, 'Birthday',
                  'July 15, 2000', context),
              _buildContactItem(Icons.location_pin, 'Location',
                  'El Nozha elGdeda, Cairo, Egypt', context),
              Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  spacing: 20,
                  children: [
                    IconButton(
                      icon: FaIcon(
                        FontAwesomeIcons.github,
                        color: Colors.grey,
                      ),
                      onPressed: () async {
                        if (await canLaunchUrl(
                            Uri.parse('https://github.com/omarsherif15'))) {
                          await launchUrl(
                              Uri.parse('https://github.com/omarsherif15'));
                        }
                      },
                    ),
                    IconButton(
                      icon: FaIcon(
                        FontAwesomeIcons.linkedin,
                        color: Colors.grey,
                      ),
                      onPressed: () async {
                        if (await canLaunchUrl(Uri.parse(
                            'https://www.linkedin.com/in/omarshekoo/'))) {
                          await launchUrl(Uri.parse(
                              'https://www.linkedin.com/in/omarshekoo/'));
                        }
                      },
                    ),
                    IconButton(
                      icon: FaIcon(
                        FontAwesomeIcons.facebook,
                        color: Colors.grey,
                      ),
                      onPressed: () async {
                        if (await canLaunchUrl(Uri.parse(
                            'https://www.facebook.com/profile.php?id=100007026016499'))) {
                          await launchUrl(Uri.parse(
                              'https://www.facebook.com/profile.php?id=100007026016499'));
                        }
                      },
                    ),
                  ]),
              const SizedBox(height: 20),
            ],
          ),
          Positioned(
            top: 10,
            right: 0,
            child: AnimatedContainer(
              duration: Duration(milliseconds: 300),
              decoration: BoxDecoration(
                color: AppColors.kLightCardBlack,
                borderRadius: BorderRadius.only(
                    bottomLeft: Radius.circular(15),
                    topRight: Radius.circular(15)),
                border: BorderDirectional(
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
                border: BorderDirectional(
                  start: BorderSide(color: Color(0xFF3b3b3b), width: 1.5),
                  top: BorderSide(color: Color(0xFF3b3b3b), width: 1.5),
                ),
              ),
              padding: const EdgeInsets.all(10),
              child: Icon(
                icon, // Envelope icon
                color: AppColors.kPrimaryYellow, // Yellow icon color
                size: 20, // Adjust icon size if needed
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
                    onTap: () {
                      if (title == 'Email') {
                        launchUrl(Uri.parse('mailto:$info'));
                      } else if (title == 'Phone') {
                        launchUrl(Uri.parse(
                            'https://api.whatsapp.com/send?phone=201010387741'));
                      } else if (title == 'Location') {
                        launchUrl(Uri.parse(
                            'https://www.google.com/maps/search/?api=1&query=قسم النزهه الجديده'));
                      } else {
                        null;
                      }
                    },
                  ),
                ],
              ),
            ),
          ],
        ),
      );
}
