import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:personal_portfolio/Utils/Styles/app_colors.dart';
import 'package:personal_portfolio/Utils/Styles/app_text_styles.dart';
import 'package:url_launcher/url_launcher.dart';

class ContactsDesktopWidget extends StatelessWidget {
  const ContactsDesktopWidget({super.key});

  @override
  Widget build(BuildContext context) => Container(
        width: 270,
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 50),
        decoration: BoxDecoration(
          color: AppColors.kCardBlack,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: AppColors.kLightCardBlack),
        ),
        child: Column(
          children: [
            Container(
              decoration: BoxDecoration(
                color: AppColors.kLightCardBlack,
                borderRadius: BorderRadius.circular(20),
                border: const BorderDirectional(
                  start: BorderSide(color: Color(0xFF3b3b3b), width: 1.5),
                  top: BorderSide(color: Color(0xFF3b3b3b), width: 1.5),
                ),
              ),
              child: const Image(
                image: AssetImage('assets/images/me.jpeg'),
                fit: BoxFit.cover,
                width: 150,
                height: 150,
              ),
            ),
            const SizedBox(height: 20),
            Center(
              child: Text(
                'Abdulaziz Amori',
                style: AppTextStyles.bold30(context),
              ),
            ),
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
                  'Flutter Developer',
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

            /// Contact Info
            _buildContactItem(Icons.email_outlined, 'Email',
                'abdulaziz.amori10@gmail.com', context),
            _buildMultiPhoneItem(context),
            _buildContactItem(Icons.calendar_today_outlined, 'Birthday',
                'Jan 01, 2002', context),
            _buildContactItem(Icons.location_on_outlined, 'Location',
                'Pyramids Garden, Giza, Egypt', context),

            const SizedBox(height: 20),

            /// Social Media Icons
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                IconButton(
                  icon:
                      const FaIcon(FontAwesomeIcons.github, color: Colors.grey),
                  onPressed: () async {
                    final url = Uri.parse('https://github.com/abdulazizamori');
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
          ],
        ),
      );

  /// Contact Item (Single)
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
                    style: AppTextStyles.regular16(context, color: Colors.grey),
                  ),
                  const SizedBox(height: 5),
                  SelectableText(
                    info,
                    cursorColor: AppColors.kPrimaryYellow,
                    style: AppTextStyles.regular16(context),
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

  /// Contact Item with multiple phone numbers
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
                    style: AppTextStyles.regular16(context, color: Colors.grey),
                  ),
                  const SizedBox(height: 5),
                  SelectableText(
                    '+20 101 289 6867',
                    cursorColor: AppColors.kPrimaryYellow,
                    style: AppTextStyles.regular16(context),
                    onTap: () async {
                      await launchUrl(
                        Uri.parse(
                            'https://api.whatsapp.com/send?phone=201012896867'),
                      );
                    },
                  ),
                  const SizedBox(height: 8),
                  SelectableText(
                    '+966 55 730 0044',
                    cursorColor: AppColors.kPrimaryYellow,
                    style: AppTextStyles.regular16(context),
                    onTap: () async {
                      await launchUrl(
                        Uri.parse(
                            'https://api.whatsapp.com/send?phone=966557300044'),
                      );
                    },
                  ),
                ],
              ),
            ),
          ],
        ),
      );
}
