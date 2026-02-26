class FakeStreamService {
  // emit an integer every second,starting at 0
  Stream<int> tick() {
    return Stream.periodic(Duration(seconds: 1), (count) => count);
  }

  // In TimerService

Stream<int> tickWithError ()async*{

    for(int i = 0;i<5;i++){
      await Future.delayed(const Duration(seconds: 1));
   yield 1;
}
    throw Exception("Something went wrong");
  }


}
