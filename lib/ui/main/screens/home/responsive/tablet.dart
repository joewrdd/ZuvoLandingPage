import 'package:flutter/material.dart';
import 'package:zuvo_landingpage/utils/constants/colors.dart';
import 'package:zuvo_landingpage/utils/constants/images.dart';
import 'package:zuvo_landingpage/utils/constants/sizes.dart';

class HomeTabletScreen extends StatelessWidget {
  const HomeTabletScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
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
                              'The heart of every\nstory & destination',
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
                                'Zuvo is home to thousands of photo-driven communities, genuine conversations, and real human connection.\n\nWhether you\'re sharing breaking-news snapshots, game-day highlights, fan-theory sketches, or an endless scroll of the internet\'s cutest pets, you\'ll find and build the perfect community on Zuvo.\n\nPlus, you get to meet Zuv, our AI Buddy, who learns your tastes and surfaces the best posts for you, and acts as your smart planner that helps you map out your next activity or trip effortlessly.',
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
                        ConstantImages.zuvoHello,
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
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Image.asset(
                    ConstantImages.zuvoWork,
                    width: 420,
                    height: 420,
                  ),
                  const SizedBox(height: 50),
                  const Text(
                    'How does Zuvo \nwork?',
                    style: TextStyle(
                      fontSize: 48,
                      fontWeight: FontWeight.w800,
                      color: ConstantColors.dark1,
                    ),
                  ),
                  const SizedBox(height: ConstantSizes.lg),
                  const Text(
                    'Every day, millions of people around the world \npost, like, comment, & chat with Zuv, all \norganized around their interests.',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w300,
                      color: ConstantColors.dark1,
                    ),
                  ),
                  const SizedBox(height: ConstantSizes.xl),
                  MouseRegion(
                    cursor: SystemMouseCursors.click,
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 200),
                      width: 200,
                      height: 50,
                      decoration: BoxDecoration(
                        color: ConstantColors.primary,
                        borderRadius: BorderRadius.circular(25),
                        boxShadow: [
                          BoxShadow(
                            color:
                                ConstantColors.primary.withValues(alpha: 0.3),
                            blurRadius: 8,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                      child: const Center(
                        child: Text(
                          "Visit Zuvo",
                          style: TextStyle(
                            color: ConstantColors.white,
                            fontSize: 16,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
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
                    ConstantImages.postGif,
                    width: 450,
                    height: 450,
                  ),
                  const SizedBox(height: 50),
                  const Text(
                    'Post',
                    style: TextStyle(
                      fontSize: 48,
                      fontWeight: FontWeight.w800,
                      color: ConstantColors.dark1,
                    ),
                  ),
                  const SizedBox(height: ConstantSizes.lg),
                  const Text(
                    'The community can share content by posting \n experiences via images, videos, or links.',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w300,
                      color: ConstantColors.dark1,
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
                    ConstantImages.commentGif,
                    width: 450,
                    height: 450,
                  ),
                  const SizedBox(height: 50),
                  const Text(
                    'Comment',
                    style: TextStyle(
                      fontSize: 48,
                      fontWeight: FontWeight.w800,
                      color: ConstantColors.dark1,
                    ),
                  ),
                  const SizedBox(height: ConstantSizes.lg),
                  const Text(
                    'The community comments on posts. Comments provide \ndiscussion and often humor. Also often sharing \nwhat Zuv shared with you!😉',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w300,
                      color: ConstantColors.dark1,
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
                    ConstantImages.zuvChat,
                    width: 450,
                    height: 450,
                  ),
                  const SizedBox(height: 50),
                  const Text(
                    'Meet Zuv, Your AI Companion',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 48,
                      fontWeight: FontWeight.w800,
                      color: ConstantColors.dark1,
                    ),
                  ),
                  const SizedBox(height: ConstantSizes.lg),
                  const Padding(
                    padding: EdgeInsets.symmetric(horizontal: 200),
                    child: Text(
                      'Zuv isn\'t just another chatbot, it\'s your intelligent companion that understands your interests and connects you with real experiences from real people. Ask Zuv about travel destinations, lifestyle inspiration, or anything you\'re curious about, and it will find authentic stories and recommendations from the Zuvo community just for you.',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w300,
                        color: ConstantColors.dark1,
                        height: 1.6,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 100),
          ],
        ),
      ),
    );
  }
}
