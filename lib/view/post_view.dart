import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:practice_app/controller/post_controller.dart';
import 'package:practice_app/view/form_view.dart';

class PostView extends GetView<PostController> {
@override
Widget build(BuildContext context) {
return Scaffold(
appBar: AppBar(title: Text('Posts')),
floatingActionButton: FloatingActionButton(
onPressed: () => Get.to(() => PostFormView()),
child: Icon(Icons.add),
),
body: Obx(() {
if (controller.isLoading.value) {
return Center(child: CircularProgressIndicator());
}
return ListView.builder(
itemCount: controller.posts.length,
itemBuilder: (_, index) {
final post = controller.posts[index];
return ListTile(
title: Text(post.title),
subtitle: Text(post.body),
trailing: IconButton(
icon: Icon(Icons.delete),
onPressed: () => controller.deletePost(post.id!),
),
);
},
);
}),
);
}
}