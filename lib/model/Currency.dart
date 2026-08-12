
class Currency {
  String name;
  dynamic price;
  dynamic change_percent;

  Currency({
    required this.name,
    required this.price,
    required this.change_percent,
  });
factory Currency.fromjson(Map<String,dynamic>json){
  return Currency(name: json["name"],
  price: json["price"],
  change_percent: json["change_percent"]
  );
}

}
