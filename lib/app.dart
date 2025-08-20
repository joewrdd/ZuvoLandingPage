import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:zuvo_landingpage/ui/error/page_not_found.dart';

import 'bin/general_bindings.dart';
import 'routes/app_routes.dart';
import 'ui/main/main_shell.dart';
import 'utils/constants/text_strings.dart';
import 'utils/device/web_material_scroll.dart';
import 'utils/theme/theme.dart';

class RootApp extends StatelessWidget {
  const RootApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: CustomTexts.appName,
      themeMode: ThemeMode.light,
      theme: CustomAppTheme.lightTheme,
      darkTheme: CustomAppTheme.darkTheme,
      initialBinding: GeneralBindings(),
      debugShowCheckedModeBanner: false,
      scrollBehavior: CustomWebMaterialScroll(),
      getPages: AppRoutes.pages,
      unknownRoute: GetPage(
        name: '/page-not-found',
        page: () => const PageNotFound(),
      ),
      home: const MainShell(),
    );
  }
}
