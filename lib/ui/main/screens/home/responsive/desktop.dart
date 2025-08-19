import 'package:flutter/material.dart';
import 'package:flutter_lucide/flutter_lucide.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import 'package:visibility_detector/visibility_detector.dart';
import 'package:zuvo_landingpage/common/widgets/buttons/tappable_button.dart';
import 'package:zuvo_landingpage/ui/main/controllers/home_controller.dart';
import 'package:zuvo_landingpage/ui/main/screens/home/widgets/growth_numbers.dart';
import 'package:zuvo_landingpage/utils/constants/colors.dart';
import 'package:zuvo_landingpage/utils/constants/images.dart';
import 'package:zuvo_landingpage/utils/constants/sizes.dart';

class HomeDesktopScreen extends StatelessWidget {
  const HomeDesktopScreen({super.key});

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
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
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
              ],
            ),
          ),
          const SizedBox(height: 300),
          Center(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      'Post',
                      style: TextStyle(
                        fontSize: 48,
                        fontWeight: FontWeight.w800,
                        color: ConstantColors.dark1,
                      ),
                    ),
                    SizedBox(height: ConstantSizes.lg),
                    Text(
                      'The community can share content by posting \n experiences via images, videos, or links.',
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
                  ConstantImages.postGif,
                  width: 500,
                  height: 500,
                ),
              ],
            ),
          ),
          const SizedBox(height: 300),
          Center(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Image.asset(
                  ConstantImages.commentsGif,
                  width: 500,
                  height: 500,
                ),
                const SizedBox(width: 150),
                const Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      'Comment',
                      style: TextStyle(
                        fontSize: 48,
                        fontWeight: FontWeight.w800,
                        color: ConstantColors.dark1,
                      ),
                    ),
                    SizedBox(height: ConstantSizes.lg),
                    Text(
                      'The community comments on posts. Comments provide \ndiscussion and often humor. Also often sharing \nwhat Zuv shared with you!😉',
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
          const SizedBox(height: 200),
          Center(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      'Meet Zuv, Your AI Companion',
                      style: TextStyle(
                        fontSize: 48,
                        fontWeight: FontWeight.w800,
                        color: ConstantColors.dark1,
                      ),
                    ),
                    SizedBox(height: ConstantSizes.lg),
                    Text(
                      'Zuv isn\'t just another chatbot, it\'s your intelligent companion that \nunderstands your interests and connects you with real experiences from \nreal people. Ask Zuv about travel destinations, lifestyle inspiration, or \nanything you\'re curious about, and it will find authentic stories and \nrecommendations from the Zuvo community just for you.',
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
                  ConstantImages.zuvChat,
                  width: 500,
                  height: 500,
                ),
              ],
            ),
          ),
          const SizedBox(height: 140),
          VisibilityDetector(
            key: const Key('numbers-section'),
            onVisibilityChanged: (VisibilityInfo info) {
              if (info.visibleFraction > 0.3) {
                final controller = Get.find<HomeController>();
                controller.triggerNumbersAnimation();
              }
            },
            child: Container(
              width: double.infinity,
              height: 650,
              color: ConstantColors.dark,
              child: Padding(
                padding: const EdgeInsets.only(
                    left: 250, right: 250, top: 80, bottom: 80),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Zuvo by the numbers',
                      style: TextStyle(
                        fontSize: 48,
                        fontWeight: FontWeight.w800,
                        color: ConstantColors.white,
                      ),
                    ),
                    const SizedBox(height: ConstantSizes.md),
                    const Text(
                      'Zuvo is a growing family of millions of diverse people sharing the things they care about most,\nnot alone cause there\'s Zuv!',
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.w300,
                        height: 0.95,
                        letterSpacing: -0.5,
                        color: ConstantColors.white,
                      ),
                    ),
                    const SizedBox(height: ConstantSizes.lg),
                    const Text(
                      'As of Sep 30, 2025',
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w200,
                        height: 0.95,
                        letterSpacing: -0.5,
                        color: ConstantColors.white,
                      ),
                    ),
                    const SizedBox(height: ConstantSizes.xl),
                    const Row(
                      children: [
                        Expanded(
                          child: GrowthNumbersWidget(
                            growthNumberTxt: '30M+',
                            subTxt: 'Active Users',
                          ),
                        ),
                        SizedBox(width: ConstantSizes.md),
                        Expanded(
                          child: GrowthNumbersWidget(
                            growthNumberTxt: '220M+',
                            subTxt: 'Weekly Active Uniques',
                          ),
                        ),
                        SizedBox(width: ConstantSizes.md),
                        Expanded(
                          child: GrowthNumbersWidget(
                            growthNumberTxt: '500K+',
                            subTxt: 'Daily Zuv Chats',
                          ),
                        ),
                        SizedBox(width: ConstantSizes.md),
                        Expanded(
                          child: GrowthNumbersWidget(
                            growthNumberTxt: '11B+',
                            subTxt: 'Posts & Comments',
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 90),
                    Center(
                      child: MouseRegion(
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
                                color: ConstantColors.primary
                                    .withValues(alpha: 0.3),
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
                    ),
                  ],
                ),
              ),
            ),
          ),
          const SizedBox(height: 175),
          GetBuilder<HomeController>(
            builder: (controller) => Padding(
              padding: const EdgeInsets.only(left: 50, right: 50),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        "What Zuvo app users say",
                        style: TextStyle(
                          fontSize: 52,
                          fontWeight: FontWeight.w800,
                          color: ConstantColors.dark,
                        ),
                      ),
                      Obx(() => Row(
                            children: [
                              TappableIconButton(
                                size: 31,
                                onTap: () {
                                  if (controller.canGoPrevious) {
                                    controller.previousTestimonials();
                                  }
                                },
                                icon: LucideIcons.circle_arrow_left,
                                iconColor: controller.canGoPrevious
                                    ? ConstantColors.primary
                                    : ConstantColors.darkerGrey
                                        .withValues(alpha: 0.5),
                              ),
                              const SizedBox(width: ConstantSizes.sm),
                              Text(
                                '${controller.currentTestimonialPage.value + 1}/${controller.totalPages}',
                                style: const TextStyle(
                                  fontSize: 15,
                                  fontWeight: FontWeight.w300,
                                  color: ConstantColors.darkerGrey,
                                ),
                              ),
                              const SizedBox(width: ConstantSizes.sm),
                              TappableIconButton(
                                size: 31,
                                onTap: () {
                                  if (controller.canGoNext) {
                                    controller.nextTestimonials();
                                  }
                                },
                                icon: LucideIcons.circle_arrow_right,
                                iconColor: controller.canGoNext
                                    ? ConstantColors.primary
                                    : ConstantColors.darkerGrey
                                        .withValues(alpha: 0.5),
                              ),
                            ],
                          )),
                    ],
                  ),
                  const SizedBox(height: 50),
                  Obx(() => AnimatedSwitcher(
                        duration: const Duration(milliseconds: 300),
                        switchInCurve: Curves.easeInOut,
                        switchOutCurve: Curves.easeInOut,
                        transitionBuilder:
                            (Widget child, Animation<double> animation) {
                          return SlideTransition(
                            position: Tween<Offset>(
                              begin: const Offset(0.3, 0),
                              end: Offset.zero,
                            ).animate(animation),
                            child: FadeTransition(
                              opacity: animation,
                              child: child,
                            ),
                          );
                        },
                        child: SizedBox(
                          key:
                              ValueKey(controller.currentTestimonialPage.value),
                          height: 200,
                          child: ListView.separated(
                            itemCount: controller.currentTestimonials.length,
                            scrollDirection: Axis.horizontal,
                            physics: const NeverScrollableScrollPhysics(),
                            shrinkWrap: true,
                            separatorBuilder: (context, index) =>
                                const SizedBox(width: 80),
                            itemBuilder: (context, index) {
                              final testimonial =
                                  controller.currentTestimonials[index];
                              return SizedBox(
                                height: 200,
                                width: 400,
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    RatingBar(
                                      itemSize: 25,
                                      minRating: testimonial.rating,
                                      maxRating: 5,
                                      allowHalfRating: false,
                                      ignoreGestures: true,
                                      initialRating: testimonial.rating,
                                      itemCount: 5,
                                      ratingWidget: RatingWidget(
                                        full: const Icon(
                                          Iconsax.star1,
                                          color: ConstantColors.warning,
                                        ),
                                        half: const Icon(
                                          Iconsax.star1,
                                          color: Colors.transparent,
                                        ),
                                        empty: const Icon(
                                          Iconsax.star1,
                                          color: Colors.transparent,
                                        ),
                                      ),
                                      onRatingUpdate: (rating) {},
                                    ),
                                    const SizedBox(height: ConstantSizes.md),
                                    Text(
                                      '"${testimonial.comment}"',
                                      style: const TextStyle(
                                        fontSize: 18,
                                        fontWeight: FontWeight.w300,
                                        color: ConstantColors.dark,
                                      ),
                                    ),
                                    const SizedBox(height: ConstantSizes.md),
                                    Text(
                                      testimonial.name,
                                      style: const TextStyle(
                                        fontSize: 16,
                                        fontWeight: FontWeight.w900,
                                        color: ConstantColors.darkBlack,
                                      ),
                                    ),
                                  ],
                                ),
                              );
                            },
                          ),
                        ),
                      )),
                ],
              ),
            ),
          ),
          const SizedBox(height: 175),
        ],
      ),
    );
  }
}
