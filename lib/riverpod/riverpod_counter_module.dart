import 'package:flutter_modular/flutter_modular.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'riverpod_counter_page.dart';

class RiverpodCounterModule extends Module {
  @override
  void routes(r) {
    r.child('/', child: (context) => const ProviderScope(child: RiverpodCounterPage()));
  }
}