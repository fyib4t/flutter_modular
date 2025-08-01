import 'package:flutter_modular/flutter_modular.dart';
import 'counter/counter_module.dart';
import 'todo/todo_module.dart';
import 'home_page.dart';

class AppModule extends Module {
  @override
  void routes(r) {
    r.child('/', child: (context) => const HomePage());
    r.module('/counter', module: CounterModule());
    r.module('/todo', module: TodoModule());
  }
}