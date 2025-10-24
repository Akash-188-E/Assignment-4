class Camera {
  int _id;
  String _brand;
  String _color;
  double _price;

  Camera(this._id, this._brand, this._color, this._price);

  int get id => _id;
  String get brand => _brand;
  String get color => _color;
  double get price => _price;

  set price(double newPrice) => _price = newPrice;
}

void main() {
  Camera c1 = Camera(1, 'Canon', 'Black', 55000);
  Camera c2 = Camera(2, 'Sony', 'Silver', 72000);
  Camera c3 = Camera(3, 'Nikon', 'Red', 65000);

  List<Camera> cameras = [c1, c2, c3];

  for (var c in cameras) {
    print(
      'ID: ${c.id}, Brand: ${c.brand}, Color: ${c.color}, Price: ${c.price}',
    );
  }
}
