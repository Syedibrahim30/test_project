import 'package:get/get.dart';
import 'package:test_project/core/service/api_service.dart';

import '../../data/models/user_details_model.dart';

class UserController extends GetxController {
  final isLoading = false.obs;
  final user = <UserDetailsModel>[].obs;
  final errorMessage = ''.obs;

  @override
  void onInit() {
    getUser();
    super.onInit();
  }

  Future<void> getUser() async {
    try {
      isLoading.value = true;

      final response = await ApiService.getUsers();

      user.assignAll(response);
    } catch (e) {
      errorMessage.value = e.toString();
    } finally {
      isLoading.value = false;
    }
  }
}
