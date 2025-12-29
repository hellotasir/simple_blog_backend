// ignore_for_file: unnecessary_await_in_return, no_default_cases

import 'dart:io';
import 'package:dart_frog/dart_frog.dart';
import 'package:simple_blog_backend/services/post_service.dart';

Future<dynamic> onRequest(RequestContext context) async {
  final postService = PostService();

  switch (context.request.method) {
    case HttpMethod.get:
      return _getAllPosts(postService);
    case HttpMethod.post:
      return await _createPost(context, postService);
    default:
      return Response(statusCode: HttpStatus.methodNotAllowed);
  }
}

Response _getAllPosts(PostService postService) {
  final posts = postService.getAllPosts();
  return Response.json(
    body: {
      'success': true,
      'data': posts.map((p) => p.toJson()).toList(),
      'count': posts.length,
    },
  );
}

Future<dynamic> _createPost(
  RequestContext context,
  PostService postService,
) async {
  try {
    final body = await context.request.json() as Map;

    final title = body['title'] as String?;
    final content = body['content'] as String?;
    final author = body['author'] as String?;

    if (title == null || content == null || author == null) {
      return Response.json(
        statusCode: HttpStatus.badRequest,
        body: {
          'success': false,
          'error': 'Missing required fields: title, content, author',
        },
      );
    }

    final post = postService.createPost(
      title: title,
      content: content,
      author: author,
    );

    return Response.json(
      statusCode: HttpStatus.created,
      body: {
        'success': true,
        'data': post.toJson(),
      },
    );
  } catch (e) {
    return Response.json(
      statusCode: HttpStatus.badRequest,
      body: {'success': false, 'error': 'Invalid request body'},
    );
  }
}
