import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:todo_cubit/data/models/todo.dart';
import 'package:todo_cubit/logic/cubit/todo_state.dart';

class TodoCubit  extends Cubit<TodoState>{
  TodoCubit():super( TodoInitial([
    Todo(id: UniqueKey().toString(), title: 'Go home', isDone: false),
    Todo(id: UniqueKey().toString(), title: 'Go  swimming', isDone: true),
    Todo(id: UniqueKey().toString(), title: 'Go home', isDone: false),
    Todo(id: UniqueKey().toString(), title: 'Go shopping', isDone: true),
  ]));
 }