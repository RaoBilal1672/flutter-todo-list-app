import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class TodoScreen extends StatefulWidget {

  const TodoScreen({super.key});

  @override
  State<TodoScreen> createState() => _TodoScreenState();
}

class _TodoScreenState extends State<TodoScreen> {

  TextEditingController taskController =
  TextEditingController();

  List<String> tasks = [];

  @override
  void initState() {

    super.initState();
    loadTasks();
  }

  void loadTasks() async {

    SharedPreferences prefs =
    await SharedPreferences.getInstance();

    setState(() {

      tasks =
          prefs.getStringList('tasks') ?? [];
    });
  }

  void saveTasks() async {

    SharedPreferences prefs =
    await SharedPreferences.getInstance();

    prefs.setStringList('tasks', tasks);
  }

  void addTask() {

    if (taskController.text.isNotEmpty) {

      setState(() {

        tasks.add(taskController.text);
      });

      saveTasks();
      taskController.clear();
    }
  }

  void deleteTask(int index) {

    setState(() {

      tasks.removeAt(index);
    });

    saveTasks();
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(

        title: const Text("Todo List"),
      ),

      body: Padding(

        padding: const EdgeInsets.all(15),

        child: Column(

          children: [

            Row(

              children: [

                Expanded(

                  child: TextField(

                    controller: taskController,

                    style: const TextStyle(
                      color: Colors.black,
                    ),

                    decoration: const InputDecoration(
                      hintText: "Enter Task",
                    ),
                  ),
                ),

                const SizedBox(width: 10),

                ElevatedButton(

                  onPressed: addTask,

                  child: const Text("Add"),
                ),
              ],
            ),

            const SizedBox(height: 20),

            Expanded(

              child: ListView.builder(

                itemCount: tasks.length,

                itemBuilder: (context, index) {

                  return Card(

                    child: ListTile(

                      title: Text(

                        tasks[index],

                        style: const TextStyle(
                          color: Color(0xFF011936),
                          fontWeight: FontWeight.w500,
                        ),
                      ),

                      trailing: IconButton(

                        icon: const Icon(
                          Icons.delete,
                          color: Color(0xFFCB4154),
                        ),

                        onPressed: () =>
                            deleteTask(index),
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}