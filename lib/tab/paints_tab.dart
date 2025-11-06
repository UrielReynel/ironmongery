import 'package:ironmongery/utils/paints_tile.dart';
import 'package:flutter/material.dart';

class PaintsTab extends StatelessWidget {
  final Function(double, String, String) onAddToCart;
  PaintsTab({super.key, required this.onAddToCart});

  // List of paints
  final List paintsOnSale = [
    // productName, productPrice, productColor, productImagePath, productBrand, inStock
    ['White Paint', '250', Colors.blue, 'lib/icons/white_paint.png', 'Sherwin-Williams', true],
    ['Red Paint', '270', Colors.red, 'lib/icons/red_paint.png', 'Comex', true],
    ['Blue Paint', '260', Colors.blue, 'lib/icons/blue_paint.png', 'Behr', true],
    ['Green Paint', '265', Colors.green, 'lib/icons/green_paint.png', 'Benjamin Moore', false],
  ];

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        childAspectRatio: 1 / 1.5,
      ),
      itemCount: paintsOnSale.length,
      itemBuilder: (context, index) {
        return PaintsTile(
          paintName: paintsOnSale[index][0],
          paintPrice: paintsOnSale[index][1],
          paintColor: paintsOnSale[index][2],
          paintImagePath: paintsOnSale[index][3],
          paintBrand: paintsOnSale[index][4],
          inStock: paintsOnSale[index][5],
          onAddToCart: () => onAddToCart(
            double.parse(paintsOnSale[index][1]),
            paintsOnSale[index][0],
            paintsOnSale[index][3],
          ),
        );
      },
    );
  }
}
