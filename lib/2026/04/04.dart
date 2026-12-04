// Advent of Code 2026 - Day 04
import 'package:root_utils/root_utils.dart';

void main() async {
  AOCD aocd = await AOCD.create(2026, 04); 

  final clock = Stopwatch()..start();

  print(part1(aocd.asStr));
  clock.stop();
  print("${clock.elapsedMilliseconds / 1000} s");
  clock.start();
  print(part2(aocd.asStr));

  clock.stop();
  print("${clock.elapsedMilliseconds / 1000} s");
}

dynamic part1(String input) {
  int res = 0;
  for(final barcode in input.split('\n')){
    res += barcode.findMinimalPattern().length;
  }
  return res;
}

dynamic part2(String input) {
  return part1(input.split('\n').join(''));
}
