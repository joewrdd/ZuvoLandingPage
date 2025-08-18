import 'package:flutter/material.dart';
import 'package:zuvo_landingpage/ui/navigation/nav.dart';

/// Tablet Layout with Top Navigation Bar
/// Template layout that can be customized per app
class TabletLayout extends StatelessWidget {
  const TabletLayout({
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
          // Top Navigation Bar
          topNavBar ?? const TopNavigationBar(),

          // Main Content Area
          Expanded(
            child: body ?? const SizedBox(),
          ),
        ],
      ),
    );
  }
}
