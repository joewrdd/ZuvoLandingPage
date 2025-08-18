import 'package:flutter/material.dart';
import '../../constants/colors.dart';

class CustomChipTheme {
  CustomChipTheme._();

  static ChipThemeData lightChipTheme = ChipThemeData(
    checkmarkColor: ConstantColors.white,
    selectedColor: ConstantColors.primary,
    disabledColor: ConstantColors.grey.withOpacity(0.4),
    padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 12),
    labelStyle: const TextStyle(
        color: ConstantColors.black, fontFamily: 'SFProDisplay'),
  );

  static ChipThemeData darkChipTheme = const ChipThemeData(
    checkmarkColor: ConstantColors.white,
    selectedColor: ConstantColors.primary,
    disabledColor: ConstantColors.darkerGrey,
    padding: EdgeInsets.symmetric(horizontal: 12.0, vertical: 12),
    labelStyle:
        TextStyle(color: ConstantColors.white, fontFamily: 'SFProDisplay'),
  );
}
