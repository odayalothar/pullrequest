abstract class BankAccount {
  int accountanmebar;
  String accountname;
  double _balance;
  BankAccount(this.accountanmebar, this.accountname, this._balance);

  double get balance => this.balance;
  void printinfo() {
    print("numbar account :$accountanmebar");
    print("account name :$accountname");
    print("balance :$_balance");
  }
}

class savingaccount extends BankAccount {
  double _interstRate = 0.12;
  savingaccount(super.accountanmebar, super.accountname, super._balance);
  get interstRate => this._balance * this._interstRate;
  void Printvaving() {
    printinfo();
    print(" interst Rat :$interstRate");
  }
}

class checkingaccount extends BankAccount {
  double amount = 0.0;
  checkingaccount(super.accountanmebar, super.accountname, super._balance);

  set deposit(double amonut) {
    if (amonut > 0) {
      super._balance += amonut;
      print("deposit :$amonut");
      print("balance after deposit :$_balance");
    } else {
      print("the amount incorrect");
    }
  }

  set withdraw(double amount) {
    if (amount <= _balance) {

      super._balance -= amount;
      print("without :$amount");
      print("balance after withdraw :$_balance");
    } else {
      print("without false");
    }
  }

  void printchekinginfo() {
    printinfo();
    print("*" * 30);
  }
}

void main() {
  print("-" * 30);
  checkingaccount chek = checkingaccount(1, "oday", 5000);
  chek.printchekinginfo();
  chek.deposit = 2000;
  chek.withdraw = 4000;
  chek.printchekinginfo();
  print("-" * 20);
  savingaccount sving = savingaccount(2, "Maymunah", 20000);
  sving.Printvaving();
}
