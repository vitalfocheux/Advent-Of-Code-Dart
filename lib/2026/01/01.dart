// Advent of Code 2026 - Day 01
import 'package:root_utils/root_utils.dart';

void main() async {
  AOCD aocd = await AOCD.create(2026, 01); 
  print(part1(aocd.asStr));
  print(part2(aocd.asStr));
}

dynamic part1(String input) {
  var list = input.findIntList();
  Map<int, int> occ = {};
  for(var i in list){
    if(occ.containsKey(i)){
      occ[i] = occ[i]! + 1;
    }else{
      occ[i] = 1;
    }
  }
  var newM = Map.fromEntries(occ.entries.toList()..sort((a,b) => b.value.compareTo(a.value)));

  var res = 1;
  int i = 0;
  for(final e in newM.entries){
    if(i==3) break;
    res *= e.key;
    i++;
    print(e.key);
  }

  return res;
}

dynamic part2(String input) {
  var list = input.findIntList();
  Map<int, int> occ = {};
  for(var i in list){
    if(occ.containsKey(i)){
      occ[i] = occ[i]! + 1;
    }else{
      occ[i] = 1;
    }
  }
  var newM = Map.fromEntries(occ.entries.toList()..sort((a,b) => a.value.compareTo(b.value)));

  var res = 1;
  int i = 0;
  for(final e in newM.entries){
    if(i==3) break;
    res *= e.key;
    i++;
    print(e.key);
  }

  return res;
}
