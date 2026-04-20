import '../repositories/counter_repository.dart';

class ResetCounter {
  final CounterRepository repository;

  ResetCounter(this.repository);

  void call() {
    repository.reset();
  }
}
