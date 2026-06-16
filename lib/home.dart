import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:todolist_app/home.dart';
import 'package:todolist_app/todolist.dart';

class Home extends StatelessWidget {
  const Home({super.key});

  @override
  Widget build(BuildContext context) {
    Future.delayed(Duration(seconds: 6), () {
      Navigator.push(context, MaterialPageRoute(builder: (context) => Todolist()));
    });
    return Scaffold(body: Center(child: Lottie.asset("assets/todolist.json")));
  }
}
