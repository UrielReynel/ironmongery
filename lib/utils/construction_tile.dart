import 'package:flutter/material.dart';

class ConstructionTile extends StatelessWidget {
  final String constructionName;
  final String constructionPrice;
  final dynamic constructionColor;
  final String constructionImagePath;
  final String constructionBrand;
  final bool inStock;
  final VoidCallback onAddToCart;
  
  const ConstructionTile({
    super.key, 
    required this.constructionName, 
    required this.constructionPrice, 
    this.constructionColor, 
    required this.constructionImagePath, 
    required this.constructionBrand,
    required this.inStock,
    required this.onAddToCart,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(12.0),
      child: Container(
        decoration: BoxDecoration(
          color: constructionColor[50],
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
                    color: constructionColor[100],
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
                    "\$$constructionPrice",
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 18,
                      color: constructionColor[800]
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
                    constructionImagePath,
                    fit: BoxFit.contain,
                  ),
                ),
              ),
            ),
            // Nombre del producto
            Text(
              constructionName,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold
              ),
            ),
            // Marca del producto
            Text(
              constructionBrand,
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
