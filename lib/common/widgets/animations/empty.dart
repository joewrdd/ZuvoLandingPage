import 'package:zuvo_landingpage/common/widgets/loaders/animation_loader.dart';
import 'package:zuvo_landingpage/utils/constants/sizes.dart';
import 'package:flutter/material.dart';

/* -- Empty Animation Widget -- */
// TODO: Add Animation Field
class EmptyAnimationWidget extends StatelessWidget {
  const EmptyAnimationWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(
        vertical: ConstantSizes.lg * 3,
      ),
      child: CustomAnimationLoaderWidget(
        width: 280,
        height: 280,
        text: 'Select A Folder To Upload Images',
        animation: '',
        style: Theme.of(context).textTheme.titleLarge,
      ),
    );
  }
}
