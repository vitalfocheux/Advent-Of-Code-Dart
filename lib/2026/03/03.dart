// Advent of Code 2026 - Day 03
import 'package:root_utils/root_utils.dart';

void main() async {
  AOCD aocd = await AOCD.create(2026, 03); 
  print(part1(aocd.asStr));
  print(part2(aocd.asStr));
}

dynamic part1(String input) {
  int res = 0;
  final grid = Matrix2<String>.fromString(input, '\n', '');
  for(int x = 0; x < grid.cols; x++){
    for(int y = 0; y < grid.rows; y++){
      if(grid[(y,x)] != '#') continue;
      for(int i = 1; i+y < grid.rows && i+x < grid.cols; i++){
        if(grid[(y+i,x)] == '#' && grid[(y,x+i)] == '#' && grid[(y+i,x+i)] == '#'){
          res++;
        }
      }
    }
  }
  return res;
}

dynamic part2(String input) {
  int res = 0;
  final grid = Matrix2<String>.fromString(input, '\n', '');
  for(int x = 0; x < grid.cols; x++){
    for(int y = 0; y < grid.rows; y++){
      if(grid[(y,x)] != '#') continue;
      for(int dx = 1; dx < grid.cols-x; dx++){
        for(int dy = 0; dy < grid.rows-dx-y; dy++){
          try {
            if(grid[(y+dy,x+dx)] == '#' && 
              grid[(y+dy+dx,x+dx-dy)] == '#' && 
              grid[(y+dx,x-dy)] == '#') {
              res++;
            }
          } on RangeError catch (_) {
            continue;
          }           
        }
      }
    }
  }
  return res;
}
