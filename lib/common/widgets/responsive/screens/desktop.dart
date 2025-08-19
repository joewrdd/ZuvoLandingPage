import 'package:flutter/material.dart';
import 'package:zuvo_landingpage/ui/navigation/nav.dart';
import 'package:zuvo_landingpage/ui/navigation/footer.dart';

/// Desktop Layout with Top Navigation Bar
/// Template layout that can be customized per app
class DesktopLayout extends StatelessWidget {
  const DesktopLayout({
    super.key,
    this.body,
    this.topNavBar,
    this.useSidebar = false,
  });

  final Widget? body;
  final Widget? topNavBar;
  final bool useSidebar;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          topNavBar ?? const TopNavigationBar(),
          // Main Content Area
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                children: [
                  useSidebar
                      ? Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // Optional Sidebar (can be enabled per app)
                            Container(
                              width: 250,
                              color: Colors.grey[100],
                              child: const Center(
                                child: Text('Sidebar Area'),
                              ),
                            ),
                            // Main Body
                            Expanded(child: body ?? const SizedBox()),
                          ],
                        )
                      : body ?? const SizedBox(),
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
