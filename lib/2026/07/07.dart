// Advent of Code 2026 - Day 07
import 'dart:math';
import 'package:root_utils/root_utils.dart';

void main() async {
  AOCD aocd = await AOCD.create(2026, 07); 

  final clock = Stopwatch()..start();

  print(part1(aocd.asStr));
  clock.stop();
  print("${clock.elapsedMilliseconds / 1000} s");
}

(int, int) coords(Map<String, (int, int)> memo, Map<String, List<String>> fromTo, String target){
  if(memo.containsKey(target)){
    return memo[target]!;
  }
  if(!fromTo.containsKey(target)) return (0,0);
  final to = fromTo[target]!;
  if(to.length == 3){
    final coordFrom = coords(memo, fromTo, to[2]);
    final coord = (to[0].toInt() + coordFrom.$1, to[1].toInt() + coordFrom.$2);
    memo[target] = coord;
    return coord;
  }
  final coordFrom = coords(memo, fromTo, to[0]);
  final coordTo = coords(memo, fromTo, to[1]);
  final x = ((coordFrom.$1 - coordTo.$1) / 2).toInt().abs() + min(coordTo.$1, coordFrom.$1);
  final y = ((coordFrom.$2 - coordTo.$2) / 2).toInt().abs() + min(coordTo.$2, coordFrom.$2);
  memo[target] = (x.toInt(),y.toInt());
  return (x.toInt(),y.toInt());
}

dynamic part1(String input) {
  Map<String, List<String>> fromTo = {};
  Map<String, (int, int)> memo = {};

  for(final line in input.split('\n')){
    final split = line.split(' ');
    final from = split[0];
    if(line.contains('at')){
      final ints = line.findIntList();
      memo[from] = (ints[0], ints[1]);
    }else if(line.contains('from')){
      final ints = line.findIntList();
      final to = split[split.length - 1];
      fromTo[from] = [ints[0].toString(), ints[1].toString(), to];
    }else{
      fromTo[from] = [split[split.length - 3], split[split.length - 1]];
    }
  }
  final coord = coords(memo, fromTo, "SHOVEL");
  return "${coord.$1},${coord.$2}";
}