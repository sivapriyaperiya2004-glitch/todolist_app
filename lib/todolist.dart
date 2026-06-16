import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:todolist_app/todocontroller.dart';

class Todolist extends StatelessWidget {
  Todolist({super.key});
  TextEditingController addtask = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final datastored = context.watch<Todocontroller>();
    return Scaffold(
      body: ListView.builder(
        itemCount: datastored.todolist.length,
        itemBuilder: (context, index) {
          return ListTile(
            leading: Checkbox(
              activeColor: const Color.fromARGB(255, 176, 6, 179),
              checkColor: Colors.blue,
              value: datastored.todolist[index].isdone,
              onChanged: (value) {
                context.read<Todocontroller>().completedtodo(
                  datastored.todolist[index],
                );
              },
            ),
            title: Text(
              datastored.todolist[index].title,
              style: TextStyle(
                decoration: datastored.todolist[index].isdone
                    ? TextDecoration.lineThrough
                    : null,
              ),
            ),
            trailing: IconButton(
              onPressed: () {
                context.read<Todocontroller>().deletetodo(
                  datastored.todolist[index],
                );
              },
              icon: Icon(Icons.delete),
            ),
          );
        },
      ),
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Center(
          child: Text(
            "TO DO LIST📝",
            style: TextStyle(
              fontSize: 40,
              fontWeight: FontWeight.bold,
              fontStyle: FontStyle.normal,
            ),
          ),
        ),
        backgroundColor: Colors.blue,
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          showDialog(
            context: context,
            builder: (context) {
              return AlertDialog(
                title: Text("Add To List"),
                content: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    TextField(
                      controller: addtask,
                      decoration: InputDecoration(
                        hintText: "New Task",
                        fillColor: Colors.white,
                        filled: true,
                      ),
                    ),
                    SizedBox(height: 20),
                    ElevatedButton(
                      onPressed: () {
                        context.read<Todocontroller>().addtodo(addtask.text);
                        addtask.clear();
                        Navigator.pop(context);
                      },
                      style: ElevatedButton.styleFrom(
                        minimumSize: Size(300, 60),
                        backgroundColor: Colors.blue,
                      ),
                      child: Text("Add"),
                    ),
                  ],
                ),
              );
            },
          );
        },
        child: Icon(Icons.add),
        backgroundColor: Colors.blue,
      ),
    );
  }
}
