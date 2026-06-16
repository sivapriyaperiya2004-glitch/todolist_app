import 'package:flutter/material.dart';
// ignore: unused_import
import 'package:todolist_app/todolist.dart';
import 'package:todolist_app/todomodel.dart';

class Todocontroller extends ChangeNotifier {
  List<Todomodel> _todolist = [];
  List<Todomodel> get todolist => _todolist;
  void addtodo(String titlewetyped) {
    _todolist.add(Todomodel(title: titlewetyped));
    notifyListeners();
  }
  void deletetodo(Todomodel todo) {
  _todolist.remove(todo);
  notifyListeners();
}
void completedtodo(Todomodel todo){
  todo.isdone=!todo.isdone;
  notifyListeners();
}
}


