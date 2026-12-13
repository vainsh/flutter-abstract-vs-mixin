import 'package:flutter_abstract_vs_mixin/abstract_class_example.dart';
import 'package:flutter_abstract_vs_mixin/mixin_example.dart';

void main() {
  print('--- Abstract Class Example ---');
  final dog = Dog('Buddy');
  dog.makeSound();
  dog.sleep();

  final cat = Cat('Milo');
  cat.makeSound();

  print('\n--- Mixin Example ---');
  final duck = Duck('Donald');
  duck.makeSound();
  duck.swim();
  duck.fly();

  final plane = Airplane('Boeing 737');
  plane.takeOff();
}
