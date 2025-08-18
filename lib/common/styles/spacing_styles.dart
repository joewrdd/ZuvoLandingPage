import 'package:flutter/material.dart';

import '../../utils/constants/sizes.dart';

class TSpacingStyle {
  static const EdgeInsetsGeometry paddingWithAppBarHeight = EdgeInsets.only(
    top: ConstantSizes.appBarHeight,
    left: ConstantSizes.defaultSpace,
    bottom: ConstantSizes.defaultSpace,
    right: ConstantSizes.defaultSpace,
  );
}
