import 'package:flutter/material.dart';
import 'package:zuvo_landingpage/utils/constants/colors.dart';

class GrowthNumbersWidget extends StatelessWidget {
  const GrowthNumbersWidget(
      {super.key, required this.growthNumberTxt, required this.subTxt});

  final String growthNumberTxt;
  final String subTxt;

  @override
  Widget build(BuildContext context) {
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
              Text(
                growthNumberTxt,
                style: const TextStyle(
                    fontSize: 52,
                    fontWeight: FontWeight.w800,
                    color: ConstantColors.primary),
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
