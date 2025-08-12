import 'package:json_annotation/json_annotation.dart';
import 'package:social_media/features/post/domain/entities/comment_entity.dart';

part 'comment_model.g.dart';

@JsonSerializable()
class CommentModel {
  final int postId;
  final int id;
  final String name;
  final String email;
  final String body;

  CommentModel({
    required this.postId,
    required this.id,
    required this.name,
    required this.email,
    required this.body,
  });

  factory CommentModel.fromJson(Map<String, dynamic> json) =>
      _$CommentModelFromJson(json);

  Map<String, dynamic> toJson() => _$CommentModelToJson(this);

  CommentEntity toEntity() {
    return CommentEntity(
      postId: postId,
      id: id,
      name: name,
      email: email,
      body: body,
    );
  }

  static CommentModel fromEntity(CommentEntity entity) {
    return CommentModel(
      postId: entity.postId,
      id: entity.id,
      name: entity.name,
      email: entity.email,
      body: entity.body,
    );
  }
}
