import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:practice_app/controller/post_controller.dart';

class PostFormView extends StatelessWidget {
final titleCtrl = TextEditingController();
final bodyCtrl = TextEditingController();


@override
Widget build(BuildContext context) {
final controller = Get.find<PostController>();


return Scaffold(
appBar: AppBar(title: Text('Add Post')),
body: Padding(
padding: EdgeInsets.all(16),
child: Column(
children: [
TextField(controller: titleCtrl, decoration: InputDecoration(labelText: 'Title')),
TextField(controller: bodyCtrl, decoration: InputDecoration(labelText: 'Body')),
SizedBox(height: 20),
ElevatedButton(
onPressed: () {
controller.addPost(titleCtrl.text, bodyCtrl.text);
Get.back();
},
child: Text('Save'),
)
],
),
),
);
}
}