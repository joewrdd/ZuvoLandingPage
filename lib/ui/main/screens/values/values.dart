import 'package:flutter/widgets.dart';
import 'package:zuvo_landingpage/common/widgets/layouts/site_layout.dart';
import 'package:zuvo_landingpage/ui/main/screens/values/responsive/desktop.dart';
import 'package:zuvo_landingpage/ui/main/screens/values/responsive/mobile.dart';
import 'package:zuvo_landingpage/ui/main/screens/values/responsive/tablet.dart';

class ValuesScreen extends StatelessWidget {
  const ValuesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const SiteLayout(
      desktop: ValuesDesktopScreen(),
      tablet: ValuesTabletScreen(),
      mobile: ValuesMobileScreen(),
    );
  }
}
