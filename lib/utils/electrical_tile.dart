import 'package:flutter/material.dart';

class ElectricalTile extends StatelessWidget {
  final String electricalName;
  final String electricalPrice;
  final dynamic electricalColor;
  final String electricalImagePath;
  final String electricalBrand;
  final bool inStock;
  final VoidCallback onAddToCart;
  
  const ElectricalTile({
    super.key, 
    required this.electricalName, 
    required this.electricalPrice, 
    this.electricalColor, 
    required this.electricalImagePath, 
    required this.electricalBrand,
    required this.inStock,
    required this.onAddToCart,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(12.0),
      child: Container(
        decoration: BoxDecoration(
          color: electricalColor[50],
          borderRadius: BorderRadius.circular(24),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withOpacity(0.3),
              spreadRadius: 2,
              blurRadius: 5,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Container(
                  decoration: BoxDecoration(
                    color: electricalColor[100],
                    borderRadius: const BorderRadius.only(
                      bottomLeft: Radius.circular(24),
                      topRight: Radius.circular(24)
                    )
                  ),
                  padding: const EdgeInsets.symmetric(
                    vertical: 8,
                    horizontal: 18
                  ),
                  child: Text(
                    "\$$electricalPrice",
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 18,
                      color: electricalColor[800]
                    ),
                  ),
                )
              ],
            ),
            // Imagen del producto
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 8),
                child: Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  padding: const EdgeInsets.all(12),
                  child: Image.asset(
                    electricalImagePath,
                    fit: BoxFit.contain,
                  ),
                ),
              ),
            ),
            // Nombre del producto
            Text(
              electricalName,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold
              ),
            ),
            // Marca del producto
            Text(
              electricalBrand,
              style: TextStyle(color: Colors.grey[600]),
            ),
            // Disponibilidad
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 4.0),
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                decoration: BoxDecoration(
                  color: inStock ? Colors.green[100] : Colors.red[100],
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  inStock ? 'In Stock' : 'Out of Stock',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                    color: inStock ? Colors.green[800] : Colors.red[800],
                  ),
                ),
              ),
            ),
            // Botones
            Padding(
              padding: const EdgeInsets.all(12.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  // Favorito
                  Icon(Icons.favorite, color: Colors.pink[400]),
                  // Agregar
                  TextButton(
                    onPressed: inStock ? onAddToCart : null,
                    child: Text(
                      'Add',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: inStock ? Colors.black : Colors.grey,
                        decoration: TextDecoration.underline
                      ),
                    )
                  )
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}
