import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:zuvo_landingpage/routes/routes.dart';
import 'package:zuvo_landingpage/ui/navigation/nav_controller.dart';

class RouteObserver extends GetObserver {
  @override
  void didPop(Route<dynamic>? route, Route<dynamic>? previousRoute) {
    final navBarController = Get.put(NavBarController());

    if (previousRoute?.settings.name != null) {
      final routeName = previousRoute!.settings.name!;

      if (CustomRoutes.navMenuItems.contains(routeName)) {
        navBarController.setSelectedRoute(routeName);
      }
    }
  }

  @override
  void didPush(Route<dynamic>? route, Route<dynamic>? previousRoute) {
    final navBarController = Get.put(NavBarController());

    if (route?.settings.name != null) {
      final routeName = route!.settings.name!;

      if (CustomRoutes.navMenuItems.contains(routeName)) {
        navBarController.setSelectedRoute(routeName);
      }
    }
  }

  @override
  void didReplace({Route<dynamic>? newRoute, Route<dynamic>? oldRoute}) {
    final navBarController = Get.put(NavBarController());

    if (newRoute?.settings.name != null) {
      final routeName = newRoute!.settings.name!;

      if (CustomRoutes.navMenuItems.contains(routeName)) {
        navBarController.setSelectedRoute(routeName);
      }
    }
  }

  @override
  void didRemove(Route<dynamic> route, Route<dynamic>? previousRoute) {
    final navBarController = Get.put(NavBarController());

    if (previousRoute?.settings.name != null) {
      final routeName = previousRoute!.settings.name!;

      if (CustomRoutes.navMenuItems.contains(routeName)) {
        navBarController.setSelectedRoute(routeName);
      }
    }
  }
}
