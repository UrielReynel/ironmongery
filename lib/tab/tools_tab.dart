import 'package:ironmongery/utils/tools_tile.dart';
import 'package:flutter/material.dart';

class ToolsTab extends StatelessWidget {
  final Function(double, String, String) onAddToCart;
  ToolsTab({super.key, required this.onAddToCart});

  // List of tools
  final List toolsOnSale = [
    // productName, productPrice, productColor, productImagePath, productBrand, inStock
    ['Hammer', '150', Colors.grey, 'lib/icons/hammer.png', 'Stanley', true],
    ['Drill', '450', Colors.blueGrey, 'lib/icons/drill.png', 'DeWalt', true],
    ['Screwdriver Set', '200', Colors.grey, 'lib/icons/screwdriver.png', 'Craftsman', false],
    ['Wrench', '180', Colors.blueGrey, 'lib/icons/wrench.png', 'Truper', true],
  ];

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        childAspectRatio: 1 / 1.5,
      ),
      itemCount: toolsOnSale.length,
      itemBuilder: (context, index) {
        return ToolsTile(
          toolName: toolsOnSale[index][0],
          toolPrice: toolsOnSale[index][1],
          toolColor: toolsOnSale[index][2],
          toolImagePath: toolsOnSale[index][3],
          toolBrand: toolsOnSale[index][4],
          inStock: toolsOnSale[index][5],
          onAddToCart: () => onAddToCart(
            double.parse(toolsOnSale[index][1]),
            toolsOnSale[index][0],
            toolsOnSale[index][3],
          ),
        );
      },
    );
  }
}
