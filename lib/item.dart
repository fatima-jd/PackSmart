class Item {
  String name;
  String category;
  bool isPacked;

  Item({
    required this.name,
    required this.category,
    this.isPacked = false,
  });
}