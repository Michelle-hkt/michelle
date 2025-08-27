import 'dart:async';
//import 'dart:developer';
import 'package:flutter/material.dart';
import 'package:shakes/models/drink_list.dart';
//import 'package:get/get.dart';
//import 'package:shakes/views/home.dart';

class DrinkDetails extends StatefulWidget {
  final DrinkList drink;

  const DrinkDetails({super.key, required this.drink});
  

  @override
  State<DrinkDetails> createState() => _DrinkDetailsState();
}

class _DrinkDetailsState extends State<DrinkDetails> {
  DrinkList get drink => widget.drink;
  int count = 0;
  Timer? _timer;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 152, 67, 53),
      body: Stack(
        children: [
          ListView(
            //padding: EdgeInsets.symmetric(horizontal: 20, vertical: 30),
            children: [
              Container(
                padding: EdgeInsets.symmetric(horizontal: 15),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    InkWell(
                      onTap: () {
                        //Get.offAll(() => Home());
                        Navigator.pop;
                      },
                      child: Container(
                        width: 40,
                        height: 35,
                        decoration: BoxDecoration(
                          color: const Color(0xFFC36657),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Center(
                          child: Icon(
                            Icons.chevron_left,
                            size: 37,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ),
                    Container(
                      width: 40,
                      height: 35,
                      decoration: BoxDecoration(
                        color: const Color(0xFFC36657),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Center(
                        child: Icon(
                          Icons.shopping_cart,
                          size: 26,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 230),

              Container(
                padding: EdgeInsets.only(left: 15, right: 15, top: 80),
                height: MediaQuery.of(context).size.height * 2 / 3,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(40),
                    topRight: Radius.circular(40),
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          drink.title,
                          style: TextStyle(
                            fontSize: 27,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        CircleAvatar(
                          radius: 19,
                          backgroundColor: Colors.red,
                          child: Icon(
                            Icons.favorite_outlined,
                            size: 27,
                            color: Colors.white,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 10),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Row(
                          children: [
                            Icon(Icons.star, color: Colors.amber, size: 28),
                            Icon(Icons.star, color: Colors.amber, size: 28),
                            Icon(Icons.star, color: Colors.amber, size: 28),
                            Icon(Icons.star, color: Colors.amber, size: 28),
                            Icon(Icons.star, color: Colors.amber, size: 28),
                          ],
                        ),
                        SizedBox(width: 10),
                        Container(
                          padding: EdgeInsets.symmetric(
                            horizontal: 9,
                            vertical: 5,
                          ),
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              begin: Alignment.topCenter,
                              end: Alignment.bottomCenter,
                              colors: [
                                const Color(0xFFA64C3E),
                                const Color(0xFFED8170),
                              ],
                            ),
                            //color: const Color(0xFFA64C3E),
                            borderRadius: BorderRadius.circular(15),
                          ),
                          child: Text(
                            "4.5/5",
                            style: TextStyle(color: Colors.white),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 13),
                    Text(
                      "Price \$${drink.price}",
                      style: TextStyle(
                        fontSize: 23,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 13),
                    Row(
                      children: [
                        GestureDetector(
                          child: Container(
                            width: 35,
                            height: 35,
                            decoration: BoxDecoration(
                              gradient: LinearGradient(
                                begin: Alignment.topCenter,
                                end: Alignment.bottomCenter,
                                colors: [
                                  const Color(0xFFA64C3E),
                                  const Color(0xFFED8170),
                                ],
                              ),
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: IconButton(
                              onPressed: () {
                                count++;
                                setState(() {});
                              },
                              icon: Icon(
                                Icons.add,
                                size: 20,
                                color: Colors.white,
                              ),
                            ),
                          ),
                          onLongPressStart: (_) {
                            _timer = Timer.periodic(
                              const Duration(milliseconds: 100),
                              (t) {
                                setState(() => count++);
                              },
                            );
                          },
                          onLongPressEnd: (_) {
                            _timer?.cancel();
                          },
                        ),
                        SizedBox(width: 8),
                        Text(
                          '$count',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 20,
                          ),
                        ),
                        SizedBox(width: 8),
                        GestureDetector(
                          child: Container(
                            width: 35,
                            height: 35,
                            decoration: BoxDecoration(
                              gradient: LinearGradient(
                                begin: Alignment.topCenter,
                                end: Alignment.bottomCenter,
                                colors: [
                                  const Color(0xFFA64C3E),
                                  const Color(0xFFED8170),
                                ],
                              ),
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: IconButton(
                              onPressed: () {
                                count == 0 ? 0 : count--;
                                setState(() {});
                              },
                              icon: Icon(
                                Icons.remove,
                                size: 20,
                                color: Colors.white,
                              ),
                            ),
                          ),
                          onLongPressStart: (_) {
                            _timer = Timer.periodic(
                              const Duration(milliseconds: 100),
                              (t) {
                                count == 0 ? null : setState(() => count--);
                              },
                            );
                          },
                          onLongPressEnd: (_) {
                            _timer?.cancel();
                          },
                        ),
                      ],
                    ),
                    SizedBox(height: 13),
                    SizedBox(
                      //width: Get.width * 2 / 3,
                      width: MediaQuery.of(context).size.width * 2 / 3,
                      child: Text(
                        drink.description,
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 18,
                        ),
                      ),
                    ),
                    SizedBox(height: 50),
                    Container(
                      alignment: Alignment.center,
                      child: Container(
                        padding: EdgeInsets.symmetric(vertical: 8),
                        alignment: Alignment.center,
                        width: 250,
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                            colors: [
                              const Color(0xFFA64C3E),
                              const Color(0xFFED8170),
                            ],
                          ),
                          borderRadius: BorderRadius.circular(25),
                        ),
                        child: Text(
                          "Buy Now",
                          style: TextStyle(
                            fontSize: 20,
                            color: Colors.white,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          Positioned(
            child: Image.asset('images/gobolet.png', width: 390, height: 390),
          ),
        ],
      ),
    );
  }
}
