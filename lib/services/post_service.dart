// ignore_for_file: sort_constructors_first, public_member_api_docs

import 'package:simple_blog_backend/models/post.dart';
import 'package:uuid/uuid.dart';

class PostService {
  static final PostService _instance = PostService._internal();
  factory PostService() => _instance;
  PostService._internal();

  final Map<String, Post> _posts = {};
  final _uuid = const Uuid();

  List<Post> getAllPosts() => _posts.values.toList()
    ..sort((a, b) => b.createdAt.compareTo(a.createdAt));

  Post? getPostById(String id) => _posts[id];

  Post createPost({
    required String title,
    required String content,
    required String author,
  }) {
    final now = DateTime.now();
    final post = Post(
      id: _uuid.v4(),
      title: title,
      content: content,
      author: author,
      createdAt: now,
      updatedAt: now,
    );
    _posts[post.id] = post;
    return post;
  }

  Post? updatePost(
    String id, {
    String? title,
    String? content,
    String? author,
  }) {
    final post = _posts[id];
    if (post == null) return null;

    final updatedPost = post.copyWith(
      title: title,
      content: content,
      author: author,
      updatedAt: DateTime.now(),
    );
    _posts[id] = updatedPost;
    return updatedPost;
  }

  bool deletePost(String id) => _posts.remove(id) != null;
}
