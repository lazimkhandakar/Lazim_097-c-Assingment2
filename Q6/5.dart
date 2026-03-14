class Camera {
  int? _id;
  String? _brand;
  String? _color;
  double? _price;

  Camera(this._id, this._brand, this._color, this._price);

  int? get id => _id;
  String? get brand => _brand;
  String? get color => _color;
  double? get price => _price;

  set id(int? value) => _id = value;
  set brand(String? value) => _brand = value;
  set color(String? value) => _color = value;
  set price(double? value) => _price = value;
}

void main() {
  Camera c1 = Camera(1, "Canon", "Black", 502000);
  Camera c2 = Camera(2, "Nikon", "Silver", 600);
  Camera c3 = Camera(3, "Sony", "Black", 550243500);

  List<Camera> cameras = [c1, c2, c3];

  for (var c in cameras) {
    print("ID: ${c.id}, Brand: ${c.brand}, Color: ${c.color}, Price: ${c.price}");
  }
}