import 'package:flutter/material.dart';
import 'package:todo_cubit/data/models/todo.dart';

class TodoListItem extends StatelessWidget {
  final Todo todo;
  const TodoListItem({
  required this.todo,  super.key,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Icon(todo.isDone? Icons.check_box_outline_blank_rounded : Icons.check_box, color: todo.isDone? Colors.grey: Colors.green,),
      title: Text(todo.title),
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: const [
          Icon(Icons.edit, color: Colors.blue),
          SizedBox(width: 10),
          Icon(Icons.delete, color: Colors.red),
        ],
      ),
    );
  }
}