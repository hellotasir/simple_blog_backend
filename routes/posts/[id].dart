// ignore_for_file: no_default_cases, unnecessary_await_in_return

import 'dart:io';
import 'package:dart_frog/dart_frog.dart';
import 'package:simple_blog_backend/services/post_service.dart';

Future<dynamic> onRequest(RequestContext context, String id) async {
  final postService = PostService();

  switch (context.request.method) {
    case HttpMethod.get:
      return _getPost(postService, id);
    case HttpMethod.put:
      return await _updatePost(context, postService, id);
    case HttpMethod.delete:
      return _deletePost(postService, id);
    default:
      return Response(statusCode: HttpStatus.methodNotAllowed);
  }
}

Response _getPost(PostService postService, String id) {
  final post = postService.getPostById(id);

  if (post == null) {
    return Response.json(
      statusCode: HttpStatus.notFound,
      body: {'success': false, 'error': 'Post not found'},
    );
  }

  return Response.json(
    body: {'success': true, 'data': post.toJson()},
  );
}

Future<dynamic> _updatePost(
  RequestContext context,
  PostService postService,
  String id,
) async {
  try {
    final body = await context.request.json() as Map;

    final post = postService.updatePost(
      id,
      title: body['title'] as String?,
      content: body['content'] as String?,
      author: body['author'] as String?,
    );

    if (post == null) {
      return Response.json(
        statusCode: HttpStatus.notFound,
        body: {'success': false, 'error': 'Post not found'},
      );
    }

    return Response.json(
      body: {'success': true, 'data': post.toJson()},
    );
  } catch (e) {
    return Response.json(
      statusCode: HttpStatus.badRequest,
      body: {'success': false, 'error': 'Invalid request body'},
    );
  }
}

Response _deletePost(PostService postService, String id) {
  final deleted = postService.deletePost(id);

  if (!deleted) {
    return Response.json(
      statusCode: HttpStatus.notFound,
      body: {'success': false, 'error': 'Post not found'},
    );
  }

  return Response.json(
    body: {'success': true, 'message': 'Post deleted successfully'},
  );
}
