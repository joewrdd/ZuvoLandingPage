import 'package:zuvo_landingpage/utils/constants/sizes.dart';
import 'package:flutter/widgets.dart';

//----- Responsive Design Widget For The Overall Layout Of The Site -----
class ResponsiveDesign extends StatelessWidget {
  const ResponsiveDesign(
      {super.key,
      required this.desktop,
      required this.tablet,
      required this.mobile});

  final Widget desktop;
  final Widget tablet;
  final Widget mobile;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        if (constraints.maxWidth >= ConstantSizes.desktopScreenSize) {
          return desktop;
        } else if (constraints.maxWidth < ConstantSizes.desktopScreenSize &&
            constraints.maxWidth >= ConstantSizes.tabletScreenSize) {
          return tablet;
        } else {
          return mobile;
        }
      },
    );
  }
}
