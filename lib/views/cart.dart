import 'package:amoria/models/catalog_items.dart';
import 'package:flutter/material.dart';

class Cart extends StatefulWidget {
  final List<CatalogItems> cartList;
  final Function(int)? onBack;
  const Cart({super.key, required this.cartList, this.onBack});

  @override
  State<Cart> createState() => _CartState();
}

class _CartState extends State<Cart> {
  @override
  Widget build(BuildContext context) {
    int myCartListLength = widget.cartList.length;
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: Icon(Icons.arrow_back),
          onPressed: () {
            widget.onBack?.call(1);
          },
        ),
        centerTitle: true,
        title: Text('Mon Panier', style: TextStyle(fontSize: 20)),
      ),
      body: myCartListLength > 0
          ? ListView.builder(
              padding: EdgeInsets.all(15),
              itemCount: widget.cartList.length,
              itemBuilder: (context, index) {
                final item = widget.cartList[index];
                return Container(
                  padding: EdgeInsets.only(left: 8, right: 8),
                  margin: EdgeInsets.only(bottom: 15),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(10),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.grey.withOpacity(0.2),
                        spreadRadius: 1,
                        blurRadius: 5,
                        offset: Offset(0, 3),
                      ),
                    ],
                  ),
                  child: ListTile(
                    contentPadding: EdgeInsets.zero,
                    leading: ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: Image.asset(
                        item.imageUrl,
                        width: 80,
                        height: 60,
                        fit: BoxFit.cover,
                      ),
                    ),
                    title: Text(
                      item.titleText,
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                    subtitle: Text(
                      "Quantité : ${item.quantity} | Total : \$${item.total}",
                    ),
                  ),
                );
              },
            )
          : Center(
              child: Text(
                'Aucun produit dans le panier',
                style: TextStyle(fontSize: 18, color: Colors.black),
              ),
            ),
    );
  }
}
