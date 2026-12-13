// Abstract Class = "IS-A" relationship (a parent blueprint).
// - A class can only extend ONE abstract class.
// - It can have constructors, variables, normal methods, and abstract methods.

abstract class Animal {
  final String name;

  Animal(this.name);

  // Normal method shared by all animals
  void sleep() {
    print('$name is sleeping...');
  }

  // Abstract method: every child MUST write its own version
  void makeSound();
}

class Dog extends Animal {
  Dog(super.name);

  @override
  void makeSound() {
    print('$name says: Woof!');
  }
}

class Cat extends Animal {
  Cat(super.name);

  @override
  void makeSound() {
    print('$name says: Meow!');
  }
}
