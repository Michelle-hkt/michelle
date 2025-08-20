import 'package:amoria/models/catalog_items.dart';
import 'package:flutter/material.dart';

class ProductDetails extends StatefulWidget {
  final CatalogItems product;
  final Function(CatalogItems)? onAddToCart;
  final VoidCallback? onClose;
  const ProductDetails({
    super.key,
    required this.product,
    this.onAddToCart,
    this.onClose,
  });

  @override
  State<ProductDetails> createState() => _ProductDetailsState();
}

class _ProductDetailsState extends State<ProductDetails> {
  CatalogItems get product => widget.product;

  int count = 0;
  String finalTotal = '\$0';
  void totalPrice() {
    String unitPrice = product.price ?? '\$0';
    int priceValue = int.parse(unitPrice.replaceAll('\$', ''));
    int total = priceValue * count;
    //String totalPrice = '\$' + total.toString();
    finalTotal = '\$${total}';
    //return '\$${total}'
  }

  void addCartActions(CatalogItems product) {
    count > 0
        ? () {
            product.quantity = count;
            product.total = int.parse(finalTotal.replaceAll('\$', ''));
            widget.onAddToCart?.call(product);
          }()
        : ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(
                'Veuillez désigner la quantité',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              backgroundColor: Colors.red,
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
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: EdgeInsets.zero,
      children: [
        Stack(
          children: [
            Image.asset(
              product.imageUrl,
              fit: BoxFit.cover,
              height: MediaQuery.of(context).size.height * 2 / 4,
              cacheHeight: 200,
            ),
            Positioned(
              top: 55,
              right: 10,
              child: GestureDetector(
                child: Container(
                  width: 21,
                  height: 21,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    Icons.close,
                    size: 15,
                    color: const Color.fromARGB(255, 203, 203, 203),
                  ),
                ),
                onTap: () {
                  widget.onClose?.call();
                },
              ),
            ),
          ],
        ),
        Container(
          padding: EdgeInsets.all(20),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    product.titleText,
                    style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                  ),
                  Text(
                    product.price ?? 'indisponible',
                    style: TextStyle(
                      fontSize: 20,
                      color: const Color(0xFF9682B6),
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),

              SizedBox(height: 5),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('Availability', style: TextStyle(fontSize: 12)),
                  Text(
                    'in Stock',
                    style: TextStyle(fontSize: 12, color: Colors.green),
                  ),
                ],
              ),
              SizedBox(height: 5),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('Rating', style: TextStyle(fontSize: 12)),
                  Row(
                    children: [
                      Icon(Icons.star, color: Colors.yellow, size: 14),
                      Icon(Icons.star, color: Colors.yellow, size: 14),
                      Icon(Icons.star, color: Colors.yellow, size: 14),
                      Icon(Icons.star, color: Colors.yellow, size: 14),
                      Icon(Icons.star, color: Colors.yellow, size: 14),
                    ],
                  ),
                ],
              ),

              SizedBox(height: 25),

              Container(
                padding: EdgeInsets.only(top: 30),
                decoration: BoxDecoration(
                  border: Border(
                    top: BorderSide(color: Colors.grey[300]!, width: 1),
                  ),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Quantity',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    Container(
                      height: 30,
                      decoration: BoxDecoration(
                        color: Colors.grey[300],
                        borderRadius: BorderRadius.circular(5),
                      ),
                      child: Row(
                        children: [
                          IconButton(
                            icon: Icon(Icons.remove, size: 15),
                            onPressed: () {
                              count <= 0 ? 0 : count--;
                              totalPrice();
                              setState(() {});
                            },
                          ),
                          Container(
                            width: 40,
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(4),
                            ),
                            child: Text(
                              '$count',
                              style: TextStyle(fontSize: 16),
                              textAlign: TextAlign.center,
                            ),
                          ),
                          IconButton(
                            icon: Icon(Icons.add, size: 15),
                            onPressed: () {
                              count++;
                              totalPrice();
                              setState(() {});
                            },
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),

              SizedBox(height: 19),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Total',
                    style: TextStyle(fontSize: 24, fontWeight: FontWeight.w500),
                  ),
                  Text(
                    finalTotal,
                    style: TextStyle(
                      fontSize: 20,
                      color: const Color(0xFF9682B6),
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),

              SizedBox(height: 20),

              InkWell(
                child: Container(
                  alignment: Alignment.center,
                  width: 180,
                  height: 50,
                  decoration: BoxDecoration(
                    color: const Color(0xFF9682B6),
                    borderRadius: BorderRadius.circular(5),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.shopping_cart_outlined,
                        color: Colors.white,
                        size: 18,
                      ),
                      SizedBox(width: 7),
                      Text(
                        'Add to cart',
                        style: TextStyle(color: Colors.white, fontSize: 17),
                      ),
                    ],
                  ),
                ),
                onTap: () {
                  addCartActions(product);
                },
              ),
            ],
          ),
        ),
      ],
    );
  }
}
