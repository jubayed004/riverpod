import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:reverpod_all_prctices/future_provider/strem_provider_screen.dart';
import 'package:reverpod_all_prctices/statefullProvider/statefullprovider.dart';
import 'package:reverpod_all_prctices/static_provider/static_provider.dart';

import 'future_provider/future_provider_screen.dart';

void main() {
  runApp(ProviderScope(child: const MyApp()));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(

        colorScheme: .fromSeed(seedColor: Colors.deepPurple),
      ),
      home: StreamProviderScreen(),
    );
  }
}


