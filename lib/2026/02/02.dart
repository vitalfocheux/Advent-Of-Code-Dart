// Advent of Code 2026 - Day 02
import 'package:root_utils/root_utils.dart';

void main() async {
  AOCD aocd = await AOCD.create(2026, 02); 
  // print(part1(aocd.asStr));
  print(part2(aocd.asStr));
}

String waypoints = "roygbvroygbv";

dynamic part1(String input) {
  Map<String,Map<String,int>> waypoints_dist = {};

  for(int i = 0; i < waypoints.length; i++){
    int k = 0;
    for(int j = i+1; j < waypoints.length; j++){
      k++;
      if(waypoints_dist[waypoints[i]] == null) waypoints_dist[waypoints[i]] = {waypoints[j] : k};
      if(waypoints_dist[waypoints[i]]!.containsKey(waypoints[j])) continue;
      waypoints_dist[waypoints[i]]!.addAll({waypoints[j] : k});
    }
  }

  String start = "r";
  var res = 0;

  for(final c in input.split('')){
    res += waypoints_dist[start]![c]!;
    start = c;
  }

  return res;
}

dynamic part2(String input) {
  // roygbv
  var nb_r = 0;
  var nb_o = 0;
  var nb_y = 0;
  var nb_g = 0;
  var nb_b = 0;
  var nb_v = 0;
  for(final c in input.split('')){
    switch(c){
      case "r": nb_r++; break;
      case "o": nb_o++; break;
      case "y": nb_y++; break;
      case "g": nb_g++; break;
      case "b": nb_b++; break;
      case "v": nb_v++; break;
    }
  }
  String res = "r"*nb_r + "v"*nb_v + "b"*nb_b + "g"*nb_g + "y"*nb_y + "o"*nb_o;
  return part1(res);
}
