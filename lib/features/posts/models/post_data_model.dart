// To parse this JSON data, do
//
//     final postDataUiModel = postDataUiModelFromMap(jsonString);

import 'dart:convert';

List<PostDataUiModel> postDataUiModelFromMap(String str) => List<PostDataUiModel>.from(json.decode(str).map((x) => PostDataUiModel.fromMap(x)));

String postDataUiModelToMap(List<PostDataUiModel> data) => json.encode(List<dynamic>.from(data.map((x) => x.toMap())));

class PostDataUiModel {
  int userId;
  int id;
  String title;
  String body;

  PostDataUiModel({
    required this.userId,
    required this.id,
    required this.title,
    required this.body,
  });

  factory PostDataUiModel.fromMap(Map<String, dynamic> json) => PostDataUiModel(
    userId: json["userId"],
    id: json["id"],
    title: json["title"],
    body: json["body"],
  );

  Map<String, dynamic> toMap() => {
    "userId": userId,
    "id": id,
    "title": title,
    "body": body,
  };
}
