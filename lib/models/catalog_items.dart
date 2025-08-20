import 'package:flutter/material.dart';

class CatalogItems {
  final String titleText;
  final String imageUrl;
  final String? price;
  final IconData? icon;
  int? quantity;
  int? total;

  CatalogItems({
    required this.titleText,
    this.price,
    this.icon,
    this.quantity,
    this.total,
    required this.imageUrl,
  });
}

List<CatalogItems> categories = [
  CatalogItems(
    titleText: 'All ',
    icon: Icons.apps_outlined,
    imageUrl: 'images/Rectangle1.png',
  ),
  CatalogItems(titleText: 'Bouquet ', imageUrl: 'images/Rectangle1.png'),
  CatalogItems(titleText: 'Table', imageUrl: 'images/Rectangle2.png'),
  CatalogItems(titleText: 'Aisle', imageUrl: 'images/Rectangle3.png'),
  CatalogItems(titleText: 'Accessoires', imageUrl: 'images/Rectangle4.png'),
];

List<CatalogItems> items = [
  CatalogItems(
    titleText: 'Spark',
    price: '\$90',
    imageUrl: 'images/Rectangle5.png',
  ),
  CatalogItems(
    titleText: 'Impression',
    price: '\$85',
    imageUrl: 'images/fleur1.png',
  ),CatalogItems(
    titleText: 'Authentic',
    price: '\$60',
    imageUrl: 'images/fleur2.png',
  ),
  CatalogItems(
    titleText: 'Magic',
    price: '\$75',
    imageUrl: 'images/fleur4.png',
  ),
  CatalogItems(
    titleText: 'White',
    price: '\$75',
    imageUrl: 'images/fleur5.png',
  ),
  CatalogItems(
    titleText: 'Soft',
    price: '\$60',
    imageUrl: 'images/fleur6.png',
  ),
];
