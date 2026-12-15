

class MenuModel {
  final String image;
    final String text;
  final String price1;
  final String price2;

  MenuModel({
  required this.image,
  required this.text,
  required this.price1,
  required this.price2,


});
}

List<MenuModel> menuInfo=[

MenuModel(image: "assets/cheese Burger.png", text: "Classic Cheese Burger\n (400 Cals)", price1: "\$5.89 " "", price2: "\$4.59"),
MenuModel(image: "assets/Cheese Sesame.png", text: "Simply Cheese with\n Sesame Seed buns", price1: "\$4.89", price2: "\$3.59"),
MenuModel(image: "assets/veggie.png", text: "Veggie & Bacon Hot\n Sauce Sandwich", price1: "\$6.89", price2: "\$5.59"),
MenuModel(image: "assets/western BBQ.png", text: "Western BBQ\n Cheeseburger", price1: "\$5.89", price2: " \$4.59"),
MenuModel(image: "assets/Bacon.png", text: "Bacon and Veggies Salad", price1: "\$5.89", price2: "\$4.59"),


];