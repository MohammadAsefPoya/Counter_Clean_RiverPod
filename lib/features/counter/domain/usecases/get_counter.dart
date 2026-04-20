import '../entities/counter.dart';
import '../repositories/counter_repository.dart';

class GetCounter {
  final CounterRepository repository;

  GetCounter(this.repository);

  Counter call() {
    return repository.getCounter();
  }
}
