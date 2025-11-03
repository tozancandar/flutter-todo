import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:to_to_app/porviders/todo_provider.dart';
import 'package:to_to_app/widgets/custom_app_bar.dart';

class AddTodoScreen extends StatefulWidget {
  const AddTodoScreen({super.key});

  @override
  State<AddTodoScreen> createState() => _AddTodoScreenState();
}

class _AddTodoScreenState extends State<AddTodoScreen> {
  final _titleController = TextEditingController();
  final _descriptionController = TextEditingController();

  static const _buttonTextStyle = TextStyle(
    color: Colors.black,
    fontWeight: FontWeight.w400,
    fontSize: 24,
    height: 1,
  );

  static const _textFieldStyle = TextStyle(
    color: Colors.black,
    fontWeight: FontWeight.w400,
    fontSize: 24,
    height: 1,
  );

  static final _buttonStyle = ElevatedButton.styleFrom(
    backgroundColor: const Color(0xFFD9D9D9),
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16.0)),
  );

  static const _inputDecoration = InputDecoration(
    fillColor: Color(0xFFD9D9D9),
    filled: true,
    border: InputBorder.none,
    enabledBorder: InputBorder.none,
    focusedBorder: InputBorder.none,
  );

  void _addTodo() {
    final title = _titleController.text;
    final description = _descriptionController.text;

    if (title.isNotEmpty && description.isNotEmpty) {
      context.read<TodoProvider>().addTodo(title, description);

      Navigator.pop(context);
    }
  }

  @override
  void dispose() {
    _titleController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: CustomAppBar(title: "TODO App"),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 22),
          child: Column(
            children: [
              const SizedBox(height: 40),
              TextField(
                controller: _titleController,
                decoration: _inputDecoration.copyWith(hintText: "Başlık"),
                style: _textFieldStyle,
              ),
              const SizedBox(height: 20),
              TextField(
                controller: _descriptionController,
                decoration: _inputDecoration.copyWith(hintText: "Açıklama"),
                style: _textFieldStyle,
                keyboardType: TextInputType.multiline,
                minLines: 3,
                maxLines: 3,
              ),
              const SizedBox(height: 35),
              SizedBox(
                width: double.infinity,
                height: 56,
                child: ElevatedButton(
                  onPressed: _addTodo,
                  style: _buttonStyle,
                  child: const Text("Ekle", style: _buttonTextStyle),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
