import 'package:flutter/material.dart';
import '../../constants/colors.dart';
import '../../constants/sizes.dart';

class CustomTextFormFieldTheme {
  CustomTextFormFieldTheme._();

  static InputDecorationTheme lightInputDecorationTheme = InputDecorationTheme(
    errorMaxLines: 3,
    prefixIconColor: ConstantColors.darkGrey,
    suffixIconColor: ConstantColors.darkGrey,
    // constraints: const BoxConstraints.expand(height: ConstantSizes.inputFieldHeight),
    labelStyle: const TextStyle().copyWith(
        fontSize: ConstantSizes.fontSizeMd,
        color: ConstantColors.textPrimary,
        fontFamily: 'SFProDisplay'),
    hintStyle: const TextStyle().copyWith(
        fontSize: ConstantSizes.fonConstantSizesm,
        color: ConstantColors.textSecondary,
        fontFamily: 'SFProDisplay'),
    errorStyle: const TextStyle()
        .copyWith(fontStyle: FontStyle.normal, fontFamily: 'SFProDisplay'),
    floatingLabelStyle: const TextStyle().copyWith(
        color: ConstantColors.textSecondary, fontFamily: 'SFProDisplay'),
    border: const OutlineInputBorder().copyWith(
      borderRadius: BorderRadius.circular(ConstantSizes.inputFieldRadius),
      borderSide:
          const BorderSide(width: 1, color: ConstantColors.borderPrimary),
    ),
    enabledBorder: const OutlineInputBorder().copyWith(
      borderRadius: BorderRadius.circular(ConstantSizes.inputFieldRadius),
      borderSide:
          const BorderSide(width: 1, color: ConstantColors.borderPrimary),
    ),
    focusedBorder: const OutlineInputBorder().copyWith(
      borderRadius: BorderRadius.circular(ConstantSizes.inputFieldRadius),
      borderSide:
          const BorderSide(width: 1, color: ConstantColors.borderSecondary),
    ),
    errorBorder: const OutlineInputBorder().copyWith(
      borderRadius: BorderRadius.circular(ConstantSizes.inputFieldRadius),
      borderSide: const BorderSide(width: 1, color: ConstantColors.error),
    ),
    focusedErrorBorder: const OutlineInputBorder().copyWith(
      borderRadius: BorderRadius.circular(ConstantSizes.inputFieldRadius),
      borderSide: const BorderSide(width: 2, color: ConstantColors.error),
    ),
  );

  static InputDecorationTheme darkInputDecorationTheme = InputDecorationTheme(
    errorMaxLines: 2,
    prefixIconColor: ConstantColors.darkGrey,
    suffixIconColor: ConstantColors.darkGrey,
    // constraints: const BoxConstraints.expand(height: ConstantSizes.inputFieldHeight),
    labelStyle: const TextStyle().copyWith(
        fontSize: ConstantSizes.fontSizeMd,
        color: ConstantColors.white,
        fontFamily: 'SFProDisplay'),
    hintStyle: const TextStyle().copyWith(
        fontSize: ConstantSizes.fonConstantSizesm,
        color: ConstantColors.white,
        fontFamily: 'SFProDisplay'),
    floatingLabelStyle: const TextStyle().copyWith(
        color: ConstantColors.white.withOpacity(0.8),
        fontFamily: 'SFProDisplay'),
    border: const OutlineInputBorder().copyWith(
      borderRadius: BorderRadius.circular(ConstantSizes.inputFieldRadius),
      borderSide: const BorderSide(width: 1, color: ConstantColors.darkGrey),
    ),
    enabledBorder: const OutlineInputBorder().copyWith(
      borderRadius: BorderRadius.circular(ConstantSizes.inputFieldRadius),
      borderSide: const BorderSide(width: 1, color: ConstantColors.darkGrey),
    ),
    focusedBorder: const OutlineInputBorder().copyWith(
      borderRadius: BorderRadius.circular(ConstantSizes.inputFieldRadius),
      borderSide: const BorderSide(width: 1, color: ConstantColors.white),
    ),
    errorBorder: const OutlineInputBorder().copyWith(
      borderRadius: BorderRadius.circular(ConstantSizes.inputFieldRadius),
      borderSide: const BorderSide(width: 1, color: ConstantColors.error),
    ),
    focusedErrorBorder: const OutlineInputBorder().copyWith(
      borderRadius: BorderRadius.circular(ConstantSizes.inputFieldRadius),
      borderSide: const BorderSide(width: 2, color: ConstantColors.error),
    ),
  );
}
