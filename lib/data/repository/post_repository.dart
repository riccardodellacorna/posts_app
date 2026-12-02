import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:posts_app/data/model/post.dart';

class PostRepository {
  static const _baseUrl = 'https://jsonplaceholder.typicode.com';
  final http.Client _client;

  PostRepository(this._client);

  Future<List<Post>> fetchPosts() async {
    final res = await _client.get(Uri.parse('$_baseUrl/posts'));
    if (res.statusCode != 200) {
      throw Exception('HTTP ${res.statusCode}');
    }
    final list = jsonDecode(res.body) as List<dynamic>;
    return list.map((e) => Post.fromJson(e as Map<String, dynamic>)).toList();
  }

  Future<Post> fetchPost(int id) async {
    final res = await _client.get(Uri.parse('$_baseUrl/posts/$id'));
    if (res.statusCode != 200) {
      throw Exception('HTTP ${res.statusCode}');
    }
    return Post.fromJson(jsonDecode(res.body) as Map<String, dynamic>);
  }
}
