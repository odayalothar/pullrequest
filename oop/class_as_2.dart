class car {
  int _carid;
  String _carname, _cartype;
  double _carprice;
  double _discount = 0.15;
  double _totalprice = 0.0;

  car(this._carid, this._carname, this._cartype, this._carprice);

  set carid(int id) {
    if (id > 0) {
      this._carid = id;
    }
  }

  set carname(String name) {
    this._carname = name;
  }

  set cartype(String type) {
    if (type == "sedan" || type == "sport" || type == "suv") {
      this._cartype = type;
    } else {
      print("car type incorect");
    }
  }

  set carprice(double price) {
    if (price > 0) {
      this._carprice = price;
    }
  }

  int get carid => this._carid;
  String get carname => this._carname;
  String get cartype => this._cartype;
  double get carprice => this._carprice;
  double get discount => this._carprice * this._discount;
  double get totalprice => this._carprice - (this._carprice * this._discount);

  void gotinfo() {
    print("-" * 50);
    print("car id is :$_carid");
    print("car name is :$_carname");
    print("car id is :$_cartype");
    print("car id is :$_carprice");
    print("car id is :$discount");
    print("car id is :$totalprice");
  }
}

void main() {
  car c1 = car(1, "BMW", "sport", 20000);
  c1.gotinfo();
  c1.carid = 2;
  c1.carname = "lixes";
  c1.cartype = "suv";
  c1.carprice = 35000;
  c1.gotinfo();
  car c2 = car(3, "marsides", "sport", 40000);
  c2.gotinfo();
  c2.carid = 2;
  c2.carname = "toyota";
  c2.cartype = "sedan";
  c2.carprice = 35000;
  c2.gotinfo();
}
