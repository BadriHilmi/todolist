import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:todolist/view/todotile_view.dart';
// interview.pocketdata.com.my/api/register?name=bad&email=bad@test.com
import '../model/Users.dart';

class DashboardView extends StatefulWidget {
  const DashboardView({super.key});

  @override
  State<DashboardView> createState() => _DashboardViewState();
}

class _DashboardViewState extends State<DashboardView> {
  late Box<ToDoList> todo;
  late Box<User> users;
  @override
  void initState() {
    super.initState();
    todo = Hive.box<ToDoList>('toDoLists');
    users = Hive.box<User>('users');
  }

  final _taskController = TextEditingController();
  final _descriptionController = TextEditingController();
  final _newDescriptionController = TextEditingController();
  final _newTaskNameController = TextEditingController();

  void saveNewTask() {
    setState(() {
      if (_taskController.text != "" && _descriptionController.text != "") {
        final newTask = ToDoList()
          ..taskName = _taskController.text
          ..description = _descriptionController.text;
        todo.add(newTask);
        print(todo.values.toList());
        _taskController.clear();
        _descriptionController.clear();
        Navigator.pop(context, 'ADD TASK');
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text("Please fill all required fields."),
            backgroundColor: Colors.red,
          ),
        );
      }
    });
  }

  void deleteTask(int index) {
    setState(() {
      todo.deleteAt(index);
    });
  }

  void editTask(int index, String newTaskName, String newDescription) {
    setState(() {
      ToDoList toDoListItem = todo.getAt(index) as ToDoList;
      toDoListItem.taskName = newTaskName;
      toDoListItem.description = newDescription;
      todo.putAt(index, toDoListItem);
      _newDescriptionController.clear();
      _newTaskNameController.clear();
    });
  }

  void showEditTask(int index) {
    final task = todo.getAt(index) as ToDoList;
    final taskName = task.taskName;
    final description = task.description;
    final _newDescriptionController =
        TextEditingController(text: '$description');
    final _newTaskNameController = TextEditingController(text: '$taskName');
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text(
            "EDIT TASK",
            style: TextStyle(color: Colors.white),
          ),
          backgroundColor: Colors.orange,
          content: Container(
            height: 500,
            width: 250,
            child: Column(
              children: <Widget>[
                Padding(
                  padding: EdgeInsets.all(8),
                  child: TextFormField(
                    controller: _newTaskNameController,
                    //    initialValue: 'taskName',  // Set initial value here
                    decoration: InputDecoration(
                      labelText: 'Task Name ',
                      border: OutlineInputBorder(),
                    ),
                    style: TextStyle(color: Colors.white),
                  ),
                ),
                Padding(
                  padding: EdgeInsets.all(8),
                  child: TextFormField(
                    controller: _newDescriptionController,
                    decoration: InputDecoration(
                      labelText: 'Description ',
                      border: OutlineInputBorder(),
                    ),
                    style: TextStyle(color: Colors.white),
                  ),
                ),
                Spacer(),
                ElevatedButton(
                  onPressed: () {
                    editTask(index, _newTaskNameController.text,
                        _newDescriptionController.text);
                    Navigator.of(context).pop();
                  },
                  child: Text('SAVE CHANGES'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white,
                    foregroundColor: Colors.deepOrange,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                    minimumSize: Size(350, 50),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  void logoutMessage() {
    showDialog(
      context: context,
      builder: (BuildContext context) => AlertDialog(
        title: Text(
          'Are you sure you want to logout?',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.red,
        actions: <Widget>[
          TextButton(
            onPressed: () =>
                Navigator.of(context).pushReplacementNamed('/login'),
            child: const Text('CONFIRM', style: TextStyle(color: Colors.white)),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, 'Cancel'),
            child: const Text('CANCEL', style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }

  void showAddTask() {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text(
            "ADD NEW TASK",
            style: TextStyle(color: Colors.white),
          ),
          backgroundColor: Colors.orange,
          content: Container(
            height: 500,
            width: 250,
            child: Column(
              children: <Widget>[
                Padding(
                  padding: EdgeInsets.all(8),
                  child: TextFormField(
                    controller: _taskController,
                    decoration: InputDecoration(
                      labelText: 'Task Name',
                      border: OutlineInputBorder(),
                    ),
                    style: TextStyle(color: Colors.white),
                  ),
                ),
                Padding(
                  padding: EdgeInsets.all(8),
                  child: TextFormField(
                    controller: _descriptionController,
                    decoration: InputDecoration(
                      labelText: 'Description',
                      border: OutlineInputBorder(),
                    //  contentPadding:EdgeInsets.symmetric(vertical: 140),
                    ),
                    style: TextStyle(color: Colors.white),
                  ),
                ),
                Spacer(),
                ElevatedButton(
                  onPressed: saveNewTask,
                  child: Text('ADD TASK'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white,
                    foregroundColor: Colors.deepOrange,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                    minimumSize: Size(350, 50),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Row(children: <Widget>[
          const Icon(
            Icons.toc,
            size: 40,
            color: Colors.deepOrange,
          ),
          const SizedBox(width: 10),
          const Text(
            'LIST OF TO DO ',
            style: TextStyle(
              color: Colors.deepOrange,
            ),
          ),
          const Spacer(),
          IconButton(
            icon: Icon(
              Icons.logout_outlined,
              size: 28,
              color: Colors.deepOrange,
            ),
            onPressed: logoutMessage,
          ),
        ]),
      ),
      body: ListView.builder(
          itemCount: todo.length,
          itemBuilder: (context, index) {
            final task = todo.getAt(index) as ToDoList;

            return ToDoTile(
              taskName: task.taskName,
              description: task.description,
              deleteFunction: (context) => deleteTask(index),
              showEditTask: (context) => showEditTask(index),
            );
          }),
      floatingActionButton: FloatingActionButton(
          onPressed: showAddTask,
          child: const Icon(Icons.add, color: Colors.white),
          backgroundColor: Colors.deepOrange),
    );
  }
}
