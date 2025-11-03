import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:to_to_app/models/todo.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
import 'package:to_to_app/porviders/todo_provider.dart';

class ToDoListItem extends StatelessWidget {
  const ToDoListItem({super.key, required this.item});

  final Todo item;

  String _formatDate(String dateString) {
    try {
      final date = DateTime.parse(dateString);
      return "${date.day.toString().padLeft(2, '0')}.${date.month.toString().padLeft(2, '0')}.${date.year}";
    } catch (e) {
      return dateString;
    }
  }

  static const _titleTextStyle = TextStyle(
    color: Colors.black,
    fontWeight: FontWeight.w400,
    fontSize: 16,
  );

  static const _dateTextStyle = TextStyle(
    color: Colors.black,
    fontWeight: FontWeight.w400,
    fontSize: 12,
  );

  static const _descriptionTextStyle = TextStyle(
    color: Colors.black,
    fontWeight: FontWeight.w400,
    fontSize: 12,
  );

  static final _boxDecoration = BoxDecoration(
    color: Colors.white,
    boxShadow: const [
      BoxShadow(
        color: Color.fromRGBO(0, 0, 0, 0.25),
        blurRadius: 4,
        offset: Offset(0, 4),
      ),
    ],
  );

  @override
  Widget build(BuildContext context) {
    return Slidable(
      key: Key(item.id.toString()),
      endActionPane: ActionPane(
        motion: const ScrollMotion(),
        extentRatio: 0.25,
        children: [
          SlidableAction(
            onPressed: (context) {
              context.read<TodoProvider>().deleteTodo(item.id);
            },
            backgroundColor: Colors.red,
            foregroundColor: Colors.white,
            icon: Icons.delete,
            label: 'Sil',
          ),
        ],
      ),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
        decoration: _boxDecoration,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(item.title, style: _titleTextStyle),
                Text(_formatDate(item.creationDate), style: _dateTextStyle),
              ],
            ),
            const SizedBox(height: 10),
            Text(item.description, style: _descriptionTextStyle),
          ],
        ),
      ),
    );
  }
}
