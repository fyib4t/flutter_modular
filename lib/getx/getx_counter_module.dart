import 'package:flutter_modular/flutter_modular.dart';
import 'getx_counter_page.dart';

class GetxCounterModule extends Module {
  @override
  void routes(r) {
    r.child('/', child: (context) => const GetxCounterPage());
  }
}