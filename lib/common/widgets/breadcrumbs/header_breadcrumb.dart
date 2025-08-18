import 'package:zuvo_landingpage/common/widgets/texts/page_heading.dart';
import 'package:zuvo_landingpage/routes/routes.dart';
import 'package:zuvo_landingpage/utils/constants/sizes.dart';
import 'package:zuvo_landingpage/utils/helpers/helper_functions.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';

class CustomBreadcrumbHeading extends StatelessWidget {
  const CustomBreadcrumbHeading({
    super.key,
    required this.heading,
    required this.breadcrumbItems,
    this.returnToPreviousPage = false,
  });

  // Heading For The Page
  final String heading;

  // List Of Breadcrumb Items Representing The Page Path
  final List<String> breadcrumbItems;

  // Flag Indicating If The Breadcrumb Should Return To The Previous Page
  final bool returnToPreviousPage;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // BreadCrumb Trail
        Row(
          children: [
            // Dashboard Link
            InkWell(
              onTap: () => Get.offAllNamed(CustomRoutes.dashboard),
              child: Padding(
                padding: const EdgeInsets.all(ConstantSizes.xs),
                child: Text(
                  'Dashboard',
                  style: Theme.of(context)
                      .textTheme
                      .bodySmall!
                      .apply(fontWeightDelta: -1),
                ),
              ),
            ),
            for (int i = 0; i < breadcrumbItems.length; i++)
              Row(
                children: [
                  const Text('/'), // Separator
                  InkWell(
                    // Last Item Should Not Be Clickable
                    onTap: i == breadcrumbItems.length - 1
                        ? null
                        : () => Get.toNamed(breadcrumbItems[i]),
                    child: Padding(
                      padding: const EdgeInsets.all(ConstantSizes.xs),
                      // Format Breadcrumb Item: Capitalize First Letter & Remove '/'
                      child: Text(
                        i == breadcrumbItems.length - 1
                            ? CustomHelperFunctions.capitalize(
                                breadcrumbItems[i])
                            : CustomHelperFunctions.capitalize(
                                breadcrumbItems[i].substring(1)),
                        style: Theme.of(context)
                            .textTheme
                            .bodySmall!
                            .apply(fontWeightDelta: -1),
                      ),
                    ),
                  ),
                ],
              ),
          ],
        ),
        const SizedBox(
          height: ConstantSizes.sm,
        ),
        // Heading Of The Page
        Row(
          children: [
            if (returnToPreviousPage)
              IconButton(
                onPressed: () => Get.back(),
                icon: const Icon(
                  Iconsax.arrow_left,
                ),
              ),
            if (returnToPreviousPage)
              const SizedBox(width: ConstantSizes.spaceBtwItems),
            CustomPageHeading(heading: heading),
          ],
        ),
      ],
    );
  }
}
