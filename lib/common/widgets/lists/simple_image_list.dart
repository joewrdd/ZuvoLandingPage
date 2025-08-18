import 'package:zuvo_landingpage/common/models/image_model.dart';
import 'package:zuvo_landingpage/common/widgets/images/custom_rounded_image.dart';
import 'package:zuvo_landingpage/utils/constants/colors.dart';
import 'package:zuvo_landingpage/utils/constants/sizes.dart';
import 'package:zuvo_landingpage/utils/constants/enums.dart';
import 'package:flutter/material.dart';

class SimpleImageList extends StatelessWidget {
  const SimpleImageList({super.key, required this.image});

  final ImageModel image;

  @override
  Widget build(BuildContext context) {
    return CustomRoundedImage(
      width: 140,
      height: 140,
      padding: ConstantSizes.sm,
      image: image.url,
      imageType: ImageType.network,
      margin: ConstantSizes.spaceBtwItems / 2,
      backgroundColor: ConstantColors.primaryBackground,
    );
  }
}
