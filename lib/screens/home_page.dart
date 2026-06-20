import 'package:flutter/material.dart';
import 'package:toku/Components/category_item.dart';
import 'package:toku/screens/colorsPage.dart';
import 'package:toku/screens/family_member.dart';
import 'package:toku/screens/numberspage.dart';
import 'package:toku/screens/pharessPage.dart';

class Homepage extends StatelessWidget {
  const Homepage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFEF6DB),
      appBar: AppBar(
        title: const Text(
          'Toku',
          style: TextStyle(color: Colors.white),
        ),
        backgroundColor: const Color(0xFF46322B),
      ),
      body: Column(
        children: [
          Category(
              text: "Numbers",
              onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) {
                      return const NumbersPage();
                    }),
                  ),
              color: const Color(0xFFEF9235)),
          Category(
            onTap: () =>
                Navigator.push(context, MaterialPageRoute(builder: (context) {
              return const Family_Members();
            })),
            text: "Family Members",
            color: const Color(0xFF4CAF50),
          ),
          Category(
            text: "Colors",
            color: const Color(0xFF2196F3),
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (context) {
                return const ColorsPage();
              }),
            ),
          ),
          Category(
            text: "Phrases",
            color: const Color(0xFF9C27B0),
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (context) {
                return const PharessPage();
              }),
            ),
          ),
        ],
      ),
    );
  }
}
