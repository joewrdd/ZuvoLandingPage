import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/gestures.dart';
import 'package:zuvo_landingpage/utils/constants/colors.dart';
import 'package:zuvo_landingpage/utils/constants/images.dart';
import 'package:zuvo_landingpage/utils/constants/sizes.dart';

class ValuesTabletScreen extends StatelessWidget {
  const ValuesTabletScreen({super.key});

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
                            'Empowering\nlifestyles',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontSize: 46,
                              fontWeight: FontWeight.w800,
                              color: ConstantColors.dark1,
                              height: 1.0,
                            ),
                          ),
                          SizedBox(height: ConstantSizes.lg),
                          Padding(
                            padding: EdgeInsets.symmetric(
                                horizontal: ConstantSizes.md),
                            child: Text(
                              'We democratize knowledge for the social media age. We empower communities to share the insights that shape modern lifestyles, building the world\'s most valuable feed together with users and their Zuv.',
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                fontSize: 17,
                                fontWeight: FontWeight.w300,
                                color: ConstantColors.dark1,
                                height: 1.5,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: ConstantSizes.xl),
                    Image.asset(
                      ConstantImages.zuvoValues,
                      width: 350,
                      height: 350,
                    ),
                  ],
                ),
                const SizedBox(height: ConstantSizes.lg),
              ],
            ),
          ),
          const SizedBox(height: 100),

          Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Image.asset(
                  ConstantImages.zuvLoveM,
                  width: 400,
                  height: 400,
                ),
                const SizedBox(height: 50),
                const Text(
                  'Remember the human',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 42,
                    fontWeight: FontWeight.w800,
                    color: ConstantColors.dark1,
                  ),
                ),
                const SizedBox(height: ConstantSizes.lg),
                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 150),
                  child: Text(
                    'We believe Zuvo is the most authentic place to share your life and adventures. It\'s powered by the real experiences, spontaneous passion, and generous advice of people documenting their journey. We respect our users and work hard to give them a place where their personal style can thrive and where they can inspire others to achieve amazing things.',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.w300,
                      color: ConstantColors.dark1,
                      height: 1.5,
                    ),
                  ),
                ),
                const SizedBox(height: ConstantSizes.md),
                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 150),
                  child: Text(
                    'We also remember that every shared post, from a ramen review to a mountain summit, comes from a real person with a full and complex life. When someone is planning their next trip or even just their next meal, they come to Zuvo to find a spark of inspiration. This is where Zuv, your AI buddy, helps by fetching real posts and references from the community—not to replace human experience, but to connect you to it. We take this role seriously and aim to make Zuvo a place where people are always supported by both their community and their digital helper to plan their next adventure.',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.w300,
                      color: ConstantColors.dark1,
                      height: 1.5,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 100),

          Center(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Image.asset(
                  ConstantImages.zuvJumping,
                  width: 400,
                  height: 400,
                ),
                const SizedBox(height: 50),
                const Text(
                  'Start with community',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 42,
                    fontWeight: FontWeight.w800,
                    color: ConstantColors.dark1,
                  ),
                ),
                const SizedBox(height: ConstantSizes.lg),
                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 150),
                  child: Text(
                    'Zuvo succeeds when our lifestyle communities thrive. When we build any feature, we start with community evaluating ideas by how well they empower people to share authentic adventures and support each other\'s journeys.',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.w300,
                      color: ConstantColors.dark1,
                      height: 1.5,
                    ),
                  ),
                ),
                const SizedBox(height: ConstantSizes.md),
                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 150),
                  child: Text(
                    'Zuvo has evolved by putting the focus on shared experiences, empowering communities to create the spaces that work for them spaces that have become some of the most inspiring, creative, and supportive groups on the internet. We trust communities to know what fuels their passion. This is why we designed Zuv, your AI buddy, not to lead, but to assist fetching posts, planning trips, and connecting you to the human experiences that make your community unique.',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.w300,
                      color: ConstantColors.dark1,
                      height: 1.5,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 100),

          Center(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Image.asset(
                  ConstantImages.zuvShh,
                  width: 400,
                  height: 400,
                ),
                const SizedBox(height: 50),
                const Text(
                  'Privacy is a right',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 42,
                    fontWeight: FontWeight.w800,
                    color: ConstantColors.dark1,
                  ),
                ),
                const SizedBox(height: ConstantSizes.lg),
                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 150),
                  child: Text(
                    'Zuvo stands for privacy. Zuvos have complete control of their identity and are empowered to share as much or as little personal information as they want. Zuvos do not reveal information about each other without permission, and Zuvo does not use nonpublic information about redditors without their consent.',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.w300,
                      color: ConstantColors.dark1,
                      height: 1.5,
                    ),
                  ),
                ),
                const SizedBox(height: ConstantSizes.md),
                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 150),
                  child: Text(
                    'We also let people know and control how we use their data. We run ads, and use what people agree to share with us to show them ads we think they might be interested in (and yes, to make money) but we don\'t and won\'t ever sell zuvos personal information.',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.w300,
                      color: ConstantColors.dark1,
                      height: 1.5,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 100),

          // Keep Zuvo real section
          Center(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Image.asset(
                  ConstantImages.zuvAngry,
                  width: 400,
                  height: 400,
                ),
                const SizedBox(height: 50),
                const Text(
                  'Keep Zuvo real',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 42,
                    fontWeight: FontWeight.w800,
                    color: ConstantColors.dark1,
                  ),
                ),
                const SizedBox(height: ConstantSizes.lg),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 150),
                  child: RichText(
                    textAlign: TextAlign.center,
                    text: TextSpan(
                      style: const TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.w300,
                        color: ConstantColors.dark1,
                        fontFamily: 'SFProDisplay',
                        height: 1.5,
                      ),
                      children: [
                        const TextSpan(
                          text:
                              'Zuvo is where people can be genuine. The humans of Zuvo are a vast and diverse group of people, who come to the platform as their full, imperfect, human selves. This results in the type of candid, honest discussions you cannot have anywhere else and the vast breadth of communities that are found on Zuvo. We present an authentic, unmanicured version of the world, and as long as being your unfiltered self is not hurting anyone or violating the ',
                        ),
                        TextSpan(
                          text: 'Content Policy',
                          style: const TextStyle(
                            color: ConstantColors.primary,
                            fontWeight: FontWeight.w500,
                          ),
                          recognizer: TapGestureRecognizer()
                            ..onTap = () {
                              if (kDebugMode) {
                                print('Content Policy Tapped');
                              }
                            },
                        ),
                        const TextSpan(
                          text: ', then there\'s a place for you on Zuvo.',
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: ConstantSizes.md),
                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 150),
                  child: Text(
                    'We do not understand or agree with everything on Zuvo (we are a vast and diverse group of people, too), and we do not try to conform Zuvo to what we or other people think it should be. We do, though, try to create a space that is as real, complex, and wonderful as the world itself.',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.w300,
                      color: ConstantColors.dark1,
                      height: 1.5,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 100),
        ],
      ),
    );
  }
}
