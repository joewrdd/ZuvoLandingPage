import 'package:flutter/material.dart';
import 'package:flutter_lucide/flutter_lucide.dart';
import 'package:hugeicons/hugeicons.dart';
import 'package:zuvo_landingpage/ui/main/screens/contact/widgets/topic_card.dart';
import 'package:zuvo_landingpage/utils/constants/colors.dart';
import 'package:zuvo_landingpage/utils/constants/images.dart';
import 'package:zuvo_landingpage/utils/constants/sizes.dart';

class ContactTabletScreen extends StatelessWidget {
  const ContactTabletScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          Container(
            width: double.infinity,
            color: ConstantColors.primary,
            padding: const EdgeInsets.all(ConstantSizes.xl),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const SizedBox(height: ConstantSizes.lg),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Text(
                            'Contact us',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.w800,
                              color: ConstantColors.dark1,
                              height: 1.0,
                            ),
                          ),
                          Text(
                            'We can help.',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontSize: 62,
                              fontWeight: FontWeight.w800,
                              color: ConstantColors.dark1,
                              height: 1.4,
                            ),
                          ),
                          SizedBox(height: ConstantSizes.spaceBtwItems),
                        ],
                      ),
                    ),
                    const SizedBox(width: ConstantSizes.xl),
                    Image.asset(
                      ConstantImages.pureZuvo,
                      width: 400,
                      height: 400,
                    ),
                  ],
                ),
                const SizedBox(height: ConstantSizes.md),
                Center(
                  child: Container(
                    width: 500,
                    height: 35,
                    decoration: BoxDecoration(
                      color: ConstantColors.light,
                      border: Border.all(color: ConstantColors.light),
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: const Row(
                      children: [
                        Expanded(
                          child: TextField(
                            cursorColor: ConstantColors.dark1,
                            cursorHeight: 18,
                            decoration: InputDecoration(
                              enabledBorder: InputBorder.none,
                              fillColor: ConstantColors.light,
                              focusedBorder: InputBorder.none,
                              hintText: 'Search',
                              hintStyle: TextStyle(
                                fontSize: 15,
                                color: ConstantColors.dark1,
                              ),
                              border: InputBorder.none,
                              contentPadding:
                                  EdgeInsets.only(left: 16, top: 5, bottom: 16),
                            ),
                            style: TextStyle(fontSize: 16),
                          ),
                        ),
                        Padding(
                          padding: EdgeInsets.only(right: 16),
                          child: Icon(
                            LucideIcons.search,
                            size: 20,
                            color: ConstantColors.dark1,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: ConstantSizes.lg),
              ],
            ),
          ),
          const SizedBox(height: 100),
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 80),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Select a topic',
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: ConstantColors.dark1,
                  ),
                ),
                SizedBox(height: 8),
                Text(
                  'Select the topic that best describes your issue, then you\'ll fill out a form with your specific details.',
                  style: TextStyle(
                    fontSize: 15,
                    color: Color(0xFF555555),
                  ),
                ),
                SizedBox(height: 24),
                Column(
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: TopicCardWidget(
                            icon: LucideIcons.user_x,
                            title: 'Locked and suspended account issues',
                            description:
                                'Next steps for accounts that have been flagged for potential violations.',
                          ),
                        ),
                        SizedBox(width: 20),
                        Expanded(
                          child: TopicCardWidget(
                            icon: LucideIcons.square_activity,
                            title: 'Problems with account access',
                            description:
                                'Get help logging into Zuvo, or with reactivating or deactivating an account.',
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 20),
                    Row(
                      children: [
                        Expanded(
                          child: TopicCardWidget(
                            icon: LucideIcons.shield,
                            title: 'Staying safe on Zuvo and sensitive content',
                            description:
                                'Report harassment and threats from other accounts, and posts that may violate our rules.',
                          ),
                        ),
                        SizedBox(width: 20),
                        Expanded(
                          child: TopicCardWidget(
                            icon: LucideIcons.shield_check,
                            title: 'Authenticity on Zuvo',
                            description:
                                'Report impersonation of a person or brand, and potential platform manipulation or spam.',
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 20),
                    Row(
                      children: [
                        Expanded(
                          child: TopicCardWidget(
                            icon: LucideIcons.eye,
                            title: 'Privacy on Zuvo',
                            description:
                                'Get answers about your account and our privacy policies, and request your Zuvo information.',
                          ),
                        ),
                        SizedBox(width: 20),
                        Expanded(
                          child: TopicCardWidget(
                            icon: LucideIcons.copyright,
                            title: 'Help with intellectual property issues',
                            description:
                                'Report trademark and copyright infringement, and potential counterfeit goods.',
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 85),
          Center(
            child: Column(
              children: [
                MouseRegion(
                  cursor: SystemMouseCursors.click,
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    width: 280,
                    height: 55,
                    decoration: BoxDecoration(
                      color: ConstantColors.primary,
                      borderRadius: BorderRadius.circular(25),
                      boxShadow: [
                        BoxShadow(
                          color: ConstantColors.primary.withValues(alpha: 0.3),
                          blurRadius: 8,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: const Center(
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            "Download Zuvo on App Store",
                            style: TextStyle(
                              color: ConstantColors.white,
                              fontSize: 15,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                          SizedBox(width: 10),
                          Icon(
                            HugeIcons.strokeRoundedApple,
                            size: 18,
                            color: ConstantColors.white,
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                MouseRegion(
                  cursor: SystemMouseCursors.click,
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    width: 280,
                    height: 55,
                    decoration: BoxDecoration(
                      color: ConstantColors.primary,
                      borderRadius: BorderRadius.circular(25),
                      boxShadow: [
                        BoxShadow(
                          color: ConstantColors.primary.withValues(alpha: 0.3),
                          blurRadius: 8,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: const Center(
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            "Download Zuvo on Play Store",
                            style: TextStyle(
                              color: ConstantColors.white,
                              fontSize: 15,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                          SizedBox(width: 10),
                          Icon(
                            HugeIcons.strokeRoundedAndroid,
                            size: 18,
                            color: ConstantColors.white,
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 85),
        ],
      ),
    );
  }
}
