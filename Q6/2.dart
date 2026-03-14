class House {
  int id;
  String name;
  double price;
  House(this.id, this.name, this.price);
}

void main() {
  House h1 = House(1, "Lucky", 2500);
  House h2 = House(2, "Crim", 3000);
  House h3 = House(3, "Palace", 4500);

  List<House> houses = [h1, h2, h3];

  for (var house in houses) {
    print("House ID: ${house.id}");
    print("House Name: ${house.name}");
    print("House Price: ${house.price}");
  
  }
}