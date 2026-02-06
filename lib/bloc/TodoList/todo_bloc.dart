import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:meta/meta.dart';

part 'todo_event.dart';
part 'todo_state.dart';

class TodoBloc extends Bloc<TodoEvent, TodoState> {
  TodoBloc() : super(TodoState()) {
   on<AddTodoEvent>(_addTodo);
   on<RemoveTodoEvent>(_removeTodo);
  }

  void _addTodo(AddTodoEvent event, Emitter<TodoState> emit) {
    emit(state.copyWith(todos: [...state.todos, event.task]));
  }

  void _removeTodo(RemoveTodoEvent event, Emitter<TodoState> emit) {
    emit(state.copyWith(todos: List.from(state.todos)..removeAt(event.index)));
  }
}
