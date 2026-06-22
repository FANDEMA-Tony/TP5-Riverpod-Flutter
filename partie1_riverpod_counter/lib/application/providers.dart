import 'package:flutter_riverpod/flutter_riverpod.dart';

// ── Provider simple : le "pas" d'incrémentation ──────────────────────────────
final stepProvider = Provider<int>((ref) {
  return 2; // changer ici pour tester un pas différent
});

// ── CounterNotifier : gère le state int ──────────────────────────────────────
class CounterNotifier extends Notifier<int> {
  @override
  int build() {
    // State initial : 10
    return 10;
  }

  void increment() {
    final step = ref.read(stepProvider);
    state = state + step;
  }

  void decrement() {
    final step = ref.read(stepProvider);
    state = state - step;
  }
}

// ── Exposition du notifier via un NotifierProvider ────────────────────────────
final counterProvider = NotifierProvider<CounterNotifier, int>(
  CounterNotifier.new,
);
