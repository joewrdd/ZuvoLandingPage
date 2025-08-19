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

class HomeTabletScreen extends StatelessWidget {
  const HomeTabletScreen({super.key});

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
                          color: ConstantColors.primary.withValues(alpha: 0.3),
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
                  ConstantImages.commentsGif,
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
          VisibilityDetector(
            key: const Key('numbers-section-tablet'),
            onVisibilityChanged: (VisibilityInfo info) {
              if (info.visibleFraction > 0.3) {
                final controller = Get.find<HomeController>();
                controller.triggerNumbersAnimation();
              }
            },
            child: Container(
              width: double.infinity,
              color: ConstantColors.dark,
              child: Padding(
                padding: const EdgeInsets.only(
                    left: ConstantSizes.xl,
                    right: ConstantSizes.xl,
                    top: ConstantSizes.xl,
                    bottom: ConstantSizes.xl),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    const Text(
                      'Zuvo by the numbers',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 42,
                        fontWeight: FontWeight.w800,
                        color: ConstantColors.white,
                      ),
                    ),
                    const SizedBox(height: ConstantSizes.md),
                    const Padding(
                      padding:
                          EdgeInsets.symmetric(horizontal: ConstantSizes.xl),
                      child: Text(
                        'Zuvo is a growing family of millions of diverse people sharing the things they care about most,\nnot alone cause there\'s Zuv!',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.w300,
                          height: 1.2,
                          letterSpacing: -0.5,
                          color: ConstantColors.white,
                        ),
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
                    const Column(
                      children: [
                        Row(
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
                          ],
                        ),
                        SizedBox(height: ConstantSizes.md),
                        Row(
                          children: [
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
                      ],
                    ),
                    const SizedBox(height: ConstantSizes.xl),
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
          const SizedBox(height: 75),
          GetBuilder<HomeController>(
            builder: (controller) => Padding(
              padding: const EdgeInsets.symmetric(horizontal: ConstantSizes.xl),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        "What Zuvo app users say",
                        style: TextStyle(
                          fontSize: 42,
                          fontWeight: FontWeight.w800,
                          color: ConstantColors.dark,
                        ),
                      ),
                      Obx(() => Row(
                            children: [
                              TappableIconButton(
                                size: 30,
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
                                size: 30,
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
                  const SizedBox(height: 40),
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
                        child: Container(
                          key:
                              ValueKey(controller.currentTestimonialPage.value),
                          child: Column(
                            children: [
                              Row(
                                children: controller.currentTestimonials
                                    .take(2)
                                    .map((testimonial) {
                                  return Expanded(
                                    child: Container(
                                      margin: const EdgeInsets.only(
                                          right: ConstantSizes.lg),
                                      padding: const EdgeInsets.all(
                                          ConstantSizes.lg),
                                      decoration: BoxDecoration(
                                        color: Colors.grey.shade50,
                                        borderRadius: BorderRadius.circular(16),
                                        border: Border.all(
                                          color: Colors.grey.shade200,
                                          width: 1,
                                        ),
                                      ),
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          RatingBar(
                                            itemSize: 22,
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
                                          const SizedBox(
                                              height: ConstantSizes.md),
                                          Text(
                                            '"${testimonial.comment}"',
                                            style: const TextStyle(
                                              fontSize: 17,
                                              fontWeight: FontWeight.w300,
                                              color: ConstantColors.dark,
                                              height: 1.4,
                                            ),
                                          ),
                                          const SizedBox(
                                              height: ConstantSizes.md),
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
                                    ),
                                  );
                                }).toList(),
                              ),
                              if (controller.currentTestimonials.length >
                                  2) ...[
                                const SizedBox(height: ConstantSizes.lg),
                                Center(
                                  child: Container(
                                    width: MediaQuery.of(context).size.width *
                                        0.45,
                                    padding:
                                        const EdgeInsets.all(ConstantSizes.lg),
                                    decoration: BoxDecoration(
                                      color: Colors.grey.shade50,
                                      borderRadius: BorderRadius.circular(16),
                                      border: Border.all(
                                        color: Colors.grey.shade200,
                                        width: 1,
                                      ),
                                    ),
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        RatingBar(
                                          itemSize: 22,
                                          minRating: controller
                                              .currentTestimonials[2].rating,
                                          maxRating: 5,
                                          allowHalfRating: false,
                                          ignoreGestures: true,
                                          initialRating: controller
                                              .currentTestimonials[2].rating,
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
                                        const SizedBox(
                                            height: ConstantSizes.md),
                                        Text(
                                          '"${controller.currentTestimonials[2].comment}"',
                                          style: const TextStyle(
                                            fontSize: 17,
                                            fontWeight: FontWeight.w300,
                                            color: ConstantColors.dark,
                                            height: 1.4,
                                          ),
                                        ),
                                        const SizedBox(
                                            height: ConstantSizes.md),
                                        Text(
                                          controller
                                              .currentTestimonials[2].name,
                                          style: const TextStyle(
                                            fontSize: 16,
                                            fontWeight: FontWeight.w900,
                                            color: ConstantColors.darkBlack,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ],
                            ],
                          ),
                        ),
                      )),
                ],
              ),
            ),
          ),
          const SizedBox(height: 100),
        ],
      ),
    );
  }
}
