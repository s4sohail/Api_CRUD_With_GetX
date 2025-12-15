import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiService {
static const baseUrl = 'https://jsonplaceholder.typicode.com/posts';


static final headers = {
'Content-Type': 'application/json',
};


static Future<List<dynamic>> getPosts() async {
final response = await http.get(Uri.parse(baseUrl),
 headers: headers,
);

return jsonDecode(response.body);
}


static Future<dynamic> createPost(Map<String, dynamic> data) async {
final response = await http.post(
Uri.parse(baseUrl),
headers: headers,
body: jsonEncode(data),
);
return jsonDecode(response.body);
}


static Future<dynamic> updatePost(int id, Map<String, dynamic> data) async {
final response = await http.put(
Uri.parse('$baseUrl/$id'),
headers: headers,
body: jsonEncode(data),
);
return jsonDecode(response.body);
}


static Future<void> deletePost(int id) async {
await http.delete(Uri.parse('$baseUrl/$id'));
}
}