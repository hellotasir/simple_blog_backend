import 'package:dart_frog/dart_frog.dart';

Response onRequest(RequestContext context) {
  return Response.json(
    body: {
      'message': 'Welcome to Blog API',
      'version': '1.0.0',
      'endpoints': {
        'GET /posts': 'Get all posts',
        'GET /posts/:id': 'Get post by ID',
        'POST /posts': 'Create a new post',
        'PUT /posts/:id': 'Update a post',
        'DELETE /posts/:id': 'Delete a post',
      },
    },
  );
}
