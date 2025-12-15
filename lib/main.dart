import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:practice_app/controller/post_binding.dart';
import 'package:practice_app/view/post_view.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      initialBinding: PostBinding(),
      home: PostView(),
    );
  }
}
