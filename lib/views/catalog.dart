import 'package:amoria/models/catalog_items.dart';
import 'package:flutter/material.dart';

class Catalog extends StatefulWidget {
  final Function(CatalogItems) onProductTap;
  const Catalog({super.key, required this.onProductTap});

  @override
  State<Catalog> createState() => _CatalogState();
}

class _CatalogState extends State<Catalog> {

  Widget buildCatalogItem(CatalogItems item) {
    return InkWell(
      child: Container(
        padding: EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(8),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withOpacity(0.5),
              spreadRadius: 2,
              blurRadius: 5,
              offset: Offset(0, 3), // décalage de l'ombre
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Expanded(
              child: ClipRRect(
                borderRadius: BorderRadius.circular(8),
      
                child: Image.asset(
                  item.imageUrl,
                  /* height: 100, */ fit: BoxFit.cover,
                ), // permet à l'image de prendre tout l'espace disponible
              ),
            ),
            SizedBox(height: 8),
            Text(item.titleText, style: TextStyle(fontWeight: FontWeight.w600)),
            SizedBox(height: 4),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  item.price ?? 'indisponible',
                  style: TextStyle(fontSize: 14, color: const Color(0xFFD1D1D1)),
                ),
                SizedBox(width: 8),
                Icon(Icons.shopping_cart, size: 20),
              ],
            ),
          ],
        ),
      ),
      onTap: (){
       widget.onProductTap(item);
      },
    );

    
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFFF4F4F4),
        leading: IconButton(
          icon: Icon(Icons.arrow_back),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
        title: Text('Bridal Bouquet'),
        actions: [
          IconButton(
            icon: Icon(Icons.search),
            onPressed: () {},
          ),
        ],
      ),
      body: Container(
        padding: EdgeInsets.all(16),
        color: const Color(0xFFF4F4F4),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header en haut
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Catalog', style: TextStyle(fontWeight: FontWeight.w500)),
                Icon(Icons.sort),
              ],
            ),

            SizedBox(height: 16),

            // La liste qui remplit tout le reste de l'écran
            Expanded(
              child: GridView.builder(
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2, // 2 colonnes
                  crossAxisSpacing: 12, // espace horizontal
                  mainAxisSpacing: 12, // espace vertical
                  childAspectRatio: 0.99, // ratio largeur/hauteur
                ),
                itemCount: items.length,
                itemBuilder: (context, index) {
                  return buildCatalogItem(items[index]);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
