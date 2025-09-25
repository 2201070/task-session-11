abstract class Vehicle {
  String _name;
  double _kmPerL;
  double _tank;

  Vehicle(this._name, this._kmPerL, this._tank) {
    if (_kmPerL <= 0 || _tank <= 0) {
      print("Error: Invalid values for $_name");
      _kmPerL = 1;
      _tank = 1;
    }
  }

  double fuel(double dist) {
    return dist / _kmPerL;
  }

  bool canRun(double dist) {
    return fuel(dist) <= _tank;
  }

  String get name => _name;
}

class Car extends Vehicle {
  int _pass;

  Car(String name, double kmPerL, double tank, this._pass)
    : super(name, kmPerL, tank) {
    if (_pass < 1) {
      print("Error: Invalid passengers in $name");
      _pass = 1;
    }
  }

  @override
  double fuel(double dist) {
    double factor = 1 - (_pass * 0.05);
    if (factor <= 0) factor = 0.1;
    return dist / (_kmPerL * factor);
  }
}

class Truck extends Vehicle {
  double _load;

  Truck(String name, double kmPerL, double tank, this._load)
    : super(name, kmPerL, tank) {
    if (_load < 0) {
      print("Error: Invalid load in $name");
      _load = 0;
    }
  }

  @override
  double fuel(double dist) {
    double factor = 1 - (_load / 10000);
    if (factor <= 0) factor = 0.1;
    return dist / (_kmPerL * factor);
  }
}

void main() {
  List<Vehicle> fleet = [
    Car("Corolla", 15, 40, 4),
    Truck("Volvo", 8, 60, 2000),
  ];

  List<double> trips = [100, 200, 300];

  for (var v in fleet) {
    double total = 0;
    bool ok = true;

    for (var d in trips) {
      total += v.fuel(d);
      if (!v.canRun(d)) ok = false;
    }

    print("Vehicle: ${v.name}");
    print("Total fuel: ${total}");

    if (!ok) {
      print("${v.name} cannot finish all trips!\n");
    } else {
      print("${v.name} can finish all trips!\n");
    }
  }
}
