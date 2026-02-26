import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'fake_api_service.dart';

final fakeApiProvider = Provider((ref) => FakeApiService());

final greetingFutureProvider = FutureProvider((ref) async {
  final service = ref.read(fakeApiProvider);
  return await service.fetchGreeting();
});

class FutureProviderScreen extends ConsumerWidget {
  const FutureProviderScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final greetingAsync = ref.watch(greetingFutureProvider);
    return Scaffold(
      appBar: AppBar(title: const Text('Future Provider')),
      body: Center(
        child: greetingAsync.when(
          skipLoadingOnRefresh: false,
          data: (greeting) => Text(greeting,style: TextStyle(fontSize: 29)),
          error: (error, stackTrace) => Column(
            mainAxisAlignment: .center,
            crossAxisAlignment: .center,
            children: [
              Text(error.toString(),style: TextStyle(fontSize: 20,color: Colors.red),),
              ElevatedButton(onPressed: ()=>ref.refresh(greetingFutureProvider), child: Text("Retry"))

            ],
          ),
          loading: () => const CircularProgressIndicator(),
        ),
      ),
    );
  }
}
