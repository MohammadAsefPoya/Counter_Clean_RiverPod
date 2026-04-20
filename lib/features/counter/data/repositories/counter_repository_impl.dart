import '../../domain/entities/counter.dart';
import '../../domain/repositories/counter_repository.dart';

class CounterRepositoryImpl implements CounterRepository {
  int _value = 0;

  @override
  Counter getCounter() {
    return Counter(_value);
  }

  @override
  void increment() {
    _value++;
  }

  @override
  void decrement() {
    _value--;
  }

  @override
  void reset() {
    _value = 0;
  }
}
