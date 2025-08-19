import 'package:get/get.dart';
import 'package:zuvo_landingpage/utils/helpers/network_manager.dart';
import 'package:zuvo_landingpage/ui/navigation/nav_controller.dart';
import 'package:zuvo_landingpage/ui/auth/controllers/user_con/user_controller.dart';
import 'package:zuvo_landingpage/ui/navigation/footer_controller.dart';

class GeneralBindings extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => CustomNetworkManager(), fenix: true);
    Get.lazyPut(() => NavBarController(), fenix: true);
    Get.lazyPut(() => FooterController(), fenix: true);
    Get.lazyPut(() => UserController(), fenix: true);
  }
}
