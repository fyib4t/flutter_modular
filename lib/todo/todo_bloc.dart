import 'package:flutter_bloc/flutter_bloc.dart';
import 'todo_item.dart';

// Events
abstract class TodoEvent {}

class AddTodo extends TodoEvent {
  final String title;
  AddTodo(this.title);
}

class ToggleTodo extends TodoEvent {
  final int index;
  ToggleTodo(this.index);
}

// State
class TodoState {
  final List<TodoItem> todos;
  TodoState(this.todos);
}

// Bloc
class TodoBloc extends Bloc<TodoEvent, TodoState> {
  TodoBloc() : super(TodoState([])) {
    on<AddTodo>((event, emit) {
      final updated = List<TodoItem>.from(state.todos)
        ..add(TodoItem(title: event.title));
      emit(TodoState(updated));
    });
    on<ToggleTodo>((event, emit) {
      final updated = List<TodoItem>.from(state.todos);
      final todo = updated[event.index];
      updated[event.index] = todo.copyWith(isDone: !todo.isDone);
      emit(TodoState(updated));
    });
  }
}