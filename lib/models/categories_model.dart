class CategoriesModel {
  String? name;
  String? image;
  String? id;

  CategoriesModel({this.id, this.name, this.image});

  static List<CategoriesModel> getCategories() {
    return [
      CategoriesModel(
        image: "assets/images/gen.png",
        id: "general",
        name: "General",
      ),
      CategoriesModel(
        image: "assets/images/bus.png",
        id: "business",
        name: "Business",
      ),
      CategoriesModel(
        image: "assets/images/enter.png",
        id: "entertainment",
        name: "Entertainment",
      ),
      CategoriesModel(
        image: "assets/images/health.png",
        id: "health",
        name: "Health",
      ),
      CategoriesModel(
        image: "assets/images/science.png",
        id: "science",
        name: "Science",
      ),
      CategoriesModel(
        image: "assets/images/tech.png",
        id: "technology",
        name: "Technology",
      ),
      CategoriesModel(
        image: "assets/images/sport.png",
        id: "sports",
        name: "Sports",
      ),

    ];
  }
}
