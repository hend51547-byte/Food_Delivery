class ItemsData {
  String image;
  String text;
  String price1;
  String price2;

  ItemsData({
  required this.image,required this.price1,
  required this.price2,required this.text});



}


List<ItemsData> items =[
  ItemsData(image:"assets/images/food1.png",price1: "\$5.89",price2: "\$4.59",text: "Classic Cheese Hamburger (400 Cals)" ),

  ItemsData(image:"assets/images/food2.png",price1: "\$4.89",price2: "\$3.59",text: "Simply Cheese with Sesame Seed buns" ),

  ItemsData(image:"assets/images/food1.png",price1: "\$5.89",price2: "\$4.59",text: "Classic Cheese Hamburger (400 Cals)" ),

];