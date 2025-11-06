import 'package:ironmongery/utils/plumbing_tile.dart';
import 'package:flutter/material.dart';

class PlumbingTab extends StatelessWidget {
  final Function(double, String, String) onAddToCart;
  PlumbingTab({super.key, required this.onAddToCart});

  // List of plumbing products
  final List plumbingOnSale = [
    // productName, productPrice, productColor, productImagePath, productBrand, inStock
    ['Pipe Wrench', '220', Colors.blue, 'lib/icons/pipe_wrench.png', 'Ridgid', true],
    ['PVC Pipe', '80', Colors.lightBlue, 'lib/icons/pvc_pipe.png', 'Charlotte', true],
    ['Faucet', '350', Colors.blue, 'lib/icons/faucet.png', 'Moen', true],
    ['Toilet Kit', '500', Colors.lightBlue, 'lib/icons/toilet_kit.png', 'Kohler', false],
  ];

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        childAspectRatio: 1 / 1.5,
      ),
      itemCount: plumbingOnSale.length,
      itemBuilder: (context, index) {
        return PlumbingTile(
          plumbingName: plumbingOnSale[index][0],
          plumbingPrice: plumbingOnSale[index][1],
          plumbingColor: plumbingOnSale[index][2],
          plumbingImagePath: plumbingOnSale[index][3],
          plumbingBrand: plumbingOnSale[index][4],
          inStock: plumbingOnSale[index][5],
          onAddToCart: () => onAddToCart(
            double.parse(plumbingOnSale[index][1]),
            plumbingOnSale[index][0],
            plumbingOnSale[index][3],
          ),
        );
      },
    );
  }
}
