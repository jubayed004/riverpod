import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';

final staticstringprovider = Provider<String>((ref) {
  return "Static Provider";
});
final name = Provider<String>((ref) {
  return "jubayed islam";
});

final number = Provider<int>((ref) {
  return 00;
});
final pi = Provider<double>((ref) {
  return 3.14;
});

final isClickProvider = StateProvider<bool>((ref) {
  return false;
});

final counterProvider = StateProvider<int>((ref) {
  return 0;
});

final sliderProvider = StateProvider<double>((ref){
  return .10;
});

class StaticProvider extends ConsumerWidget {
  const StaticProvider({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final value = ref.watch(staticstringprovider);
    final nam = ref.watch(name);
    final numbe = ref.watch(number);
    final p = ref.watch(pi);

    print("full Build app");
    return Scaffold(
      appBar: AppBar(title: Text("Static Provider")),

      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Center(child: Text(value + "   " + nam.toString() + p.toString() + numbe.toString())),
            Consumer(
              builder: (BuildContext context, WidgetRef ref, child) {
                final isClick = ref.watch(isClickProvider);
                return Switch(
                  value: isClick,
                  onChanged: (value) {
                    print("Build");
                    ref.read(isClickProvider.notifier).state = value;
                  },
                );
              },
            ),
            Consumer(
              builder: (BuildContext context, WidgetRef ref, Widget? child) {
                final counter = ref.watch(counterProvider);
                return Text(counter.toString(), style: TextStyle(fontSize: 30));
              },
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                ElevatedButton(
                  onPressed: () {
                    ref.read(counterProvider.notifier).state++;
                  },
                  child: Text("Increment"),
                ),
                ElevatedButton(
                  onPressed: () {
                    ref.watch(counterProvider.notifier).state--;
                  },
                  child: Text("Decrement"),
                ),
              ],
            ),
            Consumer(builder: (context, ref, child) {
              final slider = ref.watch(sliderProvider);
              print("container builder");
              return Container(
                width: 200,
                height: 200,
                color: Colors.red.withValues(alpha: slider),
              );
            }),

          Consumer(builder: (context, ref, child){
            final slider = ref.watch(sliderProvider);
            print("slider builder");
            return   Slider(value: slider, onChanged: (value) {
              ref.read(sliderProvider.notifier).state = value;
            });
          })
          ],
        ),
      ),
    );
  }
}
