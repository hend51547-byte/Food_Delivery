class RecommendedItemsData {
  String image;
  String txt1;
  String txt2;

  RecommendedItemsData({required this.image,required this.txt1,required this.txt2});
}

List<RecommendedItemsData> recItems = [
  RecommendedItemsData(image: "assets/images/food1.png", txt1: "BBQ Chicken Burger ", txt2: "KFC"),
  RecommendedItemsData(image: "assets/images/kfc.png", txt1: "KFC", txt2: "10565 Bramlea Road, Brampton, ON"),
  RecommendedItemsData(image: "assets/images/maclogo.png", txt1: "McDonald’s", txt2: "18915 Queens Road, Brampton, ON")

];