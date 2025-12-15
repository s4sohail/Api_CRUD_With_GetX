import 'package:practice_app/data/models/post_models.dart';
import 'package:practice_app/data/repositories/post_repo.dart';
import 'package:get/get.dart';

class PostController extends GetxController {
final PostRepository repository = PostRepository();


var posts = <PostModel>[].obs;
var isLoading = false.obs;


@override
void onInit() {
fetchPosts();
super.onInit();
}


void fetchPosts() async {
  try {
    isLoading.value = true;
    posts.value = await repository.fetchPosts();
  } catch (e) {
    Get.snackbar(
      'Error',
      e.toString(),
      snackPosition: SnackPosition.BOTTOM,
    );
  } finally {
    isLoading.value = false;
  }
}



void addPost(String title, String body) async {
final post = PostModel(title: title, body: body);
final newPost = await repository.addPost(post);
posts.insert(0, newPost);
}


void updatePost(PostModel post) async {
final updated = await repository.updatePost(post);
final index = posts.indexWhere((e) => e.id == updated.id);
posts[index] = updated;
}


void deletePost(int id) async {
await repository.deletePost(id);
posts.removeWhere((e) => e.id == id);
}
}