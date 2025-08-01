import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'getx_counter_controller.dart';

class GetxCounterPage extends StatelessWidget {
  const GetxCounterPage({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(GetxCounterController());
    return Scaffold(
      appBar: AppBar(title: const Text('GetX Counter')),
      body: Center(
        child: Obx(() => Text(
              '${controller.counter.value}',
              style: const TextStyle(fontSize: 48),
            )),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: controller.increment,
        child: const Icon(Icons.add),
      ),
    );
  }
}