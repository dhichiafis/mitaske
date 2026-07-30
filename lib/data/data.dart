import 'package:flutter/material.dart';
class Todo{
  final String title;
  final String subtitle;
  final DateTime datetime; 

  const Todo({required this.title,required this.subtitle,required this.datetime});

  factory Todo.fromJson(Map<String,dynamic>json){
    return Todo(
      title:json['title'],
      subtitle:json['subtitle'],
      datetime: DateTime.parse(json['datetime'])
    );
  }

}