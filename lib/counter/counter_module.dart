import 'package:flutter_modular/flutter_modular.dart';
import 'package:provider/provider.dart';
import 'counter_provider.dart';
import 'counter_page.dart';

class CounterModule extends Module {
  @override
  void binds(i) {
    i.addSingleton(CounterProvider.new);
  }

  @override
  void routes(r) {
    r.child('/', child: (context) => ChangeNotifierProvider.value(
      value: Modular.get<CounterProvider>(),
      child: const CounterPage(),
    ));
  }
}