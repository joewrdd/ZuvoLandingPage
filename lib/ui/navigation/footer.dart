import 'package:flutter/material.dart';
import 'package:flutter_lucide/flutter_lucide.dart';
import 'package:get/get.dart';
import 'package:zuvo_landingpage/routes/routes.dart';
import 'package:zuvo_landingpage/ui/navigation/footer_controller.dart';
import 'package:zuvo_landingpage/utils/constants/colors.dart';
import 'package:zuvo_landingpage/utils/constants/images.dart';
import 'package:zuvo_landingpage/utils/constants/sizes.dart';
import 'package:zuvo_landingpage/utils/device/device_utility.dart';

class Footer extends StatelessWidget {
  const Footer({super.key});

  @override
  Widget build(BuildContext context) {
    if (CustomDeviceUtils.isDesktopScreen(context)) {
      return const DesktopFooter();
    } else if (CustomDeviceUtils.isTabletScreen(context)) {
      return const TabletFooter();
    } else {
      return const MobileFooter();
    }
  }
}

class DesktopFooter extends StatelessWidget {
  const DesktopFooter({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<FooterController>();
    const footerData = FooterController.footerData;

    return Container(
      width: double.infinity,
      color: ConstantColors.dark,
      child: Padding(
        padding: const EdgeInsets.only(
          left: 64.0,
          right: 64.0,
          top: 48.0,
          bottom: ConstantSizes.lg,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Logo Section
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    GestureDetector(
                      onTap: () => Get.offAllNamed(CustomRoutes.home),
                      child: Row(
                        children: [
                          Image.asset(
                            ConstantImages.appLogoIcon,
                            width: 60,
                            height: 60,
                          ),
                          const SizedBox(width: ConstantSizes.sm),
                          Image.asset(
                            ConstantImages.appLogoName,
                            width: 180,
                            height: 60,
                            color: ConstantColors.primary,
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: ConstantSizes.lg),
                    _buildSocialMedia(controller),
                  ],
                ),
                const SizedBox(width: 48.0),
                // Footer Sections
                Expanded(
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: (footerData['sections']
                            as List<Map<String, dynamic>>)
                        .map((section) => Expanded(
                              child: _buildDesktopSection(section, controller),
                            ))
                        .toList(),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 48.0),
            _buildCopyright(),
          ],
        ),
      ),
    );
  }

  Widget _buildDesktopSection(
      Map<String, dynamic> section, FooterController controller) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          section['heading'] as String,
          style: const TextStyle(
            color: ConstantColors.primary,
            fontSize: 18,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: ConstantSizes.md),
        ...(section['links'] as List<Map<String, dynamic>>).map(
          (link) => _buildFooterLink(
            link['label'] as String,
            link['href'] as String,
            controller,
          ),
        ),
      ],
    );
  }

  Widget _buildSocialMedia(FooterController controller) {
    final socialMedia = FooterController.footerData['socialMedia']
        as List<Map<String, dynamic>>;

    return Row(
      children: socialMedia.map((social) {
        return Padding(
          padding: const EdgeInsets.only(right: ConstantSizes.md),
          child: Obx(() => MouseRegion(
                cursor: SystemMouseCursors.click,
                onEnter: (_) =>
                    controller.setHoveredLink(social['platform'] as String),
                onExit: (_) => controller.clearHover(),
                child: GestureDetector(
                  onTap: () =>
                      controller.handleLinkTap(social['href'] as String),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    padding: const EdgeInsets.all(ConstantSizes.sm),
                    decoration: BoxDecoration(
                      color:
                          controller.isLinkHovered(social['platform'] as String)
                              ? ConstantColors.primary.withValues(alpha: 0.2)
                              : Colors.transparent,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Icon(
                      _getSocialIcon(social['platform'] as String),
                      color: ConstantColors.white,
                      size: 24,
                    ),
                  ),
                ),
              )),
        );
      }).toList(),
    );
  }

  Widget _buildFooterLink(
      String label, String href, FooterController controller) {
    return Padding(
      padding: const EdgeInsets.only(bottom: ConstantSizes.sm),
      child: Obx(() => MouseRegion(
            cursor: SystemMouseCursors.click,
            onEnter: (_) => controller.setHoveredLink(href),
            onExit: (_) => controller.clearHover(),
            child: GestureDetector(
              onTap: () => controller.handleLinkTap(href),
              child: AnimatedDefaultTextStyle(
                duration: const Duration(milliseconds: 200),
                style: TextStyle(
                  color: controller.isLinkHovered(href)
                      ? ConstantColors.primary
                      : ConstantColors.white.withValues(alpha: 0.8),
                  fontSize: 16,
                  fontWeight: FontWeight.w400,
                ),
                child: Text(label),
              ),
            ),
          )),
    );
  }

  Widget _buildCopyright() {
    final legal = FooterController.footerData['legal'] as Map<String, dynamic>;

    return Container(
      padding: const EdgeInsets.only(top: ConstantSizes.lg),
      decoration: BoxDecoration(
        border: Border(
          top: BorderSide(
            color: ConstantColors.white.withValues(alpha: 0.2),
            width: 1,
          ),
        ),
      ),
      child: Text(
        legal['text'] as String,
        style: TextStyle(
          color: ConstantColors.white.withValues(alpha: 0.6),
          fontSize: 14,
          fontWeight: FontWeight.w300,
        ),
      ),
    );
  }

  IconData _getSocialIcon(String platform) {
    switch (platform.toLowerCase()) {
      case 'facebook':
        return LucideIcons.facebook;
      case 'instagram':
        return LucideIcons.instagram;
      case 'x (twitter)':
        return LucideIcons.twitter;
      case 'youtube':
        return LucideIcons.youtube;
      case 'linkedin':
        return LucideIcons.linkedin;
      default:
        return LucideIcons.globe;
    }
  }
}

class TabletFooter extends StatelessWidget {
  const TabletFooter({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<FooterController>();
    const footerData = FooterController.footerData;

    return Container(
      width: double.infinity,
      color: ConstantColors.dark,
      child: Padding(
        padding: const EdgeInsets.all(ConstantSizes.xl),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // Logo
            GestureDetector(
              onTap: () => Get.offAllNamed(CustomRoutes.home),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Image.asset(
                    ConstantImages.appLogoIcon,
                    width: 50,
                    height: 50,
                  ),
                  const SizedBox(width: ConstantSizes.sm),
                  Image.asset(
                    ConstantImages.appLogoName,
                    width: 150,
                    height: 50,
                    color: ConstantColors.primary,
                  ),
                ],
              ),
            ),
            const SizedBox(height: ConstantSizes.xl),

            // Footer Sections in 2 columns
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: _buildTabletSection(
                    (footerData['sections'] as List<Map<String, dynamic>>)[0],
                    controller,
                  ),
                ),
                const SizedBox(width: ConstantSizes.xl),
                Expanded(
                  child: Column(
                    children: [
                      _buildTabletSection(
                        (footerData['sections']
                            as List<Map<String, dynamic>>)[1],
                        controller,
                      ),
                      const SizedBox(height: ConstantSizes.xl),
                      _buildTabletSection(
                        (footerData['sections']
                            as List<Map<String, dynamic>>)[2],
                        controller,
                      ),
                    ],
                  ),
                ),
              ],
            ),

            const SizedBox(height: ConstantSizes.xl),
            _buildSocialMedia(controller),
            const SizedBox(height: ConstantSizes.lg),
            _buildCopyright(),
          ],
        ),
      ),
    );
  }

  Widget _buildTabletSection(
      Map<String, dynamic> section, FooterController controller) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          section['heading'] as String,
          style: const TextStyle(
            color: ConstantColors.primary,
            fontSize: 16,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: ConstantSizes.sm),
        ...(section['links'] as List<Map<String, dynamic>>).map(
          (link) => _buildFooterLink(
            link['label'] as String,
            link['href'] as String,
            controller,
          ),
        ),
      ],
    );
  }

  Widget _buildSocialMedia(FooterController controller) {
    final socialMedia = FooterController.footerData['socialMedia']
        as List<Map<String, dynamic>>;

    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: socialMedia.map((social) {
        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: ConstantSizes.sm),
          child: Obx(() => MouseRegion(
                cursor: SystemMouseCursors.click,
                onEnter: (_) =>
                    controller.setHoveredLink(social['platform'] as String),
                onExit: (_) => controller.clearHover(),
                child: GestureDetector(
                  onTap: () =>
                      controller.handleLinkTap(social['href'] as String),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    padding: const EdgeInsets.all(ConstantSizes.sm),
                    decoration: BoxDecoration(
                      color:
                          controller.isLinkHovered(social['platform'] as String)
                              ? ConstantColors.primary.withValues(alpha: 0.2)
                              : Colors.transparent,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Icon(
                      _getSocialIcon(social['platform'] as String),
                      color: ConstantColors.white,
                      size: 20,
                    ),
                  ),
                ),
              )),
        );
      }).toList(),
    );
  }

  Widget _buildFooterLink(
      String label, String href, FooterController controller) {
    return Padding(
      padding: const EdgeInsets.only(bottom: ConstantSizes.xs),
      child: Obx(() => MouseRegion(
            cursor: SystemMouseCursors.click,
            onEnter: (_) => controller.setHoveredLink(href),
            onExit: (_) => controller.clearHover(),
            child: GestureDetector(
              onTap: () => controller.handleLinkTap(href),
              child: AnimatedDefaultTextStyle(
                duration: const Duration(milliseconds: 200),
                style: TextStyle(
                  color: controller.isLinkHovered(href)
                      ? ConstantColors.primary
                      : ConstantColors.white.withValues(alpha: 0.8),
                  fontSize: 14,
                  fontWeight: FontWeight.w400,
                ),
                child: Text(label),
              ),
            ),
          )),
    );
  }

  Widget _buildCopyright() {
    final legal = FooterController.footerData['legal'] as Map<String, dynamic>;

    return Container(
      padding: const EdgeInsets.only(top: ConstantSizes.md),
      decoration: BoxDecoration(
        border: Border(
          top: BorderSide(
            color: ConstantColors.white.withValues(alpha: 0.2),
            width: 1,
          ),
        ),
      ),
      child: Text(
        legal['text'] as String,
        textAlign: TextAlign.center,
        style: TextStyle(
          color: ConstantColors.white.withValues(alpha: 0.6),
          fontSize: 12,
          fontWeight: FontWeight.w300,
        ),
      ),
    );
  }

  IconData _getSocialIcon(String platform) {
    switch (platform.toLowerCase()) {
      case 'facebook':
        return LucideIcons.facebook;
      case 'instagram':
        return LucideIcons.instagram;
      case 'x (twitter)':
        return LucideIcons.twitter;
      case 'youtube':
        return LucideIcons.youtube;
      case 'linkedin':
        return LucideIcons.linkedin;
      default:
        return LucideIcons.globe;
    }
  }
}

class MobileFooter extends StatelessWidget {
  const MobileFooter({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<FooterController>();
    const footerData = FooterController.footerData;

    return Container(
      width: double.infinity,
      color: ConstantColors.dark,
      child: Padding(
        padding: const EdgeInsets.all(ConstantSizes.lg),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // Logo
            GestureDetector(
              onTap: () => Get.offAllNamed(CustomRoutes.home),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Image.asset(
                    ConstantImages.appLogoIcon,
                    width: 40,
                    height: 40,
                  ),
                  const SizedBox(width: ConstantSizes.sm),
                  Image.asset(
                    ConstantImages.appLogoName,
                    width: 120,
                    height: 40,
                    color: ConstantColors.primary,
                  ),
                ],
              ),
            ),
            const SizedBox(height: ConstantSizes.lg),

            // Footer Sections - Single column
            ...(footerData['sections'] as List<Map<String, dynamic>>).map(
              (section) => Column(
                children: [
                  _buildMobileSection(section, controller),
                  const SizedBox(height: ConstantSizes.lg),
                ],
              ),
            ),

            _buildSocialMedia(controller),
            const SizedBox(height: ConstantSizes.lg),
            _buildCopyright(),
          ],
        ),
      ),
    );
  }

  Widget _buildMobileSection(
      Map<String, dynamic> section, FooterController controller) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Text(
          section['heading'] as String,
          style: const TextStyle(
            color: ConstantColors.primary,
            fontSize: 16,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: ConstantSizes.sm),
        ...(section['links'] as List<Map<String, dynamic>>).map(
          (link) => _buildFooterLink(
            link['label'] as String,
            link['href'] as String,
            controller,
          ),
        ),
      ],
    );
  }

  Widget _buildSocialMedia(FooterController controller) {
    final socialMedia = FooterController.footerData['socialMedia']
        as List<Map<String, dynamic>>;

    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: socialMedia.map((social) {
        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: ConstantSizes.xs),
          child: Obx(() => MouseRegion(
                cursor: SystemMouseCursors.click,
                onEnter: (_) =>
                    controller.setHoveredLink(social['platform'] as String),
                onExit: (_) => controller.clearHover(),
                child: GestureDetector(
                  onTap: () =>
                      controller.handleLinkTap(social['href'] as String),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    padding: const EdgeInsets.all(ConstantSizes.xs),
                    decoration: BoxDecoration(
                      color:
                          controller.isLinkHovered(social['platform'] as String)
                              ? ConstantColors.primary.withValues(alpha: 0.2)
                              : Colors.transparent,
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: Icon(
                      _getSocialIcon(social['platform'] as String),
                      color: ConstantColors.white,
                      size: 18,
                    ),
                  ),
                ),
              )),
        );
      }).toList(),
    );
  }

  Widget _buildFooterLink(
      String label, String href, FooterController controller) {
    return Padding(
      padding: const EdgeInsets.only(bottom: ConstantSizes.xs),
      child: Obx(() => MouseRegion(
            cursor: SystemMouseCursors.click,
            onEnter: (_) => controller.setHoveredLink(href),
            onExit: (_) => controller.clearHover(),
            child: GestureDetector(
              onTap: () => controller.handleLinkTap(href),
              child: AnimatedDefaultTextStyle(
                duration: const Duration(milliseconds: 200),
                style: TextStyle(
                  color: controller.isLinkHovered(href)
                      ? ConstantColors.primary
                      : ConstantColors.white.withValues(alpha: 0.8),
                  fontSize: 14,
                  fontWeight: FontWeight.w400,
                ),
                child: Text(
                  label,
                  textAlign: TextAlign.center,
                ),
              ),
            ),
          )),
    );
  }

  Widget _buildCopyright() {
    final legal = FooterController.footerData['legal'] as Map<String, dynamic>;

    return Container(
      padding: const EdgeInsets.only(top: ConstantSizes.md),
      decoration: BoxDecoration(
        border: Border(
          top: BorderSide(
            color: ConstantColors.white.withValues(alpha: 0.2),
            width: 1,
          ),
        ),
      ),
      child: Text(
        legal['text'] as String,
        textAlign: TextAlign.center,
        style: TextStyle(
          color: ConstantColors.white.withValues(alpha: 0.6),
          fontSize: 12,
          fontWeight: FontWeight.w300,
        ),
      ),
    );
  }

  IconData _getSocialIcon(String platform) {
    switch (platform.toLowerCase()) {
      case 'facebook':
        return LucideIcons.facebook;
      case 'instagram':
        return LucideIcons.instagram;
      case 'x (twitter)':
        return LucideIcons.twitter;
      case 'youtube':
        return LucideIcons.youtube;
      case 'linkedin':
        return LucideIcons.linkedin;
      default:
        return LucideIcons.globe;
    }
  }
}
