import '../models/macros.dart';
import '../entities/macros_entity.dart';

class PizzaEntity {
  String pizzaId;
  String name;
  String description;
  int picture;
  bool isVeg;
  int spicy;
  int price;
  int discount;
  Macros macros;

  PizzaEntity({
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

  Map<String, Object?> toDocument() {
    return {
      'pizzaId': pizzaId,
      'description': description,
      'discount': discount,
      'isVeg': isVeg,
      'macros': macros.toEntity().toDocument(),
      'name': name,
      'picture': picture,
      'price': price,
      'spicy': spicy,
    };
  }

  static PizzaEntity fromDocument(Map<String, dynamic> doc) {
    return PizzaEntity(
      pizzaId: doc['pizzaId'],
      description: doc['description'],
      discount: doc['discount'],
      isVeg: doc['isVeg'],

      name: doc['name'],
      picture: doc['picture'],
      price: doc['price'],
      spicy: doc['spicy'],
      macros: Macros.fromEntity(MacrosEntity.fromDocument(doc['macros'])),
    
    );
  }
}
