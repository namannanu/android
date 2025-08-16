import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

class OnBoardingController extends GetxController {
  static OnBoardingController get instance => Get.find();

  final pageController = PageController();
  RxInt currentPage = 0.obs;

  // Update page indicator when page changes
  void updatePageIndicator(int index) => currentPage.value = index;

  // Navigate to specific page when dot is clicked
  void dotNavigatorClick(int index) {
    currentPage.value = index;
    pageController.jumpToPage(index);
  }

  void nextPage() {
    if (currentPage.value == 2) {
      // Navigate to main app
      Get.offAllNamed('/login');
    } else {
      int page = currentPage.value + 1;
      pageController.jumpToPage(page);
    }
  }

  void skipPage() {
    // Navigate to main app
    Get.offAllNamed('/login');
  }
}
