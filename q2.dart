import 'dart:math';

abstract class Shape {
  double area();
}

class Circle extends Shape {
  double _radius;
  Circle(this._radius) {
    if (_radius <= 0) {
      print("Invalid radius");
      _radius = 1;
    }
  }

  @override
  double area() => pi * _radius * _radius;
}

class Rectangle extends Shape {
  double _w, _h;
  Rectangle(this._w, this._h) {
    if (_w <= 0 || _h <= 0) {
      print("Invalid weight and height");
      _w = 1;
      _h = 1;
    }
  }

  @override
  double area() => _w * _h;
}

class Triangle extends Shape {
  double _b, _h;
  Triangle(this._b, this._h) {
    if (_b <= 0 || _h <= 0) {
      print("Invalid triangle");
      _b = 1;
      _h = 1;
    }
  }

  @override
  double area() => 0.5 * _b * _h;
}

double Cost(double area) {
  double result = 0;
  double x = area;

  if (x > 0) {
    double first = min(50, x);
    result += first * 1.5;
    x -= first;
  }
  if (x > 0) {
    double second = min(100, x);
    result += second * 1.25;
    x -= second;
  }
  if (x > 0) {
    result += x * 1.0;
  }
  return result;
}

void main() {
  List<Shape> shapes = [Circle(100), Rectangle(10, 5), Triangle(5, 10)];

  double totalArea = 0;
  for (var s in shapes) {
    totalArea += s.area();
  }

  double totalCost = Cost(totalArea);
  print(totalArea);
}
