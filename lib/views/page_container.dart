import 'package:amoria/views/cart.dart';
import 'package:amoria/views/catalog.dart';
import 'package:amoria/views/chat.dart';
import 'package:amoria/views/home.dart';
import 'package:amoria/views/product_details.dart';
import 'package:amoria/models/catalog_items.dart';
import 'package:flutter/material.dart';

class PageContainer extends StatefulWidget {
  const PageContainer({super.key});

  @override
  State<PageContainer> createState() => _PageContainerState();
}

class _PageContainerState extends State<PageContainer> {
  int currentIndex = 0;
  Widget? pageDetail;

  void displayPageDetail(Widget page) {
    setState(() {
      pageDetail = page;
    });
  }

  List<CatalogItems> cartList = [];
  // ajouter un produit au panier
  void addToCart(CatalogItems product) {
    setState(() {
      cartList.add(product);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            '${product.titleText} ajouter au panier',
            style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
          ),
          /* backgroundColor: Colors.black, */
          duration: Duration(seconds: 2),
          action: SnackBarAction(
            label: 'OK',
            textColor: Colors.white,
            onPressed: () {
              ScaffoldMessenger.of(context).hideCurrentSnackBar();
            },
          ),
        ),
      );
    });
  }


  void backTo(int index) {
  setState(() {
    pageDetail = null;
    currentIndex = index;
  });
}


  @override
  Widget build(BuildContext context) {
    final pages = [
      Home(), // ton Home actuel
      Catalog(
        onProductTap: (item) {
          displayPageDetail(
            ProductDetails(
              product: item,
              onAddToCart: addToCart,
              onClose: () {
                pageDetail = null;
                setState(() {});
              },
            ),
          );
        },
      ),
      Chat(),
      Cart(cartList: cartList,onBack: backTo ),
    ];

    return Scaffold(
      body: pageDetail ?? pages[currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: currentIndex,
        selectedItemColor: Color(
          0xFF000000,
        ), // couleur icône et label sélectionné
        unselectedItemColor: Color(0xFF8C8C8C),
        onTap: (index) {
          setState(() {
            pageDetail = null;
            currentIndex = index;
          });
        },
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(
            icon: Icon(Icons.menu_book_sharp),
            label: 'Catalog',
          ),
          BottomNavigationBarItem(icon: Icon(Icons.maps_ugc), label: 'chat'),
          BottomNavigationBarItem(
            icon: Badge(
              label: Text("${cartList.length}"),
              child: Icon(Icons.shopping_cart),
            ),
            label: 'Cart',
          ),
        ],
      ),
    );
  }
}
