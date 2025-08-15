import 'package:flutter/material.dart';
import 'package:loader_overlay/loader_overlay.dart';
import 'package:news_c15_friday/models/categories_model.dart';
import 'package:news_c15_friday/screens/pages/category_page.dart'
    show CategoriesPage;
import 'package:news_c15_friday/screens/widgets/app_drwer.dart';
import 'package:news_c15_friday/screens/widgets/source_widget.dart';

class HomeScreen extends StatefulWidget {
  static const String routeName = "HomeScreen";

  HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    return LoaderOverlay(
      child: Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          title: Text(
            categoriesModel == null ? "Home" : categoriesModel!.name!,
          ),
          backgroundColor: Colors.white,
          actions: [
            IconButton(
              onPressed: () {},
              icon: Icon(Icons.search, size: 30, color: Colors.black),
            ),
          ],
          centerTitle: true,
        ),

        drawer: AppDrawer(onClick: onDrawerClicked),
        body: categoriesModel == null
            ? CategoriesPage(onClick: onClick)
            : SourceWidget(catId: categoriesModel?.id ?? ""),
      ),
    );
  }

  CategoriesModel? categoriesModel = null;

  onDrawerClicked() {
    categoriesModel = null;
    Navigator.pop(context);
    setState(() {});
  }

  onClick(category) {
    print("route $category");
    categoriesModel = category;
    setState(() {});
  }
}
