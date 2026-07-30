import 'package:flutter/material.dart';
class Todo{
  final int? id;
  final String title;
  final String subtitle;
  //final DateTime datetime; 

  const Todo({this.id,required this.title,required this.subtitle,
  //required this.datetime
  
  });
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'subtitle': subtitle,
    };
  }
  factory Todo.fromJson(Map<String,dynamic>json){
    return Todo(
      id:json['id'],
      title:json['title'],
      subtitle:json['subtitle'],
    //  datetime: DateTime.parse(json['datetime'])
    );
  }

}