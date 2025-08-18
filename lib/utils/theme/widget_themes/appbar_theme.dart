import 'package:flutter/material.dart';
import '../../constants/colors.dart';
import '../../constants/sizes.dart';

class CustomAppBarTheme {
  CustomAppBarTheme._();

  static const lightAppBarTheme = AppBarTheme(
    elevation: 0,
    centerTitle: false,
    scrolledUnderElevation: 0,
    backgroundColor: Colors.white,
    surfaceTintColor: Colors.white,
    iconTheme: IconThemeData(
        color: ConstantColors.textPrimary, size: ConstantSizes.iconMd),
    actionsIconTheme: IconThemeData(
        color: ConstantColors.textPrimary, size: ConstantSizes.iconMd),
    titleTextStyle: TextStyle(
        fontSize: 18.0,
        fontWeight: FontWeight.w600,
        color: ConstantColors.black,
        fontFamily: 'SFProDisplay'),
  );
  static const darkAppBarTheme = AppBarTheme(
    elevation: 0,
    centerTitle: false,
    scrolledUnderElevation: 0,
    backgroundColor: ConstantColors.dark,
    surfaceTintColor: ConstantColors.dark,
    iconTheme:
        IconThemeData(color: ConstantColors.black, size: ConstantSizes.iconMd),
    actionsIconTheme:
        IconThemeData(color: ConstantColors.white, size: ConstantSizes.iconMd),
    titleTextStyle: TextStyle(
        fontSize: 18.0,
        fontWeight: FontWeight.w600,
        color: ConstantColors.white,
        fontFamily: 'SFProDisplay'),
  );
}
