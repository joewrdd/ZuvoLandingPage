import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

/// A circular loader widget with customizable foreground and background colors.
/// TODO: Add Animation Field
class CustomLoaderAnimation extends StatelessWidget {
  const CustomLoaderAnimation({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Center(child: Lottie.asset('', height: 200, width: 200));
  }
}
