import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/post.dart';

class ApiService {
  static const String _baseUrl = 'https://jsonplaceholder.typicode.com';

  // GET: Mengambil daftar semua post
  Future<List<Post>> fetchPosts() async {
    final response = await http.get(Uri.parse('$_baseUrl/posts'));

    if (response.statusCode == 200) {
      final List<dynamic> jsonList = json.decode(response.body);
      return jsonList.map((json) => Post.fromJson(json)).toList();
    } else {
      throw Exception('Gagal memuat daftar post: ${response.statusCode}');
    }
  }

  // POST: Menambahkan post baru
  Future<Post> createPost(String title, String body, {int userId = 1}) async {
    final response = await http.post(
      Uri.parse('$_baseUrl/posts'),
      headers: <String, String>{
        'Content-Type': 'application/json; charset=UTF-8',
      },
      body: jsonEncode(<String, dynamic>{
        'title': title,
        'body': body,
        'userId': userId,
      }),
    );

    if (response.statusCode == 201) {
      final Map<String, dynamic> jsonResponse = json.decode(response.body);
      return Post.fromJson(jsonResponse);
    } else {
      throw Exception('Gagal menambahkan post baru: ${response.statusCode}');
    }
  }

  // PUT: Mengupdate post yang sudah ada
  Future<Post> updatePost(int id, String title, String body, {int userId = 1}) async {
    final response = await http.put(
      Uri.parse('$_baseUrl/posts/$id'),
      headers: <String, String>{
        'Content-Type': 'application/json; charset=UTF-8',
      },
      body: jsonEncode(<String, dynamic>{
        'id': id,
        'title': title,
        'body': body,
        'userId': userId,
      }),
    );

    // JSONPlaceholder mengembalikan 200 jika update sukses
    if (response.statusCode == 200) {
      final Map<String, dynamic> jsonResponse = json.decode(response.body);
      return Post.fromJson(jsonResponse);
    } else {
      throw Exception('Gagal memperbarui post: ${response.statusCode}');
    }
  }

  // DELETE: Menghapus post
  Future<bool> deletePost(int id) async {
    final response = await http.delete(
      Uri.parse('$_baseUrl/posts/$id'),
    );

    // JSONPlaceholder mengembalikan 200 untuk penghapusan sukses
    if (response.statusCode == 200) {
      return true;
    } else {
      throw Exception('Gagal menghapus post: ${response.statusCode}');
    }
  }
}
