import 'package:amoria/models/catalog_items.dart';
import 'package:amoria/models/option.dart';
import 'package:flutter/material.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  OptionList selectedOption = options[0];
  OptionList myOption = options[1];
  CatalogItems firstItem = categories[0];

  Widget optionContainer(OptionList option) {
    return InkWell(
      child: Container(
        padding: option == selectedOption
            ? const EdgeInsets.all(7)
            : EdgeInsets.zero,
        //width: 100,
        //color: const Color(0xFF9682B6),
        decoration: BoxDecoration(
          color: option == selectedOption
              ? const Color(0xFF9682B6)
              : const Color(0xFFDADADA),
          borderRadius: option == selectedOption
              ? BorderRadius.circular(7)
              : BorderRadius.circular(0),
          border: option == myOption
              ? Border(
                  left: BorderSide(color: const Color(0xFFC6C6C6), width: 2),
                  right: BorderSide(color: const Color(0xFFC6C6C6), width: 2),
                )
              : null,
        ),
        child: Text(
          option.text,
          textAlign: TextAlign.center,
          style: TextStyle(
            color: option == selectedOption ? Colors.white : Colors.black,
            fontSize: 13,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
      onTap: () {
        selectedOption = option;
        setState(() {});
      },
    );
  }

  Widget categorieContainer(CatalogItems categorie) {
    return InkWell(
      child: Container(
        margin: EdgeInsets.only(right: 19),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: categorie == firstItem ? EdgeInsets.all(7) : null,
              width: 50,
              height: 50,
              decoration: BoxDecoration(
                color: categorie == firstItem ? const Color(0xFF9682B6) : null,
                borderRadius: BorderRadius.circular(10),
              ),
              child: categorie.icon != null
                  ? Icon(categorie.icon, size: 30, color: Colors.white)
                  : Image.asset(categorie.imageUrl, fit: BoxFit.cover),
            ),
            SizedBox(height: 7),

            Text(
              categorie.titleText,
              style: TextStyle(fontSize: 10, color: const Color(0xFF8C8C8C)),
            ),
          ],
        ),
      ),

      onTap: () {
        // Navigator.push(context, MaterialPageRoute(builder: ))
      },
    );
  }

  Widget popularItem(CatalogItems item) {
    return Container(
      //height: 237,
      margin: EdgeInsets.only(right: 17),
      padding: EdgeInsets.all(10),
      width: 270,
      decoration: BoxDecoration(
        color: const Color(0xFFFFFFFF),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: Image.asset(
              item.imageUrl,
              width: 250,
              height: 120,
              fit: BoxFit.cover,
            ),
          ),
          SizedBox(height: 10),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                item.titleText,
                style: TextStyle(
                  fontWeight: FontWeight.w400,
                  fontSize: 18,
                  color: const Color(0xFF8C8C8C),
                ),
              ),
              Row(
                children: [
                  Icon(Icons.star, color: Colors.yellow, size: 15),
                  Icon(Icons.star, color: Colors.yellow, size: 15),
                  Icon(Icons.star, color: Colors.yellow, size: 15),
                  Icon(Icons.star, color: Colors.yellow, size: 15),
                  Icon(Icons.star, color: Colors.yellow, size: 15),
                ],
              ),
            ],
          ),
          SizedBox(height: 5),

          Text(item.price ?? 'Indisponible', style: TextStyle(fontSize: 17)),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFFF4F4F4),
        title: Text(
          'FLORIST',
          style: TextStyle(fontSize: 16, letterSpacing: 4.5),
        ),
        centerTitle: true,
      ),
      body: Container(
        padding: EdgeInsets.all(10),
        color: const Color(0xFFF4F4F4),
        child: ListView(
          children: [
            // welcome line
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Welcome!',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.w500),
                ),
                //IconButton(onPressed: onPressed, icon: icon)
                Icon(Icons.person_rounded),
              ],
            ),

            SizedBox(height: 16),

            // options line
            Container(
              decoration: BoxDecoration(
                color: const Color(0xFFDADADA),
                borderRadius: BorderRadius.circular(10),
              ),
              //color: const Color(0xFFDADADA),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: options
                    .map((option) => Expanded(child: optionContainer(option)))
                    .toList(),
              ),
            ),

            SizedBox(height: 20),

            //calendar line
            Container(
              padding: EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: const Color(0xFF9682B6),
                borderRadius: BorderRadius.circular(
                  7,
                ).copyWith(bottomLeft: Radius.zero),
              ),
              child: Row(
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Need help?',
                        style: TextStyle(color: Colors.white, fontSize: 25),
                      ),
                      Text(
                        'Make an appointment or chat with us',
                        style: TextStyle(color: Colors.white, fontSize: 12),
                      ),
                    ],
                  ),
                  //IconButton(onPressed: , icon: Icon(Icons.calendar_month_outlined)),
                  Expanded(
                    child: Container(
                      alignment: Alignment.centerRight,
                      child: Icon(
                        Icons.calendar_month_outlined,
                        size: 50,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            SizedBox(height: 20),

            // categorie linE
            SizedBox(
              height: 75,
              child: ListView(
                scrollDirection: Axis.horizontal,
                children: categories
                    .map((categorie) => categorieContainer(categorie))
                    .toList(),
              ),
            ),

            SizedBox(height: 40),

            // populary list
            Text(
              'Popularity',
              style: TextStyle(fontSize: 19, fontWeight: FontWeight.w500),
            ),
            SizedBox(height: 15),
            SizedBox(
              height: 220,
              child: ListView(
                scrollDirection: Axis.horizontal,
                children: items.map((item) => popularItem(item)).toList(),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
