import 'package:flutter/material.dart';
import 'package:to_do/utils/todo.dart';
import 'package:flutter_slidable/flutter_slidable.dart';

class MyHomePage extends StatefulWidget {
  MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  List<List> toDolist = [
    ['Learn flutter', true],
    ['Drink coffee', false],
    ['Drink tea', false],
    [' prep_for_inteview', false],
  ];
  final _controller = TextEditingController();
  void savedTask() {
    setState(() {
      toDolist.add([_controller.text, false]);
      _controller.clear();
    });
  }

  void checkBoxChanged(int index) {
    setState(() {
      toDolist[index][1] = !toDolist[index][1];
    });
  }

  void deleteTask(int index) {
    setState(() {
      toDolist.removeAt(index);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.deepPurple.shade300,
      appBar: AppBar(
        title: Text('To Do'),
        backgroundColor: Colors.deepPurple,
        foregroundColor: const Color.fromARGB(255, 255, 255, 255),
      ),
      body: ListView.builder(
        itemCount: toDolist.length,
        scrollDirection: Axis.vertical,
        itemBuilder: (context, index) {
          return ToDo(
            taskName: toDolist[index][0],
            taskCompleted: toDolist[index][1],
            onChanged: (value) => checkBoxChanged(index),
            deleteFunction: (value) => deleteTask(index),
          );
        },
      ),
      floatingActionButton: Row(
        children: [
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: TextField(
                controller: _controller,
                decoration: InputDecoration(
                  hintText: 'Add new task',
                  filled: true,
                  fillColor: Colors.deepPurple.shade100,
                  enabledBorder: OutlineInputBorder(
                    borderSide: BorderSide(
                      color: const Color.fromARGB(255, 255, 255, 255),
                    ),
                    borderRadius: BorderRadius.circular(15),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderSide: BorderSide(
                      color: const Color.fromARGB(255, 255, 255, 255),
                    ),
                    borderRadius: BorderRadius.circular(15),
                  ),
                ),
              ),
            ),
          ),
          FloatingActionButton(onPressed: savedTask, child: Icon(Icons.add)),
        ],
      ),
    );
  }
}
