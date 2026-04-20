import '../entities/counter.dart';

abstract class CounterRepository {
  Counter getCounter();
  void increment();
  void decrement();
  void reset();
}
