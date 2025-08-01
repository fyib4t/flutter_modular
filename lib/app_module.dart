import 'package:flutter_modular/flutter_modular.dart';
import 'counter/counter_module.dart';
import 'todo/todo_module.dart';
import 'home_page.dart';
import 'riverpod/riverpod_counter_module.dart';
import 'getx/getx_counter_module.dart';

class AppModule extends Module {
  @override
  void routes(r) {
    r.child('/', child: (context) => const HomePage());
    r.module('/counter', module: CounterModule());
    r.module('/todo', module: TodoModule());
    r.module('/riverpod', module: RiverpodCounterModule());
    r.module('/getx', module: GetxCounterModule());
  }
}