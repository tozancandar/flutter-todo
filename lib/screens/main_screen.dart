import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:to_to_app/porviders/todo_provider.dart';
import 'package:to_to_app/screens/add_todo_screen.dart';
import 'package:to_to_app/widgets/to_do_list_item.dart';
import 'package:to_to_app/widgets/custom_floating_action_button.dart';
import 'package:to_to_app/widgets/custom_app_bar.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  void handleAdd() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => AddTodoScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    final todos = context.watch<TodoProvider>().todos;

    return Scaffold(
      backgroundColor: Colors.white,

      appBar: CustomAppBar(title: "TODO App"),

      body: ListView.separated(
        itemCount: todos.length,
        padding: EdgeInsets.only(top: 25, left: 15, right: 15),
        separatorBuilder: (context, index) => SizedBox(height: 12),
        itemBuilder: (context, index) {
          var item = todos[index];

          return ToDoListItem(item: item);
        },
      ),

      floatingActionButton: CustomFloatingActionButton(onPress: handleAdd),
    );
  }
}
