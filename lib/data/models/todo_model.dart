

import 'dart:convert';

TodoModel brandModelFromJson(String str) => TodoModel.fromJson(json.decode(str));

String brandModelToJson(TodoModel data) => json.encode(data.toJson());

class TodoModel {
  // final String? todoId;
  final String? title;
  final String? description;

  TodoModel({
    //  this.todoId,
    required this.title,
    required this.description,
  });

  factory TodoModel.fromJson(Map<String, dynamic> json) => TodoModel(
    // todoId: json["todo_id"],
    title: json["title"],
    description: json["decription"],
  );

  Map<String, dynamic> toJson() => {
    
    // "todo_id": todoId,
    "title": title,
    "description": description,
  };
}