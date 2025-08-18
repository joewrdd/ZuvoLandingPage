import 'package:zuvo_landingpage/common/models/image_model.dart';
import 'package:zuvo_landingpage/common/widgets/images/custom_rounded_image.dart';
import 'package:zuvo_landingpage/utils/constants/colors.dart';
import 'package:zuvo_landingpage/utils/constants/sizes.dart';
import 'package:zuvo_landingpage/utils/constants/enums.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ListWithCheckbox extends StatelessWidget {
  const ListWithCheckbox({
    super.key,
    required this.image,
    required this.onChanged,
  });

  final ImageModel image;
  final void Function(bool?)? onChanged;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        CustomRoundedImage(
          width: 140,
          height: 140,
          padding: ConstantSizes.sm,
          image: image.url,
          imageType: ImageType.network,
          margin: ConstantSizes.spaceBtwItems / 2,
          backgroundColor: ConstantColors.primaryBackground,
        ),
        Positioned(
          top: ConstantSizes.md,
          right: ConstantSizes.md,
          child: Obx(
            () => Checkbox(
              value: image.isSelected.value,
              onChanged: onChanged,
            ),
          ),
        ),
      ],
    );
  }
}
