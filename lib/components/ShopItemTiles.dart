import 'package:flutter/material.dart';
import '../models/items.dart';
import '../pages/product_details_page.dart';

extension ColorExtension on Color {
  Color darken([double amount = .1]) {
    assert(amount >= 0 && amount <= 1, 'El valor debe estar entre 0 y 1');
    final hsl = HSLColor.fromColor(this);
    final hslDark = hsl.withLightness((hsl.lightness - amount).clamp(0.0, 1.0));
    return hslDark.toColor();
  }

  Color lighten([double amount = .1]) {
    assert(amount >= 0 && amount <= 1, 'El valor debe estar entre 0 y 1');
    final hsl = HSLColor.fromColor(this);
    final hslLight = hsl.withLightness((hsl.lightness + amount).clamp(0.0, 1.0));
    return hslLight.toColor();
  }
}

class ShopItemTile extends StatelessWidget {
  final Item item;

  const ShopItemTile({
    super.key,
    required this.item,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    // Color de fondo de la tarjeta: ligeramente más oscuro en dark mode
    final Color backgroundColor = isDark ? item.color.darken(0.25) : item.color;

    // Color del botón: mismo color que la tarjeta, no muy claro
    final Color buttonColor = isDark ? item.color.darken(0.15) : item.color.darken(0.35);

    final Color textColor = isDark ? Colors.white : Colors.black87;

    return Padding(
      padding: const EdgeInsets.all(12.0),
      child: Container(
        height: 180,
        decoration: BoxDecoration(
          color: backgroundColor,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: isDark ? Colors.black54 : Colors.grey.withOpacity(0.3),
              spreadRadius: 2,
              blurRadius: 6,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: Stack(
          children: [
            // 4 círculos decorativos
            Positioned(
              top: 10,
              left: 10,
              child: Container(
                width: 30,
                height: 30,
                decoration: BoxDecoration(
                  color: backgroundColor.darken(0.15),
                  shape: BoxShape.circle,
                ),
              ),
            ),
            Positioned(
              top: 30,
              right: 20,
              child: Container(
                width: 20,
                height: 20,
                decoration: BoxDecoration(
                  color: backgroundColor.darken(0.1),
                  shape: BoxShape.circle,
                ),
              ),
            ),
            Positioned(
              bottom: 20,
              left: 25,
              child: Container(
                width: 25,
                height: 25,
                decoration: BoxDecoration(
                  color: backgroundColor.darken(0.12),
                  shape: BoxShape.circle,
                ),
              ),
            ),
            Positioned(
              bottom: 15,
              right: 15,
              child: Container(
                width: 15,
                height: 15,
                decoration: BoxDecoration(
                  color: backgroundColor.darken(0.18),
                  shape: BoxShape.circle,
                ),
              ),
            ),

            // Contenido centrado
            Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Image.asset(
                    item.imagePath,
                    height: 95,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    item.name,
                    style: TextStyle(
                      fontWeight: FontWeight.w600,
                      fontSize: 15,
                      color: textColor,
                    ),
                  ),
                  const SizedBox(height: 8),
                  MaterialButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => ProductDetailsPage(item: item),
                        ),
                      );
                    },
                    color: buttonColor,
                    shape: const StadiumBorder(),
                    child: Text(
                      '\$' + item.price,
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  )
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
