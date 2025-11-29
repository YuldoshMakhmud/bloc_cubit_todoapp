import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:todo_cubit/logic/cubit/todo_cubit.dart';
import 'package:todo_cubit/logic/cubit/todo_state.dart';
import 'package:todo_cubit/presentation/widgets/todo_list_item.dart';

class TodoScreen extends StatelessWidget {
  const TodoScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
  backgroundColor: Colors.amber,
  title:  const Text( 'Todo List'),
      ),
      body: BlocBuilder<TodoCubit,TodoState>(
        builder: (BuildContext context,state) { 
return ListView.builder(
  itemCount: state.todos.length,
  itemBuilder: (context, index) {
          return  TodoListItem(todo: state.todos[index] ,);
        });
        }
      ),
    );
  }
}

