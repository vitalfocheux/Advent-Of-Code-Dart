// Advent of Code 2026 - Day 05
import 'package:root_utils/root_utils.dart';

void main() async {
  AOCD aocd = await AOCD.create(2026, 05); 

  final clock = Stopwatch()..start();

  print(part1(aocd.asStr));

  clock.stop();
  print("${clock.elapsedMilliseconds / 1000} s");

  clock.start();

  print(part2(aocd.asStr));

  clock.stop();
  print("${clock.elapsedMilliseconds / 1000} s");
}

int addToDisplay(int display, int a){
  if(display == 0) return a;
  String d = display.toString() + a.toString();
  return int.parse(d);
}

int multToDisplay(int display, int a){
  if(display == 0) return 0;
  return display * a;
}

int multToDisplayNotExceed4Digits(int display, int a){
  if(display == 0) return 0;
  int m = display * a;
  if(m.toString().length > 4) return display;
  return m;
}

int divToDisplay(int display, int a){
  return (display / a).floor();
}

int replacesToDisplay(int display, int a, int b){
  String d = display.toString().replaceAll(RegExp(a.toString()), b.toString());
  return int.parse(d);
}

int octToDisplay(int display){
  return int.parse(display.toRadixString(8));
}

int bkspToDIsplay(int display){
  return (display / 10).floor();
}

int doButton(String button, int display){
  if(button.contains('*')){
    return multToDisplay(display, button.findInt());
  }
  if(button.contains('/')){
    return divToDisplay(display, button.findInt());
  }
  if(button.contains('->')){
    final ints = button.findIntList();
    return replacesToDisplay(display, ints[0], ints[1]);
  }
  if(button.contains('oct')){
    return octToDisplay(display);
  }
  if(button.contains('bksp')){
    return bkspToDIsplay(display);
  }
  return addToDisplay(display, button.findInt());
}

int doButtonNotExceed4Digits(String button, int display){
  if(button.contains('*')){
    return multToDisplay(display, button.findInt());
  }
  if(button.contains('/')){
    return divToDisplay(display, button.findInt());
  }
  if(button.contains('->')){
    final ints = button.findIntList();
    return replacesToDisplay(display, ints[0], ints[1]);
  }
  if(button.contains('oct')){
    return octToDisplay(display);
  }
  if(button.contains('bksp')){
    return bkspToDIsplay(display);
  }
  return addToDisplay(display, button.findInt());
}

dynamic part1(String input) {
  int res = 0;
  final buttons = input.split(' ');
  Set<int> once = {};
  for(var i = 0; i < buttons.length; i++){
    int display1 = doButton(buttons[i], 0);
    once.add(display1);
    for(var j = 0; j < buttons.length; j++){
      int display2 = doButton(buttons[j], display1);
      once.add(display2);
      for(int k = 0; k < buttons.length; k++){
        int display3 = doButton(buttons[k], display2);
        once.add(display3);
      }
    }
  }
  print(once);
  return once.fold(0, (a,b) => a+b);
}

void doButtons(List<String> buttons, Set<int> once, int display, bool addToOnce){
  if(!addToOnce) return;
  for(var i = 0; i < buttons.length; i++){
    int d = doButtonNotExceed4Digits(buttons[i], display);
    if(d.toString().length > 4){
      addToOnce = once.add(display);
      doButtons(buttons, once, display, addToOnce);
    }else{
      addToOnce = once.add(d);
      doButtons(buttons, once, d, addToOnce);
    }
    
    
  }
}

dynamic part2(String input) {
  final buttons = input.split(' ');
  Set<int> once = {};
  doButtons(buttons, once, 0, true);
  return once.fold(0, (a,b) => a+b);
}
