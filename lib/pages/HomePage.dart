import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:google_fonts/google_fonts.dart';
import '../components/ShopItemTiles.dart';
import '../models/cart_model.dart';
import '../models/items.dart';
import 'SearchPage.dart';
import 'cart_page.dart';
import 'intropage.dart';
import 'product_details_page.dart';
import 'settings_page.dart';

// ------------------- HOME PAGE ------------------
class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage>
    with SingleTickerProviderStateMixin {
  late final TabController _tabController =
      TabController(length: 3, vsync: this);

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final cartModel = Provider.of<CartModel>(context);
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      drawer: const CustomDrawer(),
      floatingActionButton: Stack(
        clipBehavior: Clip.none,
        children: [
          FloatingActionButton(
            backgroundColor: Colors.black,
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const CartPage()),
              );
            },
            shape: const CircleBorder(),
            child: const Icon(Icons.shopping_cart, color: Colors.white),
          ),
          if (cartModel.cartItems.isNotEmpty)
            Positioned(
              right: -2,
              top: -2,
              child: Container(
                padding: const EdgeInsets.all(5),
                decoration: const BoxDecoration(
                  color: Colors.red,
                  shape: BoxShape.circle,
                ),
                constraints: const BoxConstraints(minWidth: 22, minHeight: 22),
                child: Center(
                  child: Text(
                    cartModel.cartItems.length.toString(),
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
              ),
            ),
        ],
      ),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        iconTheme: IconThemeData(
            color: isDark ? Colors.white : Colors.grey.shade800),
        actions: [
IconButton(
  icon: Icon(Icons.search, color: isDark ? Colors.white : Colors.grey.shade800),
  onPressed: () {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const SearchPage()),
    );
  },
),
        ],
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Título principal
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24.0),
            child: Text(
              "Let's order something tasty",
              style: GoogleFonts.poppins(
                fontSize: 36,
                fontWeight: FontWeight.bold,
                color: isDark ? Colors.white : Colors.black87,
              ),
            ),
          ),
          const SizedBox(height: 24),

          // Donut Special
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24.0),
            child: DonutSpecialTile(
              item: Item(
                name: "Blueberry Donut",
                price: "32.00",
                imagePath: "lib/images/donut.png",
                color: const Color.fromARGB(255, 173, 216, 230),
                category: "Donuts",
                description: "Special blueberry donut",
              ),
            ),
          ),
          const SizedBox(height: 24),

          // TabBar
          TabBar(
            controller: _tabController,
            labelColor: const Color.fromARGB(255, 80, 75, 222),
            unselectedLabelColor: Colors.grey,
            indicatorColor: const Color.fromARGB(255, 80, 75, 222),
            tabs: const [
              Tab(text: 'Donuts'),
              Tab(text: 'Snacks'),
              Tab(text: 'Drinks'),
            ],
          ),

          // TabBarView con productos
          Expanded(
            child: TabBarView(
              controller: _tabController,
              children: const [
                DonutTab(category: "Donuts"),
                DonutTab(category: "Snacks"),
                DonutTab(category: "Drinks"),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ------------------- DONUT SPECIAL TILE -------------------
class DonutSpecialTile extends StatelessWidget {
  final Item item;

  const DonutSpecialTile({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    // Color azul base
    Color cardColor = item.color;

    // Oscurecer un poco en modo oscuro
    if (isDark) {
      final hsl = HSLColor.fromColor(cardColor);
      cardColor = hsl.withLightness((hsl.lightness * 0.6).clamp(0.0, 1.0)).toColor();
    }

    final textColor = isDark ? Colors.white : Colors.black87;

    return Container(
      height: 180,
      decoration: BoxDecoration(
        color: cardColor,
        borderRadius: BorderRadius.circular(16),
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
          // Círculos decorativos
          Positioned(
            top: 15,
            left: 30,
            child: Container(
              width: 60,
              height: 60,
              decoration: BoxDecoration(
                color: cardColor.withOpacity(0.5),
                shape: BoxShape.circle,
              ),
            ),
          ),
          Positioned(
            top: 50,
            right: 50,
            child: Container(
              width: 55,
              height: 55,
              decoration: BoxDecoration(
                color: cardColor.withOpacity(0.4),
                shape: BoxShape.circle,
              ),
            ),
          ),
          Positioned(
            bottom: 25,
            left: 60,
            child: Container(
              width: 50,
              height: 50,
              decoration: BoxDecoration(
                color: cardColor.withOpacity(0.3),
                shape: BoxShape.circle,
              ),
            ),
          ),

          // Contenido
          Center(
            child: Row(
              children: [
                const SizedBox(width: 16),
                Image.asset(
                  item.imagePath,
                  height: 80,
                ),
                const SizedBox(width: 20),
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.only(right: 20.0),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Donut Special!",
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: textColor,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          "Get 2 for 1 on all blueberry donuts this week!",
                          style: TextStyle(
                            color: textColor,
                          ),
                        ),
                      ],
                    ),
                  ),
                )
              ],
            ),
          ),
        ],
      ),
    );
  }
}
// ------------------- DONUT TAB -------------------
class DonutTab extends StatelessWidget {
  final String category;
  const DonutTab({super.key, required this.category});

  @override
  Widget build(BuildContext context) {
    final cartModel = Provider.of<CartModel>(context, listen: false);
    final List<Item> filteredItems =
        cartModel.shopItems.where((item) => item.category == category).toList();

    return GridView.builder(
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
    );
  }
}

// ------------------- CUSTOM DRAWER -------------------
class CustomDrawer extends StatelessWidget {
  const CustomDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final bgColor = isDark ? Colors.grey[900] : Colors.grey[100];
    final textColor = isDark ? Colors.white : Colors.grey.shade800;
    final iconColor = const Color.fromARGB(255, 80, 75, 222);

    return Drawer(
      backgroundColor: bgColor,
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header
              Row(
                children: [
                  Container(
                    decoration: BoxDecoration(
                      color: iconColor.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    padding: const EdgeInsets.all(12),
                    child: Icon(
                      Icons.local_cafe,
                      color: iconColor,
                      size: 28,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Text(
                    "Donutt App",
                    style: GoogleFonts.poppins(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: textColor,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 24),

              // Navegación
              ListTile(
                leading: Icon(Icons.home, color: iconColor),
                title: Text("Home",
                    style: GoogleFonts.poppins(fontSize: 16, color: textColor)),
                onTap: () {
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(builder: (context) => const IntroPage()),
                  );
                },
              ),
              ListTile(
                leading: Icon(Icons.person, color: iconColor),
                title: Text("Perfil",
                    style: GoogleFonts.poppins(fontSize: 16, color: textColor)),
                onTap: () {},
              ),
              ListTile(
                leading: Icon(Icons.settings, color: iconColor),
                title: Text("Configuración",
                    style: GoogleFonts.poppins(fontSize: 16, color: textColor)),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (context) => const SettingsPage()),
                  );
                },
              ),

              const Spacer(),

              // Botón cerrar menú
              Center(
                child: ElevatedButton.icon(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: iconColor,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    padding: const EdgeInsets.symmetric(
                        horizontal: 20, vertical: 12),
                  ),
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  icon: const Icon(Icons.arrow_back, color: Colors.white),
                  label: Text(
                    "Cerrar menú",
                    style: GoogleFonts.poppins(
                      fontSize: 16,
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}