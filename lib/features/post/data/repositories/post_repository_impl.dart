import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:social_media/core/utils/local_db_helper.dart';
import 'package:social_media/features/post/data/models/comment_model.dart';
import 'package:social_media/features/post/domain/entities/comment_entity.dart';
import '../../domain/entities/post_entity.dart';
import '../../domain/repositories/post_repository.dart';
import '../models/post_model.dart';
import '../../../../core/network/api_service.dart';
import 'package:sqflite/sqflite.dart';

class PostRepositoryImpl extends PostRepository {
  final ApiService apiService;

  PostRepositoryImpl({required this.apiService});

  @override
  Future<List<PostEntity>> getAllPosts() async {
    try {
      final response = await apiService.get('/posts');
      final data = response.data as List;
      return data.map((json) => PostModel.fromJson(json).toEntity()).toList();
    } catch (e) {
      throw Exception('Failed to fetch posts: $e');
    }
  }

  @override
  Future<void> createPost({
    required String title,
    required String body,
    required int userId,
  }) async {
    try {
      final requestBody = jsonEncode({
        'title': title,
        'body': body,
        'userId': userId,
      });
      await apiService.post('/posts', data: requestBody);
    } catch (e) {
      throw Exception('Failed to create post: $e');
    }
  }

  @override
  Future<void> updatePost({
    required int postId,
    required int userId,
    required String title,
    required String body,
  }) async {
    try {
      final requestBody = jsonEncode({
        'title': title,
        'body': body,
        'userId': userId,
      });
      await apiService.put('/posts/$postId', data: requestBody);
    } catch (e) {
      throw Exception('Failed to update post: $e');
    }
  }

  @override
  Future<void> deletePost(String postId) async {
    try {
      final response = await apiService.delete('/posts/$postId');
      debugPrint('Delete response: ${response.statusCode}');
    } catch (e) {
      throw Exception('Failed to delete post: $e');
    }
  }

  @override
  Future<void> deleteLocalPost(int postId) async {
    try {
      final db = await database;
      await db.delete('posts', where: 'id = ?', whereArgs: [postId]);
      debugPrint('Post with id $postId deleted successfully');
    } catch (e) {
      throw Exception('Failed to delete local post: $e');
    }
  }

  @override
  Future<void> savePost(List<PostEntity> posts) async {
    try {
      final db = await database;

      // Use batch for better performance when inserting multiple records
      final batch = db.batch();

      for (final post in posts) {
        batch.insert(
          'posts', // table name
          {
            'id': post.id,
            'userId': post.userId,
            'title': post.title,
            'body': post.body,
          },
          conflictAlgorithm: ConflictAlgorithm.replace,
        );
      }

      await batch.commit();
      debugPrint('Posts saved successfully');
    } catch (e) {
      throw Exception('Failed to save posts: $e');
    }
  }

  @override
  Future<List<PostEntity>> getSavedPosts() async {
    try {
      final db = await database;
      final List<Map<String, dynamic>> maps = await db.query('posts');

      return List.generate(maps.length, (i) {
        return PostModel.fromJson(maps[i]).toEntity();
      });
    } catch (e) {
      throw Exception('Failed to retrieve saved posts: $e');
    }
  }

  @override
  Future<List<CommentEntity>> getCommentsByPostId(String postId) async {
    debugPrint('Fetching comments for postId: $postId');

    try {
      final response = await apiService.get('comments?postId=$postId');
      debugPrint('Response data: ${response.data}');
      final data = response.data as List;
      return data
          .map((json) => CommentModel.fromJson(json).toEntity())
          .toList();
    } catch (e) {
      throw Exception('Failed to fetch comments: $e');
    }
  }
}
