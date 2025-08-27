class DrinkList {
  final String title;
  final int price;
  final String description;
  final String imageUrl;
  final String img;

  DrinkList({
    required this.title,
    required this.price,
    required this.description,
    required this.imageUrl,
    required this.img,
  });
}

List<DrinkList> drinks = [
  DrinkList(
    title: 'Strawberry Smoothie',
    price: 10,
    imageUrl: 'images/gobolet.png',
    img: 'images/fraise1.png',
    description: "Cold,creamy, thick mango smoothie filled with juicy mango",
  ),
  DrinkList(
    title: 'Mango Smoothie',
    price: 15,
    imageUrl: 'images/gobolet.png',
    img: 'images/mangue2.png',
    description: "Cold,creamy, thick mango smoothie filled with juicy mango",
  ),
  DrinkList(
    title: 'Coconut Smoothie',
    price: 17,
    imageUrl: 'images/gobolet.png',
    img: 'images/mint2.png',
    description: "Cold,creamy, thick mango smoothie filled with juicy mango",
  ),
  DrinkList(
    title: 'Strawberry Smoothie',
    price: 10,
    imageUrl: 'images/gobolet.png',
    img: 'images/mt1.png',
    description: "Cold,creamy, thick mango smoothie filled with juicy mango",
  ),
  DrinkList(
    title: 'Mango Smoothie',
    price: 15,
    imageUrl: 'images/gobolet.png',
    img: 'images/fraise1.png',
    description: "Cold,creamy, thick mango smoothie filled with juicy mango",
  ),
];
