import 'dart:math';

class FakeApiService {

  Future<String> fetchGreeting() async {
    // 2 second delay (simulate network)
    await Future.delayed(const Duration(seconds: 2));

    // 70% chance error
    if (Random().nextDouble() < 0.8) {
      throw Exception("Something went wrong");
    }

    // 30% chance success
    return "Hello";
  }


  
}