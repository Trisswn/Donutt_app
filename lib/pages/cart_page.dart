import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/cart_model.dart';
import '../models/items.dart';


class CartPage extends StatelessWidget {
  const CartPage({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final bgColor = isDark ? Colors.grey[900] : Colors.grey[100];
    final shadowColor = isDark ? Colors.black54 : Colors.grey.withOpacity(0.3);
    final textColor = isDark ? Colors.white : Colors.black87;

    return Consumer<CartModel>(
      builder: (context, cartModel, child) {
        return Scaffold(
          backgroundColor: bgColor,
          appBar: AppBar(
            backgroundColor: Colors.transparent,
            elevation: 0,
            title: Row(
              children: [
                Icon(Icons.shopping_cart,
                    size: 32,
                    color: isDark ? Colors.blue.shade300 : Colors.blue.shade700),
                const SizedBox(width: 12),
                Text(
                  'My Cart',
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    color: textColor,
                  ),
                ),
              ],
            ),
            iconTheme: IconThemeData(color: textColor),
          ),
          body: Column(
            children: [
              Expanded(
                child: cartModel.cartItems.isEmpty
                    ? Center(
                        child: Text(
                          'Your cart is empty...',
                          style: TextStyle(fontSize: 18, color: textColor),
                        ),
                      )
                    : ListView.builder(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 16, vertical: 12),
                        itemCount: cartModel.cartItems.length,
                        itemBuilder: (context, index) {
                          Item item = cartModel.cartItems[index];

                          // Oscurecer color del item en modo oscuro
                          Color itemColor = item.color;
                          if (isDark) {
                            final hsl = HSLColor.fromColor(itemColor);
                            itemColor = hsl
                                .withLightness((hsl.lightness * 0.6)
                                    .clamp(0.0, 1.0))
                                .toColor();
                          }

                          return Padding(
                            padding: const EdgeInsets.only(bottom: 12),
                            child: Stack(
                              children: [
                                Positioned(
                                  top: 0,
                                  right: 0,
                                  child: Container(
                                    width: 50,
                                    height: 50,
                                    decoration: BoxDecoration(
                                      color: itemColor.withOpacity(0.8),
                                      shape: BoxShape.circle,
                                    ),
                                  ),
                                ),
                                Container(
                                  decoration: BoxDecoration(
                                    color: itemColor,
                                    borderRadius: BorderRadius.circular(16),
                                    boxShadow: [
                                      BoxShadow(
                                        color: shadowColor,
                                        spreadRadius: 2,
                                        blurRadius: 6,
                                        offset: const Offset(0, 3),
                                      ),
                                    ],
                                  ),
                                  padding: const EdgeInsets.all(12),
                                  child: Row(
                                    children: [
                                      Image.asset(item.imagePath,
                                          width: 60, height: 60),
                                      const SizedBox(width: 16),
                                      Expanded(
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              item.name,
                                              style: TextStyle(
                                                  fontWeight: FontWeight.bold,
                                                  fontSize: 16,
                                                  color: textColor),
                                            ),
                                            const SizedBox(height: 4),
                                            Text(
                                              '\$${item.price}',
                                              style: TextStyle(
                                                  fontSize: 14,
                                                  color: textColor),
                                            ),
                                          ],
                                        ),
                                      ),
                                      IconButton(
                                        icon: Icon(
                                          Icons.delete,
                                          color: isDark ? Colors.black : Colors.red, // <-- cambio aquí
                                          ),
                                          onPressed: () {
                                            cartModel.removeItemFromCart(item);
                                            },
                                          ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          );
                        },
                      ),
              ),
              Padding(
                padding: const EdgeInsets.all(24.0),
                child: Container(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: isDark
                          ? [Colors.blue.shade800, Colors.blue.shade900]
                          : [Colors.blue.shade600, Colors.blue.shade800],
                    ),
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: [
                      BoxShadow(
                        color: shadowColor,
                        spreadRadius: 2,
                        blurRadius: 6,
                        offset: const Offset(0, 3),
                      ),
                    ],
                  ),
                  padding: const EdgeInsets.all(20),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Total Price',
                            style: TextStyle(
                                color: isDark
                                    ? Colors.blue[200]
                                    : Colors.blue[100]),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            '\$${cartModel.calculateTotal()}',
                            style: const TextStyle(
                                color: Colors.white,
                                fontSize: 20,
                                fontWeight: FontWeight.bold),
                          ),
                        ],
                      ),
                      Container(
                        decoration: BoxDecoration(
                          border: Border.all(
                              color: isDark
                                  ? Colors.blue.shade200
                                  : Colors.blue.shade100),
                          borderRadius: BorderRadius.circular(12),
                          color: isDark
                              ? Colors.blue.shade700
                              : Colors.blue.shade700,
                        ),
                        padding: const EdgeInsets.symmetric(
                            horizontal: 16, vertical: 12),
                        child: const Row(
                          children: [
                            Text(
                              'Pay Now',
                              style: TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold),
                            ),
                            SizedBox(width: 8),
                            Icon(
                              Icons.arrow_forward_ios,
                              size: 16,
                              color: Colors.white,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}