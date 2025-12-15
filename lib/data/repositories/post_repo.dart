import 'package:practice_app/data/models/post_models.dart';
import 'package:practice_app/data/services/api_services.dart';

class PostRepository {
Future<List<PostModel>> fetchPosts() async {
final data = await ApiService.getPosts();
return data.map<PostModel>((e) => PostModel.fromJson(e)).toList();
}


Future<PostModel> addPost(PostModel post) async {
final data = await ApiService.createPost(post.toJson());
return PostModel.fromJson(data);
}


Future<PostModel> updatePost(PostModel post) async {
final data = await ApiService.updatePost(post.id!, post.toJson());
return PostModel.fromJson(data);
}


Future<void> deletePost(int id) async {
await ApiService.deletePost(id);
}
}