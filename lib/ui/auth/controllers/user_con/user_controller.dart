import 'package:get/get.dart';
import 'package:zuvo_landingpage/ui/auth/models/user_model.dart';
import 'package:zuvo_landingpage/utils/constants/enums.dart';

class UserController extends GetxController {
  static UserController get instance => Get.find();

  final isLoading = false.obs;

  final user = UserModel(
          id: '',
          email: '',
          username: '',
          avatarUrl: '',
          bio: '',
          createdAt: DateTime.now(),
          isActive: UserStatus.online)
      .obs;
}
