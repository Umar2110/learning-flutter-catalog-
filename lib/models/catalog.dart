class CatalogModel {
  static List<Item> items = [];
  static Item getById(int id) =>
      items.firstWhere((element) => element.id == id, orElse: null);
  static Item getByPosition(int pos) => items[pos];
}

class Item {
  final int id;
  final String name;
  final String desc;
  final String color;
  final int price;
  final String image;

  Item({
    required this.id,
    required this.name,
    required this.desc,
    required this.color,
    required this.price,
    required this.image,
  });

  factory Item.fromMap(Map<String, dynamic> map) {
    return Item(
      id: map["id"] ?? "",
      name: map["name"] ?? "",
      desc: map["desc"] ?? "",
      price: int.tryParse(map["price"].toString()) ?? 0,
      color: map["color"] ?? "",
      image: map["image"] ?? "",
    );
  }

  toMap() => {
    "id": id,
    "name": name,
    "desc": desc,
    "price": price,
    "color": color,
    "image": image,
  };
}
