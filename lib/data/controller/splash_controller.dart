import 'package:get/get.dart';
import 'package:my_grocery/route/app_route.dart';

class SplashController extends GetxController {
  void navigateToNextScreen() {
    Future.delayed(const Duration(seconds: 2), () {
      Get.offNamed(AppRoutes.navigate); // Prevents back navigation
    });
  }
}
