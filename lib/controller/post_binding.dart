import 'package:get/get.dart';
import 'package:practice_app/controller/post_controller.dart';

class PostBinding extends Bindings {
@override
void dependencies() {
Get.lazyPut<PostController>(() => PostController());
}
}