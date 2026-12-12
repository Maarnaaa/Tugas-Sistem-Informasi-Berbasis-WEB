// Belajar Dart Dasar 8#: Pemrograman Berorientasi Objek (OOP) dalam Dart

// 1. Class dan Object

// Contoh Deklarasi Class
class Person {
  // Property (variabel dalam class)
  String name;
  int age;

  // Constructor (method khusus untuk inisialisasi object)
  Person(this.name, this.age);

  // Method (fungsi dalam class)
  void greet() {
    print('Halo, nama saya $name, usia saya $age tahun.');
  }
}

// 2. Constructor

// Default Constructor
class Car {
  String brand;
  String model;

  // Constructor biasa
  Car(this.brand, this.model);
}

// Named Constructor
class CarNamed {
  String brand;
  String model;

  CarNamed(this.brand, this.model);

  // Named constructor
  CarNamed.electric(String model)
      : brand = 'Tesla',
        model = model;
}

// Constructor dengan Initializer List
class Point {
  final int x;
  final int y;

  Point(int x, int y)
      : x = x,
        y = y {
    print('Point created at ($x, $y)');
  }
}

// 3. Inheritance (Pewarisan)

// Contoh Inheritance
class Animal {
  void eat() {
    print('Makan...');
  }
}

class Cat extends Animal {
  void meow() {
    print('Meow!');
  }
}

// Keyword super
class Dog extends Animal {
  @override
  void eat() {
    super.eat(); // Memanggil method eat() dari class induk
    print('Dog is eating...');
  }
}

// 4. Mixins

// Contoh Mixin
mixin Flyable {
  void fly() {
    print('Terbang...');
  }
}

class Bird with Flyable {} // Bird bisa terbang

// 5. Enkapsulasi (Access Modifier)

// Contoh Enkapsulasi
class BankAccount {
  String _accountNumber; // Private property

  BankAccount(this._accountNumber);

  // Getter untuk mengakses _accountNumber
  String get accountNumber => '****${_accountNumber.substring(6)}';
}

// 6. Polymorphism

// Contoh Polymorphism
class Animal2 {
  void makeSound() {
    print('Suara hewan...');
  }
}

class Dog2 extends Animal2 {
  @override
  void makeSound() {
    print('Guk guk!');
  }
}

// 7. Abstract Class

// Contoh Abstract Class
abstract class Shape {
  void draw(); // Abstract method (tanpa implementasi)
}

class Circle extends Shape {
  @override
  void draw() {
    print('Menggambar lingkaran...');
  }
}

// 8. Interface (Implicit)

// Contoh Interface
class Flyable2 {
  void fly() => print('Terbang...');
}

class Airplane implements Flyable2 {
  @override
  void fly() {
    print('Pesawat terbang...');
  }
}

void main() {
  // 1. Class dan Object

  // Membuat Object (Instance)
  var person1 = Person('Alice', 25); // Membuat object
  person1.greet(); // Output: Halo, nama saya Alice, usia 25 tahun

  // 2. Constructor

  // Default Constructor
  var car = Car('Toyota', 'Avanza');
  print('${car.brand} ${car.model}');

  // Named Constructor
  var tesla = CarNamed.electric('Model 3');
  print('${tesla.brand} ${tesla.model}');

  // Constructor dengan Initializer List
  var point = Point(10, 20);

  // 3. Inheritance (Pewarisan)
  var cat = Cat();
  cat.eat(); // Dari parent class (Animal)
  cat.meow(); // Dari child class (Cat)

  // Keyword super
  var dog = Dog();
  dog.eat();

  // 4. Mixins
  var bird = Bird();
  bird.fly(); // Output: Terbang...

  // 5. Enkapsulasi (Access Modifier)
  var account = BankAccount('1234567890');
  print(account.accountNumber); // Output: ****7890

  // 6. Polymorphism
  Animal2 animal1 = Animal2();
  Animal2 animal2 = Dog2(); // Polymorphism
  animal1.makeSound(); // Output: Suara hewan...
  animal2.makeSound(); // Output: Guk guk!

  // 7. Abstract Class
  var circle = Circle();
  circle.draw(); // Output: Menggambar lingkaran...

  // 8. Interface (Implicit)
  var airplane = Airplane();
  airplane.fly(); // Output: Pesawat terbang...
}