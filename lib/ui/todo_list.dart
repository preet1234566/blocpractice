import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../bloc/TodoList/todo_bloc.dart';

class TodoList extends StatefulWidget {
  const TodoList({super.key});

  @override
  State<TodoList> createState() => _TodoListState();
}

class _TodoListState extends State<TodoList> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(title: Text("Todo List"),),
        floatingActionButton: FloatingActionButton(
          onPressed: () {
            context.read<TodoBloc>().add(AddTodoEvent("Todo"));
          }, child: Icon(Icons.add),),
        body: BlocBuilder<TodoBloc, TodoState>(
          builder: (context, state) {
            if (state.todos.isEmpty) {
              return Center(
                child: Text("No Todos"),
              );
            }
            return ListView.builder(
                itemCount: state.todos.length,
                itemBuilder: (context, index) {
                  return ListTile(
                    title: Text("Todo ${index }"),
                    trailing: IconButton(onPressed: () {
                      context.read<TodoBloc>().add(RemoveTodoEvent(index));

                    }, icon: Icon(Icons.delete)),

                  );
                });
          },
        ));
  }
}
