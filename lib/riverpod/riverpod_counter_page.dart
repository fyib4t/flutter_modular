import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class RiverpodCounter extends StateNotifier<int> {
  RiverpodCounter() : super(0);
  void increment() => state++;
}

final riverpodCounterProvider = StateNotifierProvider<RiverpodCounter, int>((ref) => RiverpodCounter());

class RiverpodCounterPage extends ConsumerWidget {
  const RiverpodCounterPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final counter = ref.watch(riverpodCounterProvider);
    return Scaffold(
      appBar: AppBar(title: const Text('Riverpod Counter')),
      body: Center(
        child: Text('$counter', style: const TextStyle(fontSize: 48)),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => ref.read(riverpodCounterProvider.notifier).increment(),
        child: const Icon(Icons.add),
      ),
    );
  }
}