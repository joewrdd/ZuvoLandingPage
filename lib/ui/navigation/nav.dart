import 'package:flutter/material.dart';
import 'package:flutter_lucide/flutter_lucide.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import 'package:zuvo_landingpage/common/widgets/buttons/tappable_button.dart';
import 'package:zuvo_landingpage/routes/routes.dart';
import 'package:zuvo_landingpage/ui/navigation/nav_controller.dart';
import 'package:zuvo_landingpage/utils/constants/colors.dart';
import 'package:zuvo_landingpage/utils/constants/images.dart';
import 'package:zuvo_landingpage/utils/constants/sizes.dart';
import 'package:zuvo_landingpage/utils/device/device_utility.dart';

/// Customizable Top Navigation Bar for Web Apps
/// This is a template component that can be styled differently across apps
class TopNavigationBar extends StatelessWidget {
  const TopNavigationBar({
    super.key,
    this.backgroundColor,
    this.height,
    this.logo,
    this.showLogo = true,
    this.logoOnTap,
    this.menuItems,
    this.customActions,
    this.menuItemStyle,
    this.activeMenuItemStyle,
    this.hoveredMenuItemStyle,
    this.centerItems = true,
  });

  /// Background Color Of The Navigation Bar
  final Color? backgroundColor;

  /// Height Of The Navigation Bar
  final double? height;

  /// Logo Widget (can be Text, Image, or any Widget)
  final Widget? logo;

  /// Whether to Show the Logo
  final bool showLogo;

  /// Callback when Logo is Tapped
  final VoidCallback? logoOnTap;

  /// Custom Menu Items (if null, uses Default Routes)
  final List<NavMenuItem>? menuItems;

  /// Custom Action Widgets (e.g., search, profile, notifications)
  final List<Widget>? customActions;

  /// Style for Regular Menu Items
  final TextStyle? menuItemStyle;

  /// Style for Active Menu Item
  final TextStyle? activeMenuItemStyle;

  /// Style for Hovered Menu Item
  final TextStyle? hoveredMenuItemStyle;

  /// Whether to Center Menu Items
  final bool centerItems;

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<NavBarController>();

    return Container(
      height: height ?? 100,
      decoration: BoxDecoration(
        color: backgroundColor ?? ConstantColors.white,
        border: Border(
          bottom: BorderSide(
            color: ConstantColors.primary.withValues(alpha: 0.45),
            width: 0.25,
          ),
        ),
        boxShadow: [
          BoxShadow(
            color: ConstantColors.primary.withValues(alpha: 0.75),
            blurRadius: 16,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: ConstantSizes.lg),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            // Logo Section
            if (showLogo) _buildLogo(),

            // Navigation Menu Items && Custom Actions on the Right Side
            Row(
              children: [
                // Navigation Menu Items
                if (CustomDeviceUtils.isDesktopScreen(context))
                  _buildDesktopMenu(controller),

                if (CustomDeviceUtils.isDesktopScreen(context))
                  MouseRegion(
                    cursor: SystemMouseCursors.click,
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 200),
                      width: 100,
                      height: 40,
                      decoration: BoxDecoration(
                        color: ConstantColors.primary,
                        borderRadius: BorderRadius.circular(18),
                        boxShadow: [
                          BoxShadow(
                            color:
                                ConstantColors.primary.withValues(alpha: 0.3),
                            blurRadius: 8,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                      child: const Center(
                        child: Text(
                          "Visit Zuvo",
                          style: TextStyle(
                            color: ConstantColors.white,
                            fontSize: 16,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                      ),
                    ),
                  ),

                // Mobile Menu Button
                if (!CustomDeviceUtils.isDesktopScreen(context))
                  _buildMobileMenuButton(),

                // Custom Actions
                if (customActions != null) ...[
                  const SizedBox(width: ConstantSizes.md),
                  ...customActions!,
                ],
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildLogo() {
    Widget logoWidget = logo ??
        Row(
          children: [
            Image.asset(ConstantImages.appLogoIcon, width: 50, height: 50),
            const SizedBox(width: ConstantSizes.sm),
            Image.asset(
              ConstantImages.appLogoName,
              width: 150,
              height: 50,
              color: ConstantColors.primary,
            ),
          ],
        );

    return GestureDetector(
      onTap: logoOnTap ?? () {
        final controller = Get.find<NavBarController>();
        controller.setSelectedRoute(CustomRoutes.home);
      },
      child: logoWidget,
    );
  }

  Widget _buildDesktopMenu(NavBarController controller) {
    final items = menuItems ?? _getDefaultMenuItems();

    return Row(
      children: items.map((item) => _buildMenuItem(item, controller)).toList(),
    );
  }

  Widget _buildMenuItem(NavMenuItem item, NavBarController controller) {
    return Obx(() {
      final isActive = controller.isRouteSelected(item.route);
      final isHovered = controller.isRouteHovered(item.route);

      return MouseRegion(
        onEnter: (_) => controller.setHoveredRoute(item.route),
        onExit: (_) => controller.clearHover(),
        child: GestureDetector(
          onTap: () => controller.menuItemOnTap(item.route),
          child: Container(
            padding: const EdgeInsets.symmetric(
              horizontal: ConstantSizes.md,
              vertical: ConstantSizes.sm,
            ),
            margin: const EdgeInsets.symmetric(horizontal: ConstantSizes.xs),
            child: IntrinsicWidth(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  AnimatedDefaultTextStyle(
                    duration: const Duration(milliseconds: 200),
                    style: TextStyle(
                      color: isHovered && !isActive
                          ? ConstantColors.textPrimary.withValues(alpha: 0.7)
                          : ConstantColors.textPrimary,
                      fontWeight: FontWeight.w500,
                      fontSize: 16,
                    ),
                    child: Text(
                      item.label,
                      textAlign: TextAlign.center,
                    ),
                  ),
                  const SizedBox(height: 4),
                  // Underline - Show For Active Item (black) || Hovered Item (gray)
                  AnimatedContainer(
                    duration: const Duration(milliseconds: 300),
                    height: isActive || isHovered ? 2 : 0,
                    decoration: BoxDecoration(
                      color: isActive
                          ? Colors.black
                          : Colors.grey.withValues(alpha: 0.6),
                      borderRadius: BorderRadius.circular(1),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      );
    });
  }

  Widget _buildMobileMenuButton() {
    return TappableIconButton(
      icon: LucideIcons.menu,
      onTap: () => _showMobileMenu(),
      iconColor: ConstantColors.textPrimary,
      size: 20,
    );
  }

  void _showMobileMenu() {
    showGeneralDialog(
      context: Get.context!,
      barrierDismissible: true,
      barrierLabel: "Side Drawer",
      barrierColor: Colors.black.withValues(alpha: 0.5),
      transitionDuration: const Duration(milliseconds: 300),
      pageBuilder: (context, animation, secondaryAnimation) {
        return Align(
          alignment: Alignment.centerRight,
          child: SlideTransition(
            position: Tween<Offset>(
              begin: const Offset(1.0, 0.0),
              end: const Offset(0.0, 0.0),
            ).animate(CurvedAnimation(
              parent: animation,
              curve: Curves.easeInOut,
            )),
            child: SizedBox(
              width: MediaQuery.of(context).size.width * 0.6,
              height: double.infinity,
              child: _MobileSideDrawer(
                menuItems: menuItems ?? _getDefaultMenuItems(),
                menuItemStyle: menuItemStyle,
                activeMenuItemStyle: activeMenuItemStyle,
              ),
            ),
          ),
        );
      },
    );
  }

  List<NavMenuItem> _getDefaultMenuItems() {
    return const [
      NavMenuItem(
        route: CustomRoutes.home,
        label: 'Company',
        icon: Iconsax.building,
      ),
      NavMenuItem(
        route: CustomRoutes.values,
        label: 'Values',
        icon: Iconsax.star,
      ),
      NavMenuItem(
        route: CustomRoutes.contact,
        label: 'Contact',
        icon: Iconsax.call,
      ),
    ];
  }
}

/// Navigation Menu Item Model
class NavMenuItem {
  final String route;
  final String label;
  final IconData? icon;
  final Widget? customWidget;

  const NavMenuItem({
    required this.route,
    required this.label,
    this.icon,
    this.customWidget,
  });
}

/// Mobile Side Drawer
class _MobileSideDrawer extends StatelessWidget {
  const _MobileSideDrawer({
    required this.menuItems,
    this.menuItemStyle,
    this.activeMenuItemStyle,
  });

  final List<NavMenuItem> menuItems;
  final TextStyle? menuItemStyle;
  final TextStyle? activeMenuItemStyle;

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<NavBarController>();

    return Material(
      color: ConstantColors.white,
      borderRadius: const BorderRadius.only(
        topLeft: Radius.circular(16),
        bottomLeft: Radius.circular(16),
      ),
      child: Padding(
        padding: const EdgeInsets.all(ConstantSizes.lg),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Close Menu Button
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Menu',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: ConstantColors.textPrimary,
                  ),
                ),
                TappableIconButton(
                  icon: LucideIcons.x,
                  onTap: () => Navigator.of(context).pop(),
                  iconColor: ConstantColors.textPrimary,
                  size: 20,
                ),
              ],
            ),
            const SizedBox(height: ConstantSizes.lg),

            // Menu Items
            ...menuItems.map((item) => _buildMobileMenuItem(item, controller)),

            const Spacer(),

            // Visit Zuvo Button
            MouseRegion(
              cursor: SystemMouseCursors.click,
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                width: double.infinity,
                height: 50,
                decoration: BoxDecoration(
                  color: ConstantColors.primary,
                  borderRadius: BorderRadius.circular(25),
                  boxShadow: [
                    BoxShadow(
                      color: ConstantColors.primary.withValues(alpha: 0.3),
                      blurRadius: 8,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: const Center(
                  child: Text(
                    "Visit Zuvo",
                    style: TextStyle(
                      color: ConstantColors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(height: ConstantSizes.md),
          ],
        ),
      ),
    );
  }

  Widget _buildMobileMenuItem(NavMenuItem item, NavBarController controller) {
    return Obx(() {
      final isActive = controller.isRouteSelected(item.route);
      final isHovered = controller.isRouteHovered(item.route);

      return Container(
        margin: const EdgeInsets.only(bottom: ConstantSizes.sm),
        child: MouseRegion(
          onEnter: (_) => controller.setHoveredRoute(item.route),
          onExit: (_) => controller.clearHover(),
          child: GestureDetector(
            onTap: () {
              controller.menuItemOnTap(item.route);
              Navigator.of(Get.context!).pop(); // Close Drawer
            },
            child: Container(
              padding: const EdgeInsets.symmetric(
                horizontal: ConstantSizes.md,
                vertical: ConstantSizes.sm,
              ),
              child: IntrinsicWidth(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    AnimatedDefaultTextStyle(
                      duration: const Duration(milliseconds: 200),
                      style: TextStyle(
                        color: isHovered && !isActive
                            ? ConstantColors.textPrimary.withValues(alpha: 0.7)
                            : ConstantColors.textSecondary,
                        fontWeight: FontWeight.w500,
                        fontSize: 16,
                      ),
                      child: Text(
                        item.label,
                        textAlign: TextAlign.center,
                      ),
                    ),
                    const SizedBox(height: 4),
                    // Underline - Show For Active Item (black) || Hovered Item (gray)
                    AnimatedContainer(
                      duration: const Duration(milliseconds: 300),
                      height: isActive || isHovered ? 2 : 0,
                      decoration: BoxDecoration(
                        color: isActive
                            ? Colors.black
                            : Colors.grey.withValues(alpha: 0.6),
                        borderRadius: BorderRadius.circular(1),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      );
    });
  }
}
