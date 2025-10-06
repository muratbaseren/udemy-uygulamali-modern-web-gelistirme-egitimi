import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'app/presentation/features/counter/view/counter_view.dart'; // Bu dosyayı birazdan oluşturacağım

void main() {
  // Uygulamayı ProviderScope ile sarmalıyoruz.
  // Bu, tüm widget ağacının provider'lara erişmesini sağlar.
  runApp(const ProviderScope(child: MyApp()));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Modern Flutter App',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true,
      ),
      home: const CounterView(), // Ana sayfa olarak CounterView'ı belirliyoruz.
    );
  }
}