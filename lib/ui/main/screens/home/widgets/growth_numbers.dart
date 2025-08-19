import 'package:flutter/material.dart';
import 'package:animated_digit/animated_digit.dart';
import 'package:get/get.dart';
import 'package:zuvo_landingpage/ui/main/controllers/home_controller.dart';
import 'package:zuvo_landingpage/utils/constants/colors.dart';

class GrowthNumbersWidget extends StatelessWidget {
  const GrowthNumbersWidget(
      {super.key, required this.growthNumberTxt, required this.subTxt});

  final String growthNumberTxt;
  final String subTxt;

  String extractNumbers(String text) {
    return text.replaceAll(RegExp(r'[^0-9]'), '');
  }

  String getSuffix(String text) {
    return text.replaceAll(RegExp(r'[0-9]'), '');
  }

  double parseNumber(String text) {
    String numbers = extractNumbers(text);
    return numbers.isEmpty ? 0 : double.parse(numbers);
  }

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(HomeController());
    final targetNumber = parseNumber(growthNumberTxt);
    final suffix = getSuffix(growthNumberTxt);

    return Container(
      height: 150,
      decoration: BoxDecoration(
        color: ConstantColors.white,
        borderRadius: BorderRadius.circular(25),
      ),
      child: Padding(
        padding: const EdgeInsets.only(bottom: 18.0),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Obx(() => AnimatedDigitWidget(
                        value: controller.shouldAnimateNumbers.value
                            ? targetNumber
                            : 0,
                        textStyle: const TextStyle(
                          fontSize: 52,
                          fontWeight: FontWeight.w800,
                          color: ConstantColors.primary,
                        ),
                        fractionDigits: 0,
                        enableSeparator: false,
                        animateAutoSize: true,
                        duration: const Duration(milliseconds: 1500),
                        curve: Curves.easeInOut,
                      )),
                  if (suffix.isNotEmpty)
                    Text(
                      suffix,
                      style: const TextStyle(
                        fontSize: 52,
                        fontWeight: FontWeight.w800,
                        color: ConstantColors.primary,
                      ),
                    ),
                ],
              ),
              Text(
                subTxt,
                style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w300,
                    height: 0.95,
                    letterSpacing: -0.5,
                    color: ConstantColors.dark1),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
