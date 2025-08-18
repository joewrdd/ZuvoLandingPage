import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:zuvo_landingpage/routes/routes.dart';

class AuthMiddleware extends GetMiddleware {
  @override
  RouteSettings? redirect(String? route) {
    return
        // TODO: Uncomment When Auth Implemented
        // AuthenticationRepository.instance.isAuthenticated
        //    ? null
        //    :
        const RouteSettings(name: CustomRoutes.login);
  }
}
