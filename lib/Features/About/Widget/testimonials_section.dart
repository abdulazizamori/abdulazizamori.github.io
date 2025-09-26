import 'package:flutter/material.dart';
import 'package:personal_portfolio/Features/About/Widget/testimonials_pop_up.dart';
import 'package:personal_portfolio/Utils/Data/testimonials_data.dart';
import 'package:personal_portfolio/Utils/Styles/app_colors.dart';
import 'package:personal_portfolio/Utils/Styles/app_text_styles.dart';

/// {@template testimonials_section}
/// TestimonialsSection widget.
/// {@endtemplate}
class TestimonialsSection extends StatelessWidget {
  /// {@macro testimonials_section}
  const TestimonialsSection({
    super.key, // ignore: unused_element
  });

  @override
  Widget build(BuildContext context) =>
      Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text('Testimonials', style: AppTextStyles.bold30(context)),
        const SizedBox(height: 30),
        InkWell(
          onTap: () => TestimonialsPopUp(
            testimony: testimonials()[0],
          ).showPopup(context),
          child: SizedBox(
            height: 180,
            width: double.infinity,
            child: Stack(
              children: [
                Align(
                  alignment: AlignmentDirectional.bottomStart,
                  child: Container(
                    width: double.infinity,
                    height: 150,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: const Color(0xFF1A1A1A),
                      borderRadius: BorderRadius.circular(8),
                      border: BorderDirectional(
                        start: BorderSide(color: Color(0xFF3b3b3b), width: 1.5),
                        top: BorderSide(color: Color(0xFF3b3b3b), width: 1.5),
                      ),
                    ),
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const SizedBox(height: 50),
                        Text(
                          testimonials()[0], // Replace with your testimonial
                          style: AppTextStyles.regular18(context),
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ),
                  ),
                ),
                PositionedDirectional(
                  start: MediaQuery.sizeOf(context).width < 600 ? 30 : 60,
                  child: Align(
                    alignment: AlignmentDirectional.topStart,
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Container(
                          height: 80,
                          width: 80,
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
                                image: Image.asset('assets/images/avatar.png')
                                    .image),
                          ),
                        ),
                        SizedBox(width: 20),
                        Text(
                          'ABS.AI Co-Founder', // Replace with your name
                          style: AppTextStyles.bold18(context),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ]);
}
