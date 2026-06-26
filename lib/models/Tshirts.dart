class Tshirts{
  final String name;
  final String price;
  final String imagepath;
  final String desc;
  int quantity;
  Tshirts({
    required this.name,
    required this.price,
    required this.imagepath,
    required this.desc,
    this.quantity = 1,
  });
}