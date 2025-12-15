import 'dart:io';

void main() {
  car car_1 = car("bmw", 2020, 5, true, 20000);
  car_1.printinfo();
  print(" enter the brand:");
  String? brand = stdin.readLineSync();
  print(" enter the year:");
  int? year = int.parse(stdin.readLineSync()!);
  print(" enter the passengercapacity:");
  int? passengercapacity = int.parse(stdin.readLineSync()!);
  print(" enter the iselectric:");
  bool? iselectric = bool.parse(stdin.readLineSync()!);
  print(" enter the parse:");
  double price = double.parse(stdin.readLineSync()!);

  car car_2 = car(brand, year, passengercapacity, iselectric, price);
  car_2.printinfo();
}

class car {
  String? brand;
  int? year, passengercapacity;
  bool? iselectric;
  double price;

  car(
    this.brand,
    this.year,
    this.passengercapacity,
    this.iselectric,
    this.price,
  );
  bool checkelctic() {
    if (this.iselectric == true) {
      return true;
    } else {
      return false;
    }
  }

  int? checkyear() {
    if (this.year! >= 1890 && this.year! <= 2025) {
      return this.year;
    } else {
      return 0;
    }
  }

  double calculatprice() {
    return price * 0.10;
  }

  void printinfo() {
    print("brand car is $brand");
    print("car is electric ${checkelctic()}");
    print("car year is ${checkyear()}");
    print("brand car is ${calculatprice()}");
    print("price car is:$price");
    print("-" * 30);
  }
}
