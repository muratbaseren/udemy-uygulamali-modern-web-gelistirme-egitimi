import 'package:flutter_riverpod/flutter_riverpod.dart';

// 1. State'imizi yönetecek olan Notifier'ı oluşturuyoruz.
// Bu sınıf, state'i (bu durumda bir int) nasıl değiştireceğimizi tanımlar.
class CounterNotifier extends StateNotifier<int> {
  // Başlangıç state'ini (0) super constructor'ına veriyoruz.
  CounterNotifier() : super(0);

  // State'i bir artıran metod.
  // Not: State'i doğrudan değiştiremeyiz (state++ gibi).
  // Bunun yerine, yeni bir state değeri atamalıyız.
  void increment() {
    state = state + 1;
  }
}

// 2. Provider'ımızı oluşturuyoruz.
// Bu, UI'ın Notifier'ımıza erişmesini ve onu dinlemesini sağlayan global bir değişkendir.
// StateNotifierProvider, StateNotifier sınıfları için kullanılır.
final counterProvider = StateNotifierProvider<CounterNotifier, int>((ref) {
  return CounterNotifier();
});