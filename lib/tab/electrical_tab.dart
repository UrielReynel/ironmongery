import 'package:ironmongery/utils/electrical_tile.dart';
import 'package:flutter/material.dart';

class ElectricalTab extends StatelessWidget {
  final Function(double, String, String) onAddToCart;
  ElectricalTab({super.key, required this.onAddToCart});

  // List of electrical products
  final List electricalOnSale = [
    // productName, productPrice, productColor, productImagePath, productBrand, inStock
    ['Wire Cable', '120', Colors.orange, 'lib/icons/wire_cable.png', 'Southwire', true],
    ['Light Switch', '45', Colors.yellow, 'lib/icons/light_switch.png', 'Leviton', true],
    ['Circuit Breaker', '180', Colors.orange, 'lib/icons/circuit_breaker.png', 'Schneider', true],
    ['LED Bulb', '60', Colors.yellow, 'lib/icons/led_bulb.png', 'Philips', true],
  ];

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        childAspectRatio: 1 / 1.5,
      ),
      itemCount: electricalOnSale.length,
      itemBuilder: (context, index) {
        return ElectricalTile(
          electricalName: electricalOnSale[index][0],
          electricalPrice: electricalOnSale[index][1],
          electricalColor: electricalOnSale[index][2],
          electricalImagePath: electricalOnSale[index][3],
          electricalBrand: electricalOnSale[index][4],
          inStock: electricalOnSale[index][5],
          onAddToCart: () => onAddToCart(
            double.parse(electricalOnSale[index][1]),
            electricalOnSale[index][0],
            electricalOnSale[index][3],
          ),
        );
      },
    );
  }
}
