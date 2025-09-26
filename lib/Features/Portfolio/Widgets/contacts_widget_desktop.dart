import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:personal_portfolio/Utils/Styles/app_colors.dart';
import 'package:personal_portfolio/Utils/Styles/app_text_styles.dart';
import 'package:url_launcher/url_launcher.dart';

class ContactsDesktopWidget extends StatelessWidget {
  /// {@macro contacts_widget}
  const ContactsDesktopWidget({
    super.key, // ignore: unused_element
  });

  @override
  Widget build(BuildContext context) => Container(
        width: 270,
        padding: EdgeInsets.symmetric(horizontal: 10, vertical: 50),
        decoration: BoxDecoration(
            color: AppColors.kCardBlack,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(
              color: AppColors.kLightCardBlack,
            )),
        child: Column(
          children: [
            Container(
              decoration: BoxDecoration(
                color: AppColors.kLightCardBlack,
                borderRadius: BorderRadius.circular(20),
                border: BorderDirectional(
                  start: BorderSide(color: Color(0xFF3b3b3b), width: 1.5),
                  top: BorderSide(color: Color(0xFF3b3b3b), width: 1.5),
                ),
              ),
              child: Image(
                  image: AssetImage('assets/images/me.png'),
                  width: 150,
                  height: 150),
            ),
            const SizedBox(height: 20),
            Center(
                child: Text(
              'Omar Sherif',
              style: AppTextStyles.bold30(context),
            )),
            const SizedBox(height: 10),
            Container(
              width: double.infinity,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: AppColors.kLightCardBlack,
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: Colors.black38),
              ),
              padding: const EdgeInsets.all(10),
              child: FittedBox(
                child: Text(
                  'Mobile Application Developer',
                  style: AppTextStyles.regular16(context),
                ),
              ),
            ),
            const SizedBox(height: 20),
            Divider(
              color: AppColors.kLightCardBlack,
              thickness: 2,
              indent: 15,
              endIndent: 15,
            ),
            const SizedBox(height: 20),
            _buildContactItem(Icons.email_outlined, 'Email',
                'Omarsherifmetwaly@gmail.com', context),
            _buildContactItem(Icons.phone, 'Phone', '+201010387741', context),
            _buildContactItem(Icons.calendar_view_day_outlined, 'Birthday',
                'July 15, 2000', context),
            _buildContactItem(Icons.location_pin, 'Location',
                'El Nozha elGdeda, Cairo, Egypt', context),

            const SizedBox(height: 20),

            /// Social Media Icons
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
          ],
        ),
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
                    style: AppTextStyles.regular16(context, color: Colors.grey),
                  ),
                  const SizedBox(height: 5),
                  SelectableText(
                    info,
                    maxLines: 2,
                    cursorColor: AppColors.kPrimaryYellow,
                    style: AppTextStyles.regular16(context),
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
