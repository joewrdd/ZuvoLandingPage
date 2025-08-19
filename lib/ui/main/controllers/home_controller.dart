import 'package:get/get.dart';
import 'package:zuvo_landingpage/ui/main/screens/home/data/home_comments_data.dart';

class HomeController extends GetxController {
  static HomeController get instance => Get.find();

  final RxBool shouldAnimateNumbers = false.obs;
  final RxBool hasAnimatedNumbers = false.obs;
  
  final RxInt currentTestimonialPage = 0.obs;
  final RxBool isTestimonialAnimating = false.obs;
  
  List<HomeCommentsData> get allTestimonials => HomeCommentsData.homeCommentsData;
  
  List<HomeCommentsData> get currentTestimonials {
    final startIndex = currentTestimonialPage.value * 3;
    final endIndex = (startIndex + 3).clamp(0, allTestimonials.length);
    return allTestimonials.sublist(startIndex, endIndex);
  }
  
  int get totalPages => (allTestimonials.length / 3).ceil();
  
  bool get canGoNext => currentTestimonialPage.value < totalPages - 1;
  
  bool get canGoPrevious => currentTestimonialPage.value > 0;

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
  
  void nextTestimonials() {
    if (canGoNext && !isTestimonialAnimating.value) {
      isTestimonialAnimating.value = true;
      currentTestimonialPage.value++;
      
      Future.delayed(const Duration(milliseconds: 300), () {
        isTestimonialAnimating.value = false;
      });
    }
  }
  
  void previousTestimonials() {
    if (canGoPrevious && !isTestimonialAnimating.value) {
      isTestimonialAnimating.value = true;
      currentTestimonialPage.value--;
      
      Future.delayed(const Duration(milliseconds: 300), () {
        isTestimonialAnimating.value = false;
      });
    }
  }
}
