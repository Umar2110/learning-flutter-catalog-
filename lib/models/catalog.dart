class CatalogModel {
  static final items = [
    Item(
      id: 1,
      name: "Samsung Galaxy S10",
      desc: "Samsung Galaxy S10 launched in 2019",
      price: 2000,
      color: "#000000",
      image:
          "https://media.gettyimages.com/id/1172713040/photo/a-samsung-galaxy-s10-smartphone-taken-on-march-20-2019.jpg?s=612x612&w=0&k=20&c=AUxr_OAfbSmDeRypvPrFdyvSvEImjDqHp3zfPOnqtjE=",
    ),
  ];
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
}
