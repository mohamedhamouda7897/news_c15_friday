import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:news_c15_friday/models/categories_model.dart';

class CategoriesPage extends StatelessWidget {
  CategoriesPage({super.key,required this.onClick});

  Function onClick;
  List<CategoriesModel> categories = CategoriesModel.getCategories();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: ListView.separated(
        separatorBuilder: (context, index) => SizedBox(height: 8),
        itemBuilder: (context, index) {
          return GestureDetector(
            onTap: () {
              onClick(categories[index]);
            },
            child: Container(
              decoration: BoxDecoration(borderRadius: BorderRadius.circular(24)),
              child: Stack(
                alignment: index.isOdd
                    ? Alignment.bottomLeft
                    : Alignment.bottomRight,
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(24),
                    child: Image.asset(categories[index].image ?? ""),
                  ),

                  Container(
                    margin: EdgeInsets.symmetric(horizontal: 12, vertical: 12),
                    // padding: EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(55),
                      color: Colors.white.withOpacity(.5),
                    ),

                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        if (index.isOdd)
                          CircleAvatar(
                            backgroundColor: Colors.white,
                            radius: 30,
                            child: Icon(Icons.arrow_back_ios, size: 35),
                          ),
                        Padding(
                          padding: const EdgeInsets.all(12.0),
                          child: Text(
                            "View All",
                            style: GoogleFonts.poppins(
                              fontSize: 24,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                        if (index.isEven)
                          CircleAvatar(
                            backgroundColor: Colors.white,
                            radius: 30,
                            child: Icon(Icons.arrow_forward_ios, size: 35),
                          ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          );
        },
        itemCount: categories.length,
      ),
    );
  }
}
