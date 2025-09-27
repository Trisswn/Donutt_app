import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/cart_model.dart';
import 'product_details_page.dart';
import '../components/ShopItemTiles.dart';

class SearchPage extends StatefulWidget {
  const SearchPage({super.key});

  @override
  State<SearchPage> createState() => _SearchPageState();
}

class _SearchPageState extends State<SearchPage> {
  String query = '';

  @override
  Widget build(BuildContext context) {
    final cartModel = Provider.of<CartModel>(context, listen: false);
    final isDark = Theme.of(context).brightness == Brightness.dark;

    // Filtrar items según la búsqueda
    final filteredItems = cartModel.shopItems.where((item) {
      return item.name.toLowerCase().contains(query.toLowerCase()) ||
             item.category.toLowerCase().contains(query.toLowerCase());
    }).toList();

    return Scaffold(
      appBar: AppBar(
        title: TextField(
          autofocus: true,
          decoration: const InputDecoration(
            hintText: 'Search items...',
            border: InputBorder.none,
          ),
          onChanged: (value) {
            setState(() {
              query = value;
            });
          },
          style: TextStyle(
            color: isDark ? Colors.white : Colors.black,
          ),
        ),
        backgroundColor: Colors.transparent,
        elevation: 0,
        iconTheme: IconThemeData(color: isDark ? Colors.white : Colors.black),
      ),
      body: filteredItems.isEmpty
          ? Center(
              child: Text(
                'No results found',
                style: TextStyle(color: isDark ? Colors.white : Colors.black),
              ),
            )
          : GridView.builder(
              padding: const EdgeInsets.all(12),
              itemCount: filteredItems.length,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                childAspectRatio: 1 / 1.5,
              ),
              itemBuilder: (context, index) {
                final item = filteredItems[index];
                return GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => ProductDetailsPage(item: item),
                      ),
                    );
                  },
                  child: ShopItemTile(item: item),
                );
              },
            ),
    );
  }
}
