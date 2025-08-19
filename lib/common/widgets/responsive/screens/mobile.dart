import 'package:flutter/material.dart';
import 'package:zuvo_landingpage/ui/navigation/nav.dart';
import 'package:zuvo_landingpage/ui/navigation/footer.dart';

/// Mobile Layout with Top Navigation Bar
/// Template layout that can be customized per app
class MobileLayout extends StatelessWidget {
  const MobileLayout({
    super.key,
    this.body,
    this.topNavBar,
  });

  final Widget? body;
  final Widget? topNavBar;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          // Top Navigation Bar (shows mobile menu button)
          topNavBar ?? const TopNavigationBar(),

          // Main Content Area with Footer
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                children: [
                  body ?? const SizedBox(),
                  const Footer(),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
