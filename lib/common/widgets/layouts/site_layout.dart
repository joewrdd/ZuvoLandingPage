import 'package:zuvo_landingpage/common/widgets/responsive/responsive_design.dart';
import 'package:zuvo_landingpage/common/widgets/responsive/screens/desktop.dart';
import 'package:zuvo_landingpage/common/widgets/responsive/screens/mobile.dart';
import 'package:zuvo_landingpage/common/widgets/responsive/screens/tablet.dart';
import 'package:flutter/material.dart';

//----- Template For The Overall Layout Of The Site, Responsive To Screen Sizes -----
class SiteLayout extends StatelessWidget {
  const SiteLayout({
    super.key,
    this.desktop,
    this.tablet,
    this.mobile,
    this.useLayout = true,
    this.topNavBar,
    this.useSidebar = false,
  });

  final Widget? desktop;
  final Widget? tablet;
  final Widget? mobile;

  //----- Whether To Use The Layout Or Not -----
  final bool useLayout;

  //----- Custom Top Navigation Bar -----
  final Widget? topNavBar;

  //----- Whether To Use Sidebar (Desktop Only) -----
  final bool useSidebar;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ResponsiveDesign(
        desktop: useLayout
            ? DesktopLayout(
                body: desktop,
                topNavBar: topNavBar,
                useSidebar: useSidebar,
              )
            : desktop ?? Container(),
        tablet: useLayout
            ? TabletLayout(
                body: tablet ?? desktop,
                topNavBar: topNavBar,
              )
            : tablet ?? desktop ?? Container(),
        mobile: useLayout
            ? MobileLayout(
                body: mobile ?? tablet ?? desktop,
                topNavBar: topNavBar,
              )
            : mobile ?? tablet ?? desktop ?? Container(),
      ),
    );
  }
}
