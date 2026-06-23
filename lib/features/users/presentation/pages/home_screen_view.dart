import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/user_controller.dart';

class HomeScreenView extends StatelessWidget {
  HomeScreenView({super.key});

  final UserController controller = Get.put(UserController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('User List')),
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }

        if (controller.errorMessage.isNotEmpty) {
          return Center(child: Text(controller.errorMessage.value));
        }

        if (controller.user.isEmpty) {
          return const Center(child: Text('No Data Found'));
        }

        return ListView.builder(
          itemCount: controller.user.length,
          itemBuilder: (context, index) {
            final user = controller.user[index];

            return Card(
              margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              child: ListTile(
                leading: CircleAvatar(
                  child: Text(
                    user.id.toString(),
                    style: TextStyle(color: Colors.red),
                  ),
                ),
                title: Text(user.title ?? ''),
                subtitle: Text(
                  user.body ?? '',
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                trailing: Text('User ${user.userId}'),
              ),
            );
          },
        );
      }),
    );
  }
}
