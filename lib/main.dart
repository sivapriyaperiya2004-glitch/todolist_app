import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:todolist_app/home.dart';
import 'package:todolist_app/todocontroller.dart';
import 'package:todolist_app/todolist.dart';


void main() {
  runApp(
    ChangeNotifierProvider(
      create: (context) => Todocontroller(),
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        home: Home(),
      ),
    ),
  );
}


