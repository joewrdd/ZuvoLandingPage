import 'package:get/get.dart';

class HomeController extends GetxController {
  static HomeController get instance => Get.find();

  final RxBool shouldAnimateNumbers = false.obs;
  final RxBool hasAnimatedNumbers = false.obs;

  void triggerNumbersAnimation() {
    if (!hasAnimatedNumbers.value) {
      shouldAnimateNumbers.value = true;
      hasAnimatedNumbers.value = true;
    }
  }

  void resetAnimationState() {
    shouldAnimateNumbers.value = false;
    hasAnimatedNumbers.value = false;
  }
}
