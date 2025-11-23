import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/todo_provider.dart';
import '../models/todo.dart';

class TodoItem extends StatelessWidget {
  final Todo todo;

  const TodoItem({required this.todo});

  @override
  Widget build(BuildContext context) {
    final provider = context.read<TodoProvider>();

    return Card(
      child: ListTile(
        leading: Checkbox(
          value: todo.done,
          onChanged: (_) => provider.toggleDone(todo),
        ),
        title: Text(
          todo.title,
          style: TextStyle(
            decoration: todo.done ? TextDecoration.lineThrough : null,
          ),
        ),
        trailing: IconButton(
          icon: Icon(Icons.delete, color: Colors.red),
          onPressed: () => provider.deleteTodo(todo),
        ),
      ),
    );
  }
}
