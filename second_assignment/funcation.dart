import 'dart:io';

void main() {
  menu();
}

double balance = 0.0;
void show_balance() {
  print("~" * 20);
  print("your balance is: $balance");
  print("~" * 20);
}

double deposit() {
  print("enter the amount to deposit:");
  double? amount = double.tryParse(stdin.readLineSync()!);
  if (amount != null && amount > 0) {
    balance += amount;
  } else {
    print("the amount is incorrect");
  }
  return balance;
}

double withdraw() {
  print("enter the amount to withdraw");

  double? amount = double.tryParse(stdin.readLineSync()!);
  if (amount == null) {
    print("invalid input");
    return balance;
  }
  if (amount <= 0) {
    print("the amount is incorrect");
  } else if (amount > balance) {
    print("insufficient funds");
  } else {
    balance -= amount;
  }
  return balance;
}

void print_menu() {
  print("---- menu ----");
  print(" show balance choose:1");
  print(" deposit choose:2");
  print(" withdraw choose:3");
  print(" exit choose:4");
  print("-" * 20);
}

void menu() {
  for (;;) {
    print_menu();
    print("enter your choose:");
    int choice = int.parse(stdin.readLineSync()!);
    switch (choice) {
      case 1:
        show_balance();
        break;
      case 2:
        deposit();
        show_balance();
        break;
      case 3:
        withdraw();
        show_balance();
        break;
      case 4:
        exit(0);
      default:
        print("the choice is incorrect");
    }
  }
}
