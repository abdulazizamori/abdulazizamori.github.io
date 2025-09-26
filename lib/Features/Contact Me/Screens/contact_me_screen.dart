import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:googleapis/authorizedbuyersmarketplace/v1.dart';
import 'package:googleapis/gmail/v1.dart';
import 'package:personal_portfolio/Features/Contact%20Me/Widgets/custom_test_feild.dart';
import 'package:personal_portfolio/Utils/Styles/app_colors.dart';
import 'package:personal_portfolio/Utils/Styles/app_text_styles.dart';
import 'package:url_launcher/url_launcher.dart';

/// {@template resume_screen}
/// ResumeScreen widget.
/// {@endtemplate}
class ContactMeScreen extends StatelessWidget {
  /// {@macro resume_screen}
  ContactMeScreen({
    super.key, // ignore: unused_element
  });

  final TextEditingController nameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController messageController = TextEditingController();

  @override
  Widget build(BuildContext context) => Container(
        width: double.infinity,
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
            color: AppColors.kCardBlack,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(
              color: AppColors.kLightCardBlack,
            )),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(
            'Contact Me',
            style: AppTextStyles.bold30(context).copyWith(
                fontSize: getResponsiveFontSize(context, fontSize: 40)),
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
          SelectableText(
            'Fill the form below to contact me, I will get back to you as soon as possible.\nHave a great day!',
            style: AppTextStyles.regular18(context, color: Colors.grey),
            enableInteractiveSelection: true,
            cursorColor: AppColors.kPrimaryYellow,
          ),
          const SizedBox(height: 20),
          Text('Contact Form', style: AppTextStyles.bold24(context)),
          Text(
              'Submit button will direct you to your defualt email app containing the form details',
              style: AppTextStyles.regular16(context, color: Colors.grey)),
          const SizedBox(height: 20),
          Form(
              child: Column(children: [
            Row(children: [
              Expanded(
                child: CustomTestFeild(
                  hintText: 'Full Name',
                  controller: nameController,
                ),
              ),
              SizedBox(width: 10),
              Expanded(
                child: CustomTestFeild(
                  hintText: 'Email Address',
                  controller: emailController,
                  isEmail: true,
                ),
              ),
            ]),
            SizedBox(height: 20),
            CustomTestFeild(
              hintText: 'Your Message',
              controller: messageController,
            ),
          ])),
          const SizedBox(height: 20),
          Align(
            alignment: Alignment.centerRight,
            child: InkWell(
              onTap: () {
                _launchURL();
              },
              child: Container(
                  alignment: Alignment.center,
                  width: 180,
                  decoration: BoxDecoration(
                    color: const Color(0xFF1A1A1A),
                    borderRadius: BorderRadius.circular(8),
                    border: BorderDirectional(
                      start: BorderSide(color: Color(0xFF3b3b3b), width: 1.5),
                      top: BorderSide(color: Color(0xFF3b3b3b), width: 1.5),
                    ),
                  ),
                  padding: const EdgeInsets.all(10),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(FontAwesomeIcons.paperPlane,
                          color: AppColors.kPrimaryYellow),
                      const SizedBox(width: 10),
                      Text('Submit',
                          style: AppTextStyles.bold18(context,
                              color: AppColors.kPrimaryYellow)),
                    ],
                  )),
            ),
          )
        ]),
      );

  //GmailApi  gmailApi = GmailApi(Auth.client);

  void _launchURL() async {
    String subject =
        '${nameController.text.trim()} Contact through your portfolio';
    String message = messageController.text.trim();
    String url =
        'mailto:omarsherifmetwaly@gmail.com?subject=$subject&body=$message';
    if (await canLaunchUrl(Uri.parse(url))) {
      debugPrint('Sending email');
      await launchUrl(Uri.parse(url)).then((value) => value
          ? debugPrint('Sent : $value')
          : debugPrint('Failed to send : $value'));
    } else {
      throw 'Could not launch $url';
    }
  }
}
