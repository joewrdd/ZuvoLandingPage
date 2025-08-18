import 'package:get/get.dart';
import '../../routes/routes.dart';
import '../../utils/device/device_utility.dart';

class NavBarController extends GetxController {
  static NavBarController get instance => Get.find();

  final RxString selectedRoute = CustomRoutes.home.obs;
  final RxInt selectedIndex = 0.obs;
  final RxString hoveredRoute = ''.obs;

  void setSelectedRoute(String routeName) {
    selectedRoute.value = routeName;
    selectedIndex.value = _getIndexFromRoute(routeName);
  }

  void setSelectedIndex(int index) {
    if (index >= 0 && index < CustomRoutes.navMenuItems.length) {
      selectedIndex.value = index;
      selectedRoute.value = CustomRoutes.navMenuItems[index];
    }
  }

  void setHoveredRoute(String routeName) {
    hoveredRoute.value = routeName;
  }

  void clearHover() {
    hoveredRoute.value = '';
  }

  String get currentRoute => selectedRoute.value;
  int get currentIndex => selectedIndex.value;
  String get currentHoveredRoute => hoveredRoute.value;

  int _getIndexFromRoute(String routeName) {
    final index = CustomRoutes.navMenuItems.indexOf(routeName);
    return index != -1 ? index : 0;
  }

  bool isRouteSelected(String routeName) {
    return selectedRoute.value == routeName;
  }

  bool isIndexSelected(int index) {
    return selectedIndex.value == index;
  }

  bool isRouteHovered(String routeName) {
    return hoveredRoute.value == routeName;
  }

  void navigateToRoute(String routeName) {
    if (CustomRoutes.navMenuItems.contains(routeName)) {
      setSelectedRoute(routeName);
      Get.offAllNamed(routeName);
    }
  }

  void menuItemOnTap(String routeName) {
    if (!isRouteSelected(routeName)) {
      setSelectedRoute(routeName);

      if (CustomDeviceUtils.isMobileScreen(Get.context!)) {
        Get.back();
      }
      Get.toNamed(routeName);
    }
  }

  void initializeWithRoute(String? routeName) {
    if (routeName != null && CustomRoutes.navMenuItems.contains(routeName)) {
      setSelectedRoute(routeName);
    } else {
      setSelectedRoute(CustomRoutes.home);
    }
  }
}
