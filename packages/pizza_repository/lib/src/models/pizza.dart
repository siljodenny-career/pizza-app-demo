import 'package:pizza_repository/src/entities/pizza_entity.dart';

import 'macros.dart';

class Pizza {
  String pizzaId;
  String name;
  String description;
  int picture;
  bool isVeg;
  int spicy;
  int price;
  int discount;
  Macros macros;

  Pizza({
    required this.pizzaId,
    required this.description,
    required this.discount,
    required this.isVeg,
    required this.macros,
    required this.name,
    required this.picture,
    required this.price,
    required this.spicy,
});

  PizzaEntity toEntity() {
    return PizzaEntity(
      pizzaId: pizzaId,
      description: description,
      discount: discount,
      isVeg: isVeg,
      macros: macros,
      name: name,
      picture: picture,
      price: price,
      spicy: spicy,
    );
  }

  static Pizza fromEntity(PizzaEntity entity) {
    return Pizza(
      pizzaId: entity.pizzaId,
      description: entity.description,
      discount: entity.discount,
      isVeg: entity.isVeg,
      macros: entity.macros,
      name: entity.name,
      picture: entity.picture,
      price: entity.price,
      spicy: entity.spicy,
    );
  }
}
