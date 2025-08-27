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
  List<DrinkList> favorites = [];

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

  void favoriteAction(DrinkList drink) {
    favorites.contains(drink) ? favorites.remove(drink) : favorites.add(drink);
    setState(() {});
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          favorites.contains(drink)
              ? '${drink.title} bien ajouté aux favories'
              : '${drink.title} a été retiré des favories',
        ),
        backgroundColor: favorites.contains(drink) ? Colors.green : Colors.red,
        duration: Duration(seconds: 2),
        action: SnackBarAction(
          label: 'ok',
          onPressed: () {
            ScaffoldMessenger.of(context).hideCurrentMaterialBanner();
          },
        ),
      ),
    );
  }

  Widget listContainer(DrinkList drink) {
    return Stack(
      children: [
        // le container blanc
        InkWell(
          child: Container(
            padding: EdgeInsets.only(left: 20),
            child: ClipPath(
              clipper: cardClipper(),
              child: Container(height: 225, width: 185, color: Colors.white),
            ),
          ),
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => DrinkDetails(drink: drink),
              ),
            );
          },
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
          right: 20,
          child: InkWell(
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
              child: Icon(
                favorites.contains(drink)
                    ? Icons.favorite
                    : Icons.favorite_border,
                size: 27,
                color: favorites.contains(drink) ? Colors.red : Colors.black,
              ),
            ),
            onTap: () {
              favoriteAction(drink);
            },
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
          IconButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => DrinkDetails(drink: drinks[0]),
                ),
              );
            },
            icon: Container(
              padding: EdgeInsets.all(5),
              decoration: BoxDecoration(
                color: const Color(0xFFC36657),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(Icons.chevron_right, size: 30, color: Colors.white),
            ),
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

            SizedBox(height: 10),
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
                    height: 510,
                    child: ListView(
                      padding: EdgeInsets.only(left: 55, right: 0),
                      children: drinks
                          .where(
                            (drink) =>
                                drink.categories.contains(selectedCategorie),
                          )
                          .map((drink) {
                            return listContainer(drink);
                          })
                          .toList(),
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
