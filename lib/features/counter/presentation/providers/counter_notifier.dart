import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../domain/usecases/decrement_counter.dart';
import '../../domain/usecases/get_counter.dart';
import '../../domain/usecases/increment_counter.dart';
import '../../domain/usecases/reset_counter.dart';

class CounterNotifier extends StateNotifier<int> {
  final GetCounter getCounter;
  final IncrementCounter incrementCounter;
  final DecrementCounter decrementCounter;
  final ResetCounter resetCounter;

  CounterNotifier({
    required this.getCounter,
    required this.incrementCounter,
    required this.decrementCounter,
    required this.resetCounter,
  }) : super(getCounter().value);

  void increment() {
    incrementCounter();
    state = getCounter().value;
  }

  void decrement() {
    decrementCounter();
    state = getCounter().value;
  }

  void reset() {
    resetCounter();
    state = getCounter().value;
  }
}
