import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../controller/counter_provider.dart';

// ConsumerWidget, Riverpod'dan gelir ve provider'ları dinlememizi sağlar.
class CounterView extends ConsumerWidget {
  const CounterView({super.key});

  @override
  // build metoduna ek olarak bir "WidgetRef ref" parametresi alır.
  // Bu "ref" nesnesi, provider'ları dinlememizi ve onlarla etkileşim kurmamızı sağlar.
  Widget build(BuildContext context, WidgetRef ref) {
    // ref.watch ile counterProvider'daki değişiklikleri dinliyoruz.
    // State her değiştiğinde, bu widget yeniden build edilir.
    final int counter = ref.watch(counterProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Riverpod Counter Example'),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            const Text(
              'You have pushed the button this many times:',
            ),
            Text(
              '$counter',
              style: Theme.of(context).textTheme.headlineMedium,
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        // Butona basıldığında, ref.read ile provider'a erişip
        // notifier'ın içindeki increment() metodunu çağırıyoruz.
        // `read` kullanılır çünkü state'i sadece bir kereliğine değiştirmek istiyoruz,
        // butonu dinlememize gerek yok.
        onPressed: () => ref.read(counterProvider.notifier).increment(),
        tooltip: 'Increment',
        child: const Icon(Icons.add),
      ),
    );
  }
}