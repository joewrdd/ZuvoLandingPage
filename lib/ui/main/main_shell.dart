import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:zuvo_landingpage/common/widgets/responsive/responsive_design.dart';
import 'package:zuvo_landingpage/ui/main/screens/contact/responsive/desktop.dart';
import 'package:zuvo_landingpage/ui/main/screens/contact/responsive/mobile.dart';
import 'package:zuvo_landingpage/ui/main/screens/contact/responsive/tablet.dart';
import 'package:zuvo_landingpage/ui/main/screens/home/responsive/desktop.dart';
import 'package:zuvo_landingpage/ui/main/screens/home/responsive/mobile.dart';
import 'package:zuvo_landingpage/ui/main/screens/home/responsive/tablet.dart';
import 'package:zuvo_landingpage/ui/main/screens/values/responsive/desktop.dart';
import 'package:zuvo_landingpage/ui/main/screens/values/responsive/mobile.dart';
import 'package:zuvo_landingpage/ui/main/screens/values/responsive/tablet.dart';
import 'package:zuvo_landingpage/ui/navigation/nav.dart';
import 'package:zuvo_landingpage/ui/navigation/footer.dart';
import 'package:zuvo_landingpage/ui/navigation/nav_controller.dart';
import 'package:zuvo_landingpage/routes/routes.dart';

class MainShell extends StatelessWidget {
  const MainShell({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          const TopNavigationBar(),
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                children: [
                  _buildShellContent(),
                  const Footer(),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildShellContent() {
    final controller = Get.find<NavBarController>();

    return Obx(() {
      switch (controller.selectedRoute.value) {
        case CustomRoutes.values:
          return const ResponsiveDesign(
            desktop: ValuesDesktopScreen(),
            tablet: ValuesTabletScreen(),
            mobile: ValuesMobileScreen(),
          );
        case CustomRoutes.contact:
          return const ResponsiveDesign(
            desktop: ContactDesktopScreen(),
            tablet: ContactTabletScreen(),
            mobile: ContactMobileScreen(),
          );
        case CustomRoutes.home:
        default:
          return const ResponsiveDesign(
            desktop: HomeDesktopScreen(),
            tablet: HomeTabletScreen(),
            mobile: HomeMobileScreen(),
          );
      }
    });
  }
}
