import 'package:flutter/material.dart';
import 'package:zuvo_landingpage/utils/constants/colors.dart';
import 'package:zuvo_landingpage/utils/constants/images.dart';
import 'package:zuvo_landingpage/utils/constants/sizes.dart';

class HomeDesktopScreen extends StatelessWidget {
  const HomeDesktopScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        physics: const AlwaysScrollableScrollPhysics(),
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
                          'The heart of every \nstory & destination',
                          style: TextStyle(
                            fontSize: 58,
                            fontWeight: FontWeight.w800,
                            color: ConstantColors.dark1,
                            height: 0.9,
                          ),
                        ),
                        SizedBox(height: ConstantSizes.lg),
                        Text(
                          'Zuvo is home to thousands of photo-driven communities, genuine conversations,\nand real human connection. Whether you\'re sharing breaking-news snapshots,\ngame-day highlights, fan-theory sketches, or an endless scroll of the internet\'s\ncutest pets, you\'ll find and build the perfect community on Zuvo.\n\nPlus, you get to meet Zuv, our AI Buddy, who learns your tastes and surfaces\nthe best posts for you, and acts as your smart planner that helps you map out\nyour next activity or trip effortlessly.',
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
                      ConstantImages.zuvoHello,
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
                    ConstantImages.zuvoWork,
                    width: 420,
                    height: 420,
                  ),
                  const SizedBox(width: 150),
                  const Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        'How does Zuvo \nwork?',
                        style: TextStyle(
                          fontSize: 48,
                          fontWeight: FontWeight.w800,
                          color: ConstantColors.dark1,
                        ),
                      ),
                      SizedBox(height: ConstantSizes.lg),
                      Text(
                        'Every day, millions of people around the world \npost, like, comment, & chat with Zuv, all \norganized around their interests.',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w300,
                          color: ConstantColors.dark1,
                        ),
                      ),
                      SizedBox(height: ConstantSizes.lg),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 300),
          ],
        ),
      ),
    );
  }
}
