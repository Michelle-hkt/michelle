import 'package:flutter/material.dart';
//import 'package:get/get.dart';
import 'package:shakes/models/categories.dart';
import 'package:shakes/models/drink_list.dart';
import 'package:shakes/views/drink_details.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  Categories selectedCategorie = categories[0];

  Widget menu(Categories categorie) {
    return InkWell(
      child: Container(
        //margin: EdgeInsets.only(bottom: 10),
        padding: categorie == selectedCategorie
            ? EdgeInsets.only(top: 15, bottom: 15, right: 10, left: 10)
            : EdgeInsets.zero,
        decoration: BoxDecoration(
          color: categorie == selectedCategorie
              ? const Color(0xFFA64C3E)
              : null,
          borderRadius: BorderRadius.circular(8),
        ),
        child: RotatedBox(
          quarterTurns: -1,
          child: Text(
            categorie.text,
            style: TextStyle(
              color: Colors.white,
              fontSize: 17,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
      onTap: () {
        selectedCategorie = categorie;
        setState(() {});
      },
    );
  }

  Widget listContainer(DrinkList drink) {
    return InkWell(
      child: Stack(
        children: [
          // le container blanc
          Container(
            padding: EdgeInsets.only(left: 20),
            child: ClipPath(
              clipper: cardClipper(),
              child: Container(height: 225, width: 185, color: Colors.white),
            ),
          ),

          // le jus
          Positioned(
            top: -10,
            left: -15,
            //child: Image.asset(drink.img, height: 175, width: 200),
            child: Image.asset(drink.img, height: 175, width: 200),
          ),

          // l'icone de favorie
          Positioned(
            top: 55,
            right: 10,
            child: Container(
              width: 35,
              height: 35,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(18),
                color: Colors.white,
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.5),
                    spreadRadius: 0.1,
                    blurRadius: 4,
                    offset: Offset(1, 2),
                  ),
                ],
              ),
              child: Icon(Icons.favorite_border, size: 27),
            ),
          ),

          // les text
          Positioned(
            bottom: 0,
            left: 40,
            child: SizedBox(
              width: 110,
              child: Text(
                "${drink.title} \$${drink.price}",
                style: TextStyle(
                  color: const Color(0xFFC36657),
                  fontSize: 17.5,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
        ],
      ),
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => DrinkDetails(drink: drink)),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF80372C),
      appBar: AppBar(
        backgroundColor: const Color(0xFF80372C),
        title: Text(
          "Welcome!",
          style: TextStyle(fontSize: 30, color: Colors.white),
        ),
        actions: [
          InkWell(
            child: Container(
              margin: EdgeInsets.only(right: 20),
              width: 40,
              height: 35,
              decoration: BoxDecoration(
                color: const Color(0xFFA64C3E),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Center(
                child: Icon(Icons.chevron_right, size: 37, color: Colors.white),
              ),
            ),
            onTap: () {
              //Get.to(() => DrinkDetails());
              /* Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => DrinkDetails()),
              ); */
            },
          ),
        ],
      ),
      body: Container(
        padding: EdgeInsets.only(top: 20, left: 20, right: 20, bottom: 0),
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Shakes',
                  style: TextStyle(fontSize: 25, color: Colors.white),
                ),
                SizedBox(height: 15),
                Container(
                  padding: EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Row(
                    children: [
                      Icon(Icons.search, size: 30),
                      Text(
                        "Search",
                        style: TextStyle(
                          color: const Color(0xFF717070),
                          fontSize: 17,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),

            SizedBox(height: 30),
            // menu & list
            Row(
              //mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                // Menu
                Container(
                  height: 410,
                  padding: EdgeInsets.only(right: 5),
                  decoration: BoxDecoration(
                    border: Border(
                      right: BorderSide(color: Colors.white, width: 2),
                    ),
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: categories
                        .map((categorie) => menu(categorie))
                        .toList(),
                  ),
                ),

                // list
                Expanded(
                  child: SizedBox(
                    height: 520,
                    child: ListView(
                      padding: EdgeInsets.only(left: 55, right: 0),
                      children: drinks.map((drink) {
                        return listContainer(drink);
                      }).toList(),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

// ignore: camel_case_types
class cardClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    var radius = 25.0;
    var path = Path();

    path.moveTo(0, size.height * 0.33);
    path.lineTo(0, size.height - radius);
    path.quadraticBezierTo(0, size.height, radius, size.height);

    path.lineTo(size.width - radius, size.height);
    path.quadraticBezierTo(
      size.width,
      size.height,
      size.width,
      size.height - radius,
    );

    path.lineTo(size.width, radius * 2);
    path.quadraticBezierTo(size.width, 0, size.width - radius * 4, radius * 2);

    path.lineTo(radius, size.height * 0.33 + 10);
    path.quadraticBezierTo(
      0,
      size.height * 0.33 + radius,
      0,
      size.height * 0.33 + radius * 2,
    );

    return path;
  }

  @override
  bool shouldReclip(covariant CustomClipper<Path> oldClipper) {
    return true;
  }
}
