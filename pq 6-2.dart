class House {
  int id;
  String name;
  double price;

  House(this.id, this.name, this.price);
}

void main() {
  List<House> houses = [
    House(1, 'Lake View', 2500000),
    House(2, 'Hill Side', 1800000),
    House(3, 'City Center', 3200000),
  ];

  for (var h in houses) {
    print('ID: ${h.id}, Name: ${h.name}, Price: ${h.price}');
  }
}
