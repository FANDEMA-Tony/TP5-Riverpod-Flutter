import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../application/providers.dart';

class CounterPage extends ConsumerWidget {
  const CounterPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Subscribe au state du compteur
    final counterState = ref.watch(counterProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Counter — Riverpod'),
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              'Valeur du compteur',
              style: TextStyle(fontSize: 18, color: Colors.grey),
            ),
            const SizedBox(height: 12),
            Text(
              '$counterState',
              style: const TextStyle(
                fontSize: 72,
                fontWeight: FontWeight.bold,
                color: Colors.indigo,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Pas : ${ref.watch(stepProvider)}',
              style: const TextStyle(fontSize: 14, color: Colors.grey),
            ),
          ],
        ),
      ),
      floatingActionButton: Row(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          // Décrémenter
          FloatingActionButton.small(
            heroTag: 'decrement',
            onPressed: () =>
                ref.read(counterProvider.notifier).decrement(),
            child: const Icon(Icons.remove),
          ),
          const SizedBox(width: 8),
          // Incrémenter
          FloatingActionButton.small(
            heroTag: 'increment',
            onPressed: () =>
                ref.read(counterProvider.notifier).increment(),
            child: const Icon(Icons.add),
          ),
          const SizedBox(width: 8),
          // Refresh (réinitialise au state initial = 10)
          FloatingActionButton.small(
            heroTag: 'refresh',
            backgroundColor: Colors.orange,
            onPressed: () => ref.invalidate(counterProvider),
            child: const Icon(Icons.refresh),
          ),
        ],
      ),
    );
  }
}
