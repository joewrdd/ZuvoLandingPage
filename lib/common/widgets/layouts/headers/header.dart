import 'package:zuvo_landingpage/common/widgets/images/custom_rounded_image.dart';
import 'package:zuvo_landingpage/common/widgets/shimmers/shimmer.dart';
import 'package:zuvo_landingpage/ui/auth/controllers/user_con/user_controller.dart';
import 'package:zuvo_landingpage/utils/constants/colors.dart';
import 'package:zuvo_landingpage/utils/constants/enums.dart';
import 'package:zuvo_landingpage/utils/constants/images.dart';
import 'package:zuvo_landingpage/utils/constants/sizes.dart';
import 'package:zuvo_landingpage/utils/device/device_utility.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';

class CustomHeader extends StatelessWidget implements PreferredSizeWidget {
  const CustomHeader({super.key, this.scaffoldKey});

  //----- Global Key To Access The Scaffold State -----
  final GlobalKey<ScaffoldState>? scaffoldKey;

  @override
  Widget build(BuildContext context) {
    final userController = Get.find<UserController>();
    return Container(
      decoration: const BoxDecoration(
        color: ConstantColors.white,
        border: Border(
          bottom: BorderSide(color: ConstantColors.grey, width: 1),
        ),
      ),
      padding: const EdgeInsets.symmetric(
          horizontal: ConstantSizes.md, vertical: ConstantSizes.sm),
      child: AppBar(
        // Mobile Menu Icon
        leading: !CustomDeviceUtils.isDesktopScreen(context)
            ? IconButton(
                onPressed: () => scaffoldKey?.currentState?.openDrawer(),
                icon: const Icon(Iconsax.menu),
              )
            : null,
        // Search Field
        title: CustomDeviceUtils.isDesktopScreen(context)
            ? SizedBox(
                width: 400,
                child: TextFormField(
                  decoration: const InputDecoration(
                    prefixIcon: Icon(Iconsax.search_normal),
                    hintText: 'Search...',
                  ),
                ),
              )
            : null,
        // Action (Right Side)
        actions: [
          // Mobile Search Field
          if (!CustomDeviceUtils.isDesktopScreen(context))
            IconButton(
              onPressed: () {},
              icon: const Icon(Iconsax.search_normal),
            ),

          // Notifications Icon
          IconButton(
            onPressed: () {},
            icon: const Icon(Iconsax.notification),
          ),
          const SizedBox(
            width: ConstantSizes.spaceBtwItems / 2,
          ),

          // User Data
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Profile Picture
              Obx(
                () {
                  return CustomRoundedImage(
                    imageType: userController.user.value.hasAvatar
                        ? ImageType.network
                        : ImageType.asset,
                    image: userController.user.value.hasAvatar
                        ? userController.user.value.effectiveAvatarUrl
                        : ConstantImages.user,
                    width: 48,
                    height: 48,
                  );
                },
              ),
              const SizedBox(
                width: ConstantSizes.sm,
              ),

              // Name & Email
              if (!CustomDeviceUtils.isMobileScreen(context))
                Obx(
                  () => Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      userController.isLoading.value
                          ? const CustomShimmerEffect(width: 50, height: 13)
                          : Text(
                              userController.user.value.displayName,
                              style: Theme.of(context).textTheme.titleLarge,
                            ),
                      userController.isLoading.value
                          ? const CustomShimmerEffect(width: 50, height: 13)
                          : Text(
                              userController.user.value.email,
                              style: Theme.of(context).textTheme.labelMedium,
                            ),
                    ],
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }

  @override
  Size get preferredSize =>
      Size.fromHeight(CustomDeviceUtils.getAppBarHeight() + 15);
}
