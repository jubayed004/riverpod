import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';

final textProvider = StateProvider((ref) => "");

final duratioProvider = Provider((ref) => Duration(seconds: 2));

class Statefullprovider extends ConsumerStatefulWidget {
  const Statefullprovider({super.key});

  @override
  StatefullproviderState createState() => StatefullproviderState();
}

class StatefullproviderState extends ConsumerState<Statefullprovider>
    with SingleTickerProviderStateMixin {

  late final TextEditingController _controller;
  late final AnimationController _animationController;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController();
    _controller.addListener(() {
      ref.read(textProvider.notifier).state = _controller.text;
    });

    final duration = ref.read(duratioProvider);
    _animationController = AnimationController(vsync: this, duration: duration)
      ..repeat(reverse: true);
  }

  @override
  void dispose() {
    _controller.dispose();
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    print("reBuild ");

    return Scaffold(
      appBar: AppBar(title: Text(" Text Fild")),
      body: Column(
        spacing: 20,
        mainAxisAlignment: .center,
        crossAxisAlignment: .center,
        children: [
          Center(child: TextFormField(controller: _controller)),
          SizedBox(height: 20),
          Consumer(
            builder: (context, ref, child) {
              final text = ref.watch(textProvider);
              return Text("Type You : $text");
            },
          ),

          SizedBox(height: 20),
          ScaleTransition(
            scale: _animationController.drive(Tween(begin: 0.5, end: 1.5)),
            child: const Icon(Icons.favorite, size: 100, color: Colors.red),
          ),
        ],
      ),
    );
  }
}
