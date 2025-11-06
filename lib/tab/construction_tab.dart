import 'package:ironmongery/utils/construction_tile.dart';
import 'package:flutter/material.dart';

class ConstructionTab extends StatelessWidget {
  final Function(double, String, String) onAddToCart;
  ConstructionTab({super.key, required this.onAddToCart});

  // List of construction products
  final List constructionOnSale = [
    // productName, productPrice, productColor, productImagePath, productBrand, inStock
    ['Cement Bag', '180', Colors.deepOrange, 'lib/icons/cement.png', 'Cemex', true],
    ['Bricks Pack', '300', Colors.red, 'lib/icons/bricks.png', 'Acme', true],
    ['Sand Bag', '90', Colors.orange, 'lib/icons/sand.png', 'Quikrete', true],
    ['Wood Plank', '250', Colors.brown, 'lib/icons/wood_plank.png', 'Home Depot', false],
  ];

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        childAspectRatio: 1 / 1.5,
      ),
      itemCount: constructionOnSale.length,
      itemBuilder: (context, index) {
        return ConstructionTile(
          constructionName: constructionOnSale[index][0],
          constructionPrice: constructionOnSale[index][1],
          constructionColor: constructionOnSale[index][2],
          constructionImagePath: constructionOnSale[index][3],
          constructionBrand: constructionOnSale[index][4],
          inStock: constructionOnSale[index][5],
          onAddToCart: () => onAddToCart(
            double.parse(constructionOnSale[index][1]),
            constructionOnSale[index][0],
            constructionOnSale[index][3],
          ),
        );
      },
    );
  }
}
