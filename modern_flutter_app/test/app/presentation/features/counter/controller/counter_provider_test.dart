import 'package:flutter_test/flutter_test.dart';
import 'package:modern_flutter_app/app/presentation/features/counter/controller/counter_provider.dart';

void main() {
  // Test grubunu tanımlıyoruz. Bu, ilgili testleri bir arada tutar.
  group('CounterNotifier', () {
    test('initial state is 0', () {
      // CounterNotifier'ın başlangıç durumunun 0 olduğunu doğruluyoruz.
      expect(CounterNotifier().state, 0);
    });

    test('increment method increases state by 1', () {
      // Bir CounterNotifier örneği oluşturuyoruz.
      final notifier = CounterNotifier();

      // increment metodunu çağırıyoruz.
      notifier.increment();

      // State'in 1 arttığını, yani 1 olduğunu doğruluyoruz.
      expect(notifier.state, 1);
    });

    test('state is correctly updated after multiple increments', () {
      // Bir CounterNotifier örneği oluşturuyoruz.
      final notifier = CounterNotifier();

      // Metodu birden çok kez çağırıyoruz.
      notifier.increment();
      notifier.increment();
      notifier.increment();

      // State'in doğru değere (3) ulaştığını doğruluyoruz.
      expect(notifier.state, 3);
    });
  });
}