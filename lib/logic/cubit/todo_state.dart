import 'package:flutter/material.dart';
import 'package:todo_cubit/data/models/todo.dart';



@immutable
abstract class TodoState {
  final List<Todo> todos;
  const TodoState(this.todos);
}

class TodoInitial extends TodoState {
    final List<Todo> todos;
  const TodoInitial(this.todos):super(todos);
}