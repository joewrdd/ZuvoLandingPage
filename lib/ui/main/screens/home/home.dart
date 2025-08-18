import 'package:flutter/material.dart';
import 'package:zuvo_landingpage/common/widgets/layouts/site_layout.dart';
import 'responsive/desktop.dart';
import 'responsive/mobile.dart';
import 'responsive/tablet.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const SiteLayout(
      desktop: HomeDesktopScreen(),
      tablet: HomeTabletScreen(),
      mobile: HomeMobileScreen(),
    );
  }
}
