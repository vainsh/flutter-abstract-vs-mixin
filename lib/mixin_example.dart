import 'abstract_class_example.dart';

// Mixin = "CAN-DO" / extra skill you plug into ANY class using `with`.
// - A class can use MULTIPLE mixins at the same time.
// - Mixins cannot have constructors.

mixin Swimmer {
  void swim() {
    print('Swimming in water...');
  }
}

mixin Flyer {
  void fly() {
    print('Flying in the sky...');
  }
}

// Duck IS an Animal, and CAN swim + fly.
class Duck extends Animal with Swimmer, Flyer {
  Duck(super.name);

  @override
  void makeSound() {
    print('$name says: Quack!');
  }
}

// Airplane is NOT an Animal, yet it can still reuse Flyer!
// That is why mixins are awesome: no fake parent class needed.
class Airplane with Flyer {
  final String model;

  Airplane(this.model);

  void takeOff() {
    print('$model is taking off...');
    fly();
  }
}
