import 'package:flutter/material.dart';
import 'package:zuvo_landingpage/utils/constants/colors.dart';
import 'package:zuvo_landingpage/utils/constants/images.dart';
import 'package:zuvo_landingpage/utils/constants/sizes.dart';

class HomeMobileScreen extends StatelessWidget {
  const HomeMobileScreen({super.key});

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
              padding: const EdgeInsets.all(ConstantSizes.lg),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const SizedBox(height: ConstantSizes.xl),
                  Image.asset(
                    ConstantImages.zuvoHello,
                    width: 280,
                    height: 280,
                  ),
                  const SizedBox(height: ConstantSizes.lg),
                  const Text(
                    'The heart of every\nstory & destination',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 36,
                      fontWeight: FontWeight.w800,
                      color: ConstantColors.dark1,
                      height: 1.1,
                    ),
                  ),
                  const SizedBox(height: ConstantSizes.lg),
                  const Padding(
                    padding: EdgeInsets.symmetric(horizontal: ConstantSizes.md),
                    child: Text(
                      'Zuvo is home to thousands of photo-driven communities, genuine conversations, and real human connection.\n\nWhether you\'re sharing breaking-news snapshots, game-day highlights, fan-theory sketches, or an endless scroll of the internet\'s cutest pets, you\'ll find and build the perfect community on Zuvo.\n\nPlus, you get to meet Zuv, our AI Buddy, who learns your tastes and surfaces the best posts for you, and acts as your smart planner that helps you map out your next activity or trip effortlessly.',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w300,
                        color: ConstantColors.dark1,
                        height: 1.6,
                      ),
                    ),
                  ),
                  const SizedBox(height: ConstantSizes.xl),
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
                  const SizedBox(height: ConstantSizes.lg),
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
