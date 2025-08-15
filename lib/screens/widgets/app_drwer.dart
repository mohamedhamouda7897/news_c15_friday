import 'package:flutter/material.dart';

class AppDrawer extends StatelessWidget {
  Function onClick;

  AppDrawer({super.key, required this.onClick});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.grey.shade50,
      width: MediaQuery.of(context).size.width * .7,
      child: SafeArea(
        child: Column(
          children: [
            Container(
              color: Colors.white,
              height: 200,
              alignment: Alignment.center,
              child: Text("News App"),
            ),
            GestureDetector(
              onTap: () {
                onClick();
              },
              child: Padding(
                padding: const EdgeInsets.all(18.0),
                child: Row(
                  spacing: 18,
                  children: [Icon(Icons.home), Text("Go To Home")],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
