import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'fake_stream_service.dart';
final fakeStreamProvider = Provider((ref) => FakeStreamService());

final tickerProvider = StreamProvider((ref){
  final sercice = ref.read(fakeStreamProvider);
  return sercice.tickWithError();
});


class StreamProviderScreen extends ConsumerWidget {
  const StreamProviderScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final ticker = ref.watch(tickerProvider);
    return Scaffold(
      appBar: AppBar(title: Text("Stream Provider")),
      body: Center(
        child: ticker.when(
          skipLoadingOnRefresh: false,
          data: (count) => Text(
            "Seconds elapsed: $count",
            style: TextStyle(fontSize: 29),
          ),
          error: (error, stackTrace) => Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text(
                error.toString(),
                style: TextStyle(fontSize: 20, color: Colors.red),
              ),
              SizedBox(height: 20),
              ElevatedButton(
                onPressed: () => ref.refresh(tickerProvider),
                child: Text("Retry"),
              ),
            ],
          ),
          loading: () => const CircularProgressIndicator(),
        ),
      ),
    );
  }
}
