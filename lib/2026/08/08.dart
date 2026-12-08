// Advent of Code 2026 - Day 08
import 'package:root_utils/root_utils.dart';

void main() async {
  AOCD aocd = await AOCD.create(2026, 08); 
  final seed = aocd.asStr.split('\n').join(' ').split(' ')[1];
  final ints = aocd.asStr.findIntList();
  print(solve(seed, ints[0], ints[1]));
  print(solve(seed, (ints[0] + 100000000000000), ints[1]));
}

String solve(String seed, int passwordStart, int passwordLength) {
  final target = passwordStart + passwordLength;
  int step = 0;
  int length = seed.length;

  while (length < target) {
    step++;
    length += step;
  }

  final lengths = List<int>.filled(step + 1, 0);
  lengths[0] = seed.length;

  for (int i = 1; i <= step; i++) {
    lengths[i] = lengths[i - 1] + i;
  }

  
  String charAt(int index) {
    int currentStep = step;

    while (currentStep > 0) {
      final previousLength = lengths[currentStep - 1];

      if (index < previousLength) {
        currentStep--;
        continue;
      }

      index = previousLength + 2 * currentStep - 2 - index;

      currentStep--;
    }

    return seed[index];
  }


  final result = StringBuffer();

  for (int i = passwordStart - 1;
       i < passwordStart - 1 + passwordLength;
       i++) {
    result.write(charAt(i));
  }

  return result.toString();
}
