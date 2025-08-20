import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/gestures.dart';
import 'package:zuvo_landingpage/utils/constants/colors.dart';
import 'package:zuvo_landingpage/utils/constants/images.dart';
import 'package:zuvo_landingpage/utils/constants/sizes.dart';

class ValuesDesktopScreen extends StatelessWidget {
  const ValuesDesktopScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          Container(
            width: double.infinity,
            height: 600,
            color: ConstantColors.primary,
            child: Center(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        'Empowering \nlifestyles',
                        style: TextStyle(
                          fontSize: 58,
                          fontWeight: FontWeight.w800,
                          color: ConstantColors.dark1,
                          height: 0.9,
                        ),
                      ),
                      SizedBox(height: ConstantSizes.lg),
                      Text(
                        'We democratize knowledge for the social media age. \nWe empower communities to share the insights that \nshape modern lifestyles, building the world\'s most \nvaluable feed together with users and their Zuv.',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w300,
                          color: ConstantColors.dark1,
                          height: 1.4,
                        ),
                      ),
                    ],
                  ),
                  Image.asset(
                    ConstantImages.zuvoValues,
                    width: 500,
                    height: 500,
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 100),
          Center(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Image.asset(
                  ConstantImages.zuvLoveM,
                  width: 500,
                  height: 500,
                ),
                const SizedBox(width: 150),
                const Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      'Remember the human',
                      style: TextStyle(
                        fontSize: 48,
                        fontWeight: FontWeight.w800,
                        color: ConstantColors.dark1,
                      ),
                    ),
                    SizedBox(height: ConstantSizes.lg),
                    Text(
                      'We believe Zuvo is the most authentic place to share your life and \nadventures. It\'s powered by the real experiences, spontaneous passion, \nand generous advice of people documenting their journey. We respect our \nusers and work hard to give them a place where their personal style can \nthrive and where they can inspire others to achieve amazing things.',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w300,
                        color: ConstantColors.dark1,
                      ),
                    ),
                    SizedBox(height: ConstantSizes.md),
                    Text(
                      'We also remember that every shared post, from a ramen review to a \nmountain summit, comes from a real person with a full and complex life. \nWhen someone is planning their next trip or even just their next meal, \nthey come to Zuvo to find a spark of inspiration. This is where Zuv, your \nAI buddy, helps by fetching real posts and references from the \ncommunity not to replace human experience, but to connect you to it. We \ntake this role seriously and aim to make Zuvo a place where people are \nalways supported by both their community and their digital helper to plan \ntheir next adventure.',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w300,
                        color: ConstantColors.dark1,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 100),
          Center(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      'Start with community',
                      style: TextStyle(
                        fontSize: 48,
                        fontWeight: FontWeight.w800,
                        color: ConstantColors.dark1,
                      ),
                    ),
                    SizedBox(height: ConstantSizes.lg),
                    Text(
                      'Zuvo succeeds when our lifestyle communities thrive. When we build \nany feature, we start with community evaluating ideas by how well they \nempwer people to share authentic adventures and support each other\'s \njourneys.',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w300,
                        color: ConstantColors.dark1,
                      ),
                    ),
                    SizedBox(height: ConstantSizes.md),
                    Text(
                      'Zuvo has evolved by putting the focus on shared experiences, \nempowering communities to create the spaces that work for them spaces \nthat have become some of the most inspiring, creative, and supportive \ngroups on the internet. We trust communities to know what fuels their \npassion. This is why we designed Zuv, your AI buddy, not to lead, but to \nassist fetching posts, planning trips, and connecting you to the human \nexperiences that make your community unique.',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w300,
                        color: ConstantColors.dark1,
                      ),
                    ),
                  ],
                ),
                const SizedBox(width: 150),
                Image.asset(
                  ConstantImages.zuvJumping,
                  width: 500,
                  height: 500,
                ),
              ],
            ),
          ),
          const SizedBox(height: 100),
          Center(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Image.asset(
                  ConstantImages.zuvShh,
                  width: 500,
                  height: 500,
                ),
                const SizedBox(width: 150),
                const Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      'Privacy is a right',
                      style: TextStyle(
                        fontSize: 48,
                        fontWeight: FontWeight.w800,
                        color: ConstantColors.dark1,
                      ),
                    ),
                    SizedBox(height: ConstantSizes.lg),
                    Text(
                      'Zuvo stands for privacy. Zuvos have complete control of their identity \nand are empowered to share as much or as little personal information as \nthey want. Zuvos do not reveal information about each other without \npermission, and Zuvo does not use nonpublic information about redditors \nwithout their consent.',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w300,
                        color: ConstantColors.dark1,
                      ),
                    ),
                    SizedBox(height: ConstantSizes.md),
                    Text(
                      'We also let people know and control how we use their data. We run ads, \nand use what people agree to share with us to show them ads we think \nthey might be interested in (and yes, to make money) but we don\'t and \nwon\'t ever sell zuvos personal information.',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w300,
                        color: ConstantColors.dark1,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 100),
          Center(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Text(
                      'Keep Zuvo real',
                      style: TextStyle(
                        fontSize: 48,
                        fontWeight: FontWeight.w800,
                        color: ConstantColors.dark1,
                      ),
                    ),
                    const SizedBox(height: ConstantSizes.lg),
                    RichText(
                      text: TextSpan(
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w300,
                          color: ConstantColors.dark1,
                          fontFamily: 'SFProDisplay',
                        ),
                        children: [
                          const TextSpan(
                            text:
                                'Zuvo is where people can be genuine. The humans of Zuvo are a vast \nand diverse group of people, who come to the platform as their full, \nimperfect, human selves. This results in the type of candid, honest \ndiscussions you cannot have anywhere else and the vast breadth of \ncommunities that are found on Zuvo. We present an authentic, \nunmanicured version of the world, and as long as being your unfiltered \nself is not hurting anyone or violating the ',
                          ),
                          TextSpan(
                            text: 'Content Policy',
                            style: const TextStyle(
                              color: ConstantColors.primary,
                              fontWeight: FontWeight.w300,
                            ),
                            recognizer: TapGestureRecognizer()
                              ..onTap = () {
                                // TODO: Handle Content Policy
                                if (kDebugMode) {
                                  print('Content Policy Tapped');
                                }
                              },
                          ),
                          const TextSpan(
                            text: ', then there\'s a \nplace for you on Zuvo.',
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: ConstantSizes.md),
                    const Text(
                      'We do not understand or agree with everything on Zuvo (we are a vast \nand diverse group of people, too), and we do not try to conform Zuvo to \nwhat we or other people think it should be. We do, though, try to create \na space that is as real, complex, and wonderful as the world itself.',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w300,
                        color: ConstantColors.dark1,
                      ),
                    ),
                  ],
                ),
                const SizedBox(width: 150),
                Image.asset(
                  ConstantImages.zuvAngry,
                  width: 500,
                  height: 500,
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
