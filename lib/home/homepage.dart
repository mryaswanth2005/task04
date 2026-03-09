import 'package:flutter/material.dart';

class myhome extends StatefulWidget {
  const myhome({super.key});

  @override
  State<myhome> createState() => _myhomeState();
}

class _myhomeState extends State<myhome> {
  TextEditingController title = TextEditingController();
  List task = [];
  void addtasks() {
    setState(() {
      String tasks = title.text;
      task.add(tasks);
    });
  }

  alertbox() {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text("Add Task"),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: title,
                decoration: InputDecoration(hintText: "Task title"),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: Text("Cancel"),
            ),
            TextButton(
              onPressed: () {
                addtasks();
                Navigator.pop(context);
                title.clear();
              },
              child: Text("Add"),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ListView.builder(
        itemCount: task.length,
        itemBuilder: (context, index) {
          return ListTile(
            title: Text(task[index]),
            trailing: IconButton(
              icon: Icon(Icons.delete),
              onPressed: () {
                setState(() {
                  task.removeAt(index);
                });
              },
            ),
          );
        },
      ),
      appBar: AppBar(title: Text("todo", style: TextStyle(fontSize: 20))),
      floatingActionButton: FloatingActionButton(
        onPressed: alertbox,
        child: Icon(Icons.add),
      ),
    );
  }
}
