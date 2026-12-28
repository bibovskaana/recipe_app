import 'package:flutter/material.dart';

class AsyncView<T> extends StatelessWidget {
  final Future<T> future;
  final Widget Function(T data) builder;

  const AsyncView({super.key, required this.future, required this.builder});

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<T>(
      future: future,
      builder: (context, snapshot) {
        if (snapshot.connectionState != ConnectionState.done) {
          return const Center(child: CircularProgressIndicator());
        }
        if (snapshot.hasError) {
          return const Center(
              child: Text('Не може да се вчита. Проверете ја конекцијата.'));
        }
        return builder(snapshot.data as T);
      },
    );
  }
}
