class Laptop {
  int id;
  String name;
  int ram;

  Laptop(this.id, this.name, this.ram);
}

void main() {
  Laptop l1 = Laptop(1, 'HP', 8);
  Laptop l2 = Laptop(2, 'Dell', 16);
  Laptop l3 = Laptop(3, 'Lenovo', 12);

  List<Laptop> laptops = [l1, l2, l3];

  for (var l in laptops) {
    print('ID: ${l.id}, Name: ${l.name}, RAM: ${l.ram}GB');
  }
}
