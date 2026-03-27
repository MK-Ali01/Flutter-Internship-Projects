import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  runApp(const MyApp());
}

/* ---------------- APP ---------------- */

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: HomeScreen(),
    );
  }
}

/* ---------------- HOME SCREEN ---------------- */

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int counter = 0;
  List<String> tasks = [];
  final taskController = TextEditingController();

  @override
  void initState() {
    super.initState();
    loadData();
  }

  /* -------- LOAD DATA -------- */
  Future<void> loadData() async {
    final prefs = await SharedPreferences.getInstance();

    setState(() {
      counter = prefs.getInt('counter') ?? 0;
      tasks = prefs.getStringList('tasks') ?? [];
    });
  }

  /* -------- SAVE DATA -------- */
  Future<void> saveData() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt('counter', counter);
    await prefs.setStringList('tasks', tasks);
  }

  /* -------- COUNTER -------- */
  void increment() {
    setState(() => counter++);
    saveData();
  }

  void decrement() {
    setState(() => counter--);
    saveData();
  }

  /* -------- TASKS -------- */
  void addTask() {
    if (taskController.text.isEmpty) return;

    setState(() {
      tasks.add(taskController.text);
      taskController.clear();
    });

    saveData();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Week 2 App")),

      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [

            /* -------- COUNTER UI -------- */

            const Text("Counter", style: TextStyle(fontSize: 20)),
            Text("$counter", style: const TextStyle(fontSize: 30)),

            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton(onPressed: decrement, child: const Text("-")),
                const SizedBox(width: 10),
                ElevatedButton(onPressed: increment, child: const Text("+")),
              ],
            ),

            const Divider(height: 30),

            /* -------- TODO INPUT -------- */

            const Text("To-Do List", style: TextStyle(fontSize: 20)),

            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: taskController,
                    decoration: const InputDecoration(
                      hintText: "Enter task",
                    ),
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.add),
                  onPressed: addTask,
                )
              ],
            ),

            const SizedBox(height: 10),

            /* -------- TASK LIST -------- */

            Expanded(
              child: ListView.builder(
                itemCount: tasks.length,
                itemBuilder: (context, index) {
                  return Card(
                    child: ListTile(
                      title: Text(tasks[index]),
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