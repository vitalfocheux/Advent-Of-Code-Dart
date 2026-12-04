// Advent of Code 2026 - Day 04
import 'package:root_utils/root_utils.dart';

void main() async {
  AOCD aocd = await AOCD.create(2026, 04); 
  print(part1(aocd.asStr));
  print(part2(aocd.asStr));
}

int minPeriod(String barcode) {
  for (int p = 1; p < barcode.length; p++) {
    bool valid = true;

    for (int k = 0; k < p; k++) {
      final colors = <String>{};

      for (int i = k; i < barcode.length; i += p) {
        final color = barcode[i];

        if (color != '?') {
          colors.add(color);
        }
      }

      if (colors.length > 1) {
        valid = false;
        break;
      }
    }

    if (valid) {
      return p;
    }
  }
  return barcode.length;
}

dynamic part1(String input) {
  int res = 0;
  for(final barcode in input.split('\n')){
    res += minPeriod(barcode);
  }
  return res;
}

dynamic part2(String input) {
  return part1(input.split('\n').join(''));
}
