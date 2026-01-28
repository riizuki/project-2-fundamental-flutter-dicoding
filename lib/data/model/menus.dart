import 'package:restaurant_submission/data/model/menu_item.dart';

class Menus {
  final List<MenuItem> foods;
  final List<MenuItem> drinks;

  Menus({required this.foods, required this.drinks});

  factory Menus.fromJson(Map<String, dynamic> json) {
    return Menus(
      foods: List<MenuItem>.from(
        (json['foods'] as List).map((x) => MenuItem.fromJson(x)),
      ),
      drinks: List<MenuItem>.from(
        (json['drinks'] as List).map((x) => MenuItem.fromJson(x)),
      ),
    );
  }
}
