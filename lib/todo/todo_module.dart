import 'package:flutter_modular/flutter_modular.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'todo_bloc.dart';
import 'todo_page.dart';

class TodoModule extends Module {
  @override
  void binds(i) {
    i.addSingleton(TodoBloc.new);
  }

  @override
  void routes(r) {
    r.child('/', child: (context) => BlocProvider.value(
      value: Modular.get<TodoBloc>(),
      child: const TodoPage(),
    ));
  }
}