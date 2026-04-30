import 'dart:io';
import 'dart:math';

//1
class Cup{
  double water;
  Cup(this.water);
  void drinkWater(double amount){
    print('было воды: $water мл');
    water = water - amount;
    if(water <= 0){
      water = 0;
    }
  }
}
class Person{
  String name;
  Person(this.name);
  void drinkCup(Cup cup, double amount){
    print('$name пьет $amount мл');
    cup.drinkWater(amount);
  }
}
//2
class Wardrobe {
  List<String> items;
  Wardrobe([List<String>? initialItems]) : items = initialItems ?? [];

  void putItems(String item) {
    items.add(item);
    print('в шкаф положили: $item');
  }
  void takeItem(String item){
    if (items.contains(item)){
      items.remove(item);
      print('из шкафа забрали: $item');
    }else{
      print('в шкафу нет вещи $item');
    }
  }
  void showItems(){
    if(items.isEmpty){
      print('шкаф пуст');
    }else{
      print('в шкаф лежит: ${items.join(', ')}');
    }
  }
}
//3
class Barbell{
  double maxLoad;
  double leftWeight;
  double rightWeight;

  Barbell(this.maxLoad) : leftWeight = 0, rightWeight = 0;

  void addLeft(double weight){
    if(leftWeight + rightWeight + weight <= maxLoad){
      leftWeight +=weight;
      print('Слева добавлено $weight кг. Всего: ${leftWeight + rightWeight} кг.');
    }
  }
  void addRight (double weight){
    if (leftWeight + rightWeight + weight <= maxLoad) {
      rightWeight += weight;
      print('Справа добавлено $weight кг. Всего: ${leftWeight + rightWeight} кг.');
  }
  }
  void showState(){
    print('Гриф: лево=$leftWeight, право=$rightWeight, сумма=${leftWeight + rightWeight} кг');
  }
}
//4
class CurrencyConverter {
  double usdToEur = 0.93;
  double usdToRub = 90.5;
  double usdToGbp = 0.79;

  double convert(double amount, String from, String to) {
    double inUsd;

    if (from == 'USD') {
      inUsd = amount;
    } else if (from == 'EUR') {
      inUsd = amount / usdToEur;
    } else if (from == 'RUB') {
      inUsd = amount / usdToRub;
    } else if (from == 'GBP') {
      inUsd = amount / usdToGbp;
    } else {
      throw Exception('Не поддерживаемая валюта: $from');
    }

    if (to == 'USD') {
      return inUsd;
    } else if (to == 'EUR') {
      return inUsd * usdToEur;
    } else if (to == 'RUB') {
      return inUsd * usdToRub;
    } else if (to == 'GBP') {
      return inUsd * usdToGbp;
    } else {
      throw Exception('Не поддерживаемая валюта: $to');
    }
  }

  void convertAndPrint(double amount, String from, String to) {
    double result = convert(amount, from, to);
    print('$amount $from = ${result.toStringAsFixed(2)} $to');
  }
}
//6
enum CarState { stop, drive, turn }

class Car {
  CarState state;
  Car() : state = CarState.stop;
  void drive() {
    state = CarState.drive;
    print('машина едет');
  }
  void stop() {
    state = CarState.stop;
    print('машина остановилась');
  }
  void turn() {
    state = CarState.turn;
    print('машина поворачивает');
  }
  void showState() {
    String readableState;
    if (state == CarState.stop) {
      readableState = 'машина стоит';
    } else if (state == CarState.drive) {
      readableState = 'машина едет';
    } else if (state == CarState.turn) {
      readableState = 'машина поворачивает';
    } else {
      readableState = 'неизвестное состояние';
    }
    print('текущее состояние: $readableState');
  }
}
//8
class Shape{
  double area() => 0;
  double perimetr() => 0;

  void show(){
    print('фигура: площадь = ${area()}, периметр = ${perimetr()}');
  }
}
class Rectangle extends Shape{
  double width;
  double height;

  Rectangle(this.height, this.width);

  double area(){
    return width * height;
  }
}
class Triangle extends Shape{
  double a;
  double b;

  Triangle(this.a, this.b);

  double area(){
    return (a *b) / 2;
  }
}
class Cirle extends Shape{
  double radius;

  Cirle(this.radius);

  double area(){
    return pi * radius * radius;
  }
}
//9
class NumberConverter {
  String decToHex(int decimal) {
    return decimal.toRadixString(16).toUpperCase();
  }

  String decToOct(int decimal) {
    return decimal.toRadixString(8);
  }

  int hexToDec(String hex) {
    return int.parse(hex, radix: 16);
  }

  int octToDec(String oct) {
    return int.parse(oct, radix: 8);
  }

  dynamic convert(String fromBase, String toBase, dynamic value) {
    if (fromBase == 'DEC' && toBase == 'HEX') {
      return decToHex(value as int);
    } else if (fromBase == 'DEC' && toBase == 'OCT') {
      return decToOct(value as int);
    } else if (fromBase == 'HEX' && toBase == 'DEC') {
      return hexToDec(value as String);
    } else if (fromBase == 'OCT' && toBase == 'DEC') {
      return octToDec(value as String);
    } else if (fromBase == toBase) {
      return value;
    } else {
      throw Exception('Преобразование из $fromBase в $toBase не поддерживается');
    }
  }
}

//10 
class ShapeList {
  List<Shape> shapes;

  ShapeList() : shapes = [];

  void addShape(Shape shape) {
    shapes.add(shape);
  }

  Shape maxArea() {
    Shape biggest = shapes[0];
    for (int i = 1; i < shapes.length; i++) {
      if (shapes[i].area() > biggest.area()) {
        biggest = shapes[i];
      }
    }
    return biggest;
  }

  void showAll() {
    for (var shape in shapes) {
      print('${shape.runtimeType} — площадь: ${shape.area().toStringAsFixed(2)}');
    }
  }
}
//11
class Tableware{
  String name;
  Tableware(this.name);
}
class Plate extends Tableware{
  Plate() : super('тарелка');
}
class Fork extends Tableware{
  Fork() : super('вилка');
}
class Spoon extends Tableware{
  Spoon() : super('ложка');
}
class Glass extends Tableware{
  Glass() : super('стакан');
}
class Table{
  List<Tableware> ittems;
  Table() : ittems = [];

  void putIttem(Tableware ittem){
    ittems.add(ittem);
    print('на стол поставили: ${ittem.name}');
  }
  void removeIttem(Tableware ittem){
    if (ittems.contains(ittem)) {
      ittems.remove(ittem);
      print('со стола убрали: ${ittem.name}');
    } else {
      print('на столе нет: ${ittem.name}');
    }
  }
  void showIttems() {
    if (ittems.isEmpty) {
      print('стол пуст');
    } else {
      print('на столе: ${ittems.map((i) => i.name).join(', ')}');
    }
  }
}
void main(){
  //1
  print('кружка-----------------------');
  Cup myCup = Cup(300);
  Person kristi = Person('Вика');
  kristi.drinkCup(myCup, 100);
  print('осталось в кружке: ${myCup.water} мл');

  //2
  print('шкаф-----------------------------');
  Wardrobe myWardrobe = Wardrobe();
  myWardrobe.showItems();
  myWardrobe.putItems('футболка');
  myWardrobe.putItems('джинсы');
  myWardrobe.putItems('куртка');
  myWardrobe.showItems();

  myWardrobe.takeItem('футболка');
  myWardrobe.showItems();

  myWardrobe.takeItem("шапка");
  //3
  print('гриф---------------------------------');
  Barbell bar = Barbell(100);
  bar.addLeft(20);
  bar.addRight(20);
  bar.addLeft(30); 
  bar.addRight(40); 
  bar.showState();
  //4
  print('конвертация----------------------------');
  var converter = CurrencyConverter();

  converter.convertAndPrint(100, 'USD', 'EUR'); 
  converter.convertAndPrint(100, 'EUR', 'USD'); 
  converter.convertAndPrint(5000, 'RUB', 'USD');
  //6
  print('машина----------------------------------');
  Car myCar = Car(); 

  myCar.showState(); 

  myCar.drive();     
  myCar.showState();

  myCar.turn();      
  myCar.showState(); 
  myCar.stop();      
  myCar.showState();

  //8
  print('фигуры-------------------------------------');
  Rectangle rect = Rectangle(5, 4);
  Triangle tri = Triangle(3, 6);
  Cirle circ = Cirle(3);

  print('Площадь прямоугольника: ${rect.area()}');
  print('Площадь треугольника: ${tri.area()}');
  print('Площадь круга: ${circ.area().toStringAsFixed(2)}');

  //9
  print('системы счисления-----------------');

  var convert = NumberConverter();

  print(convert.convert('DEC', 'HEX', 255));     
  print(convert.convert('DEC', 'OCT', 64));      
  print(convert.convert('HEX', 'DEC', 'A5'));    
  print(convert.convert('OCT', 'DEC', '77'));    
  print(convert.convert('DEC', 'DEC', 123));

  //10 
  ShapeList list = ShapeList();

  list.addShape(Rectangle(5, 4));
  list.addShape(Triangle(3, 6));
  list.addShape(Cirle(3));

  print('все фигуры:');
  list.showAll();

  Shape biggest = list.maxArea();
  print('');
  print('максимальная площадь:');
  print('${biggest.runtimeType} — ${biggest.area().toStringAsFixed(2)}');

  //11
  Table table = Table();

  Plate plate = Plate();
  Fork fork = Fork();
  Spoon spoon = Spoon();
  Glass glass = Glass();

  table.showIttems();

  table.putIttem(plate);
  table.putIttem(fork);
  table.putIttem(spoon);
  table.putIttem(glass);

  table.showIttems();

  table.removeIttem(fork);
  table.showIttems();

  table.removeIttem(fork);
}
