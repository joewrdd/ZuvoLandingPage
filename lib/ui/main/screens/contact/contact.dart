import 'package:flutter/widgets.dart';
import 'package:zuvo_landingpage/common/widgets/layouts/site_layout.dart';
import 'package:zuvo_landingpage/ui/main/screens/contact/responsive/desktop.dart';
import 'package:zuvo_landingpage/ui/main/screens/contact/responsive/mobile.dart';
import 'package:zuvo_landingpage/ui/main/screens/contact/responsive/tablet.dart';

class ContactScreen extends StatelessWidget {
  const ContactScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const SiteLayout(
      desktop: ContactDesktopScreen(),
      tablet: ContactTabletScreen(),
      mobile: ContactMobileScreen(),
    );
  }
}
