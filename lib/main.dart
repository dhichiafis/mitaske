import 'package:flutter/material.dart';
import 'package:mitaske/data/database.dart';
import 'package:mitaske/my_home.dart';
import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';


void main() async{
  WidgetsFlutterBinding.ensureInitialized();
  await TodoDatabase.database;
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      theme: ThemeData(
        // This is the theme of your application.
        
      ),
      home: MyHome()
    );
  }
}
