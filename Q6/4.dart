class Animal {
  int? id;
  String? name;
  String? color;

  Animal({this.id, this.name, this.color});
}

class Cat extends Animal {
  String? sound;

  Cat({int? id, String? name, String? color, this.sound}): super(id: id, name: name, color: color);
}

void main() {
  Cat cat1 = Cat(id: 27, name: "Ninja", color: "Gray and White", sound: "Meow");
  print("ID: ${cat1.id}\nName: ${cat1.name}\nColor: ${cat1.color}\nSound: ${cat1.sound}");
}