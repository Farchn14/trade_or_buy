import 'package:flutter/material.dart';

void main() {
  runApp(const TradeBuyApp());
}

class TradeBuyApp extends StatefulWidget {
  const TradeBuyApp({super.key});

  @override
  State<TradeBuyApp> createState() => _TradeBuyAppState();
}

class _TradeBuyAppState extends State<TradeBuyApp> {
  bool _isDarkMode = false;

  void toggleTheme() {
    setState(() {
      _isDarkMode = !_isDarkMode;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Trade & Buy App',
      theme: _isDarkMode ? ThemeData.dark() : ThemeData(primarySwatch: Colors.blue),
      home: HomePage(onToggleTheme: toggleTheme),
      debugShowCheckedModeBanner: false,
    );
  }
}

class HomePage extends StatefulWidget {
  final VoidCallback onToggleTheme;

  const HomePage({super.key, required this.onToggleTheme});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _selectedIndex = 0;

  final List<Widget> _pages = [
    const TradePage(),
    const BuyPage(),
    const ProfilePage(),
  ];

  final List<String> _titles = ["Trade Items", "Buy Items", "Profile & Settings"];

  void _onSelectDrawer(int index) {
    setState(() {
      _selectedIndex = index;
    });
    Navigator.pop(context);
  }

  void _openWishlist() {
    Navigator.push(context, MaterialPageRoute(builder: (_) => const WishlistPage()));
  }

  void _openHistory() {
    Navigator.push(context, MaterialPageRoute(builder: (_) => const HistoryPage()));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(_titles[_selectedIndex])),
      drawer: Drawer(
        child: ListView(
          children: [
            const UserAccountsDrawerHeader(
              accountName: Text("Mas Bro"),
              accountEmail: Text("masbro@example.com"),
              currentAccountPicture: CircleAvatar(
                backgroundImage: NetworkImage(
                    "https://cdn-icons-png.flaticon.com/512/3135/3135715.png"),
              ),
              decoration: BoxDecoration(color: Colors.blue),
            ),
            ListTile(
              leading: const Icon(Icons.swap_horiz),
              title: const Text("Trade"),
              onTap: () => _onSelectDrawer(0),
            ),
            ListTile(
              leading: const Icon(Icons.shopping_cart),
              title: const Text("Buy"),
              onTap: () => _onSelectDrawer(1),
            ),
            ListTile(
              leading: const Icon(Icons.person),
              title: const Text("Profile"),
              onTap: () => _onSelectDrawer(2),
            ),
            const Divider(),
            ListTile(
              leading: const Icon(Icons.favorite),
              title: const Text("Wishlist"),
              onTap: _openWishlist,
            ),
            ListTile(
              leading: const Icon(Icons.history),
              title: const Text("Order History"),
              onTap: _openHistory,
            ),
            ListTile(
              leading: const Icon(Icons.settings),
              title: const Text("Settings (Dark Mode)"),
              onTap: () {
                Navigator.pop(context);
                widget.onToggleTheme();
              },
            ),
            ListTile(
              leading: const Icon(Icons.logout),
              title: const Text("Logout"),
              onTap: () {
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text("Logout berhasil")),
                );
              },
            ),
          ],
        ),
      ),
      body: _pages[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.swap_horiz),
            label: 'Trade',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.shopping_cart),
            label: 'Buy',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}

class TradePage extends StatelessWidget {
  const TradePage({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(10),
      children: const [
        CategoryCard(title: "Elektronik", icon: Icons.devices),
        CategoryCard(title: "Fashion", icon: Icons.checkroom),
        CategoryCard(title: "Buku", icon: Icons.menu_book),
        CategoryCard(title: "Aksesoris", icon: Icons.watch),
      ],
    );
  }
}

class BuyPage extends StatelessWidget {
  const BuyPage({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> products = [
      {"name": "Laptop Gaming", "price": "Rp 8.500.000", "icon": Icons.laptop},
      {"name": "Sepatu Sneakers", "price": "Rp 750.000", "icon": Icons.checkroom},
      {"name": "Smartphone", "price": "Rp 4.200.000", "icon": Icons.phone_android},
    ];

    return ListView.builder(
      itemCount: products.length,
      itemBuilder: (context, index) {
        return ProductCard(
          name: products[index]["name"],
          price: products[index]["price"],
          icon: products[index]["icon"],
        );
      },
    );
  }
}

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Text(
        "Halaman Profil & Pengaturan.\nBisa dikembangkan ke fitur edit profil, riwayat transaksi, dll.",
        style: TextStyle(fontSize: 16),
        textAlign: TextAlign.center,
      ),
    );
  }
}

class WishlistPage extends StatelessWidget {
  const WishlistPage({super.key});

  @override
  Widget build(BuildContext context) {
    final List<String> wishlist = ["Laptop Gaming", "Smartphone", "Sepatu Sneakers"];

    return Scaffold(
      appBar: AppBar(title: const Text("Wishlist")),
      body: ListView.builder(
        itemCount: wishlist.length,
        itemBuilder: (context, index) {
          return ListTile(
            leading: const Icon(Icons.favorite, color: Colors.red),
            title: Text(wishlist[index]),
          );
        },
      ),
    );
  }
}

class HistoryPage extends StatelessWidget {
  const HistoryPage({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, String>> history = [
      {"item": "Laptop Gaming", "date": "12 Sept 2025"},
      {"item": "Smartphone", "date": "05 Sept 2025"},
    ];

    return Scaffold(
      appBar: AppBar(title: const Text("Order History")),
      body: ListView.builder(
        itemCount: history.length,
        itemBuilder: (context, index) {
          return ListTile(
            leading: const Icon(Icons.receipt_long, color: Colors.blue),
            title: Text(history[index]["item"]!),
            subtitle: Text("Tanggal: ${history[index]["date"]}"),
          );
        },
      ),
    );
  }
}

class CategoryCard extends StatelessWidget {
  final String title;
  final IconData icon;

  const CategoryCard({super.key, required this.title, required this.icon});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 4,
      margin: const EdgeInsets.symmetric(vertical: 8),
      child: ListTile(
        leading: Icon(icon, size: 30, color: Colors.blue),
        title: Text(title, style: const TextStyle(fontSize: 18)),
        trailing: const Icon(Icons.arrow_forward_ios),
        onTap: () {},
      ),
    );
  }
}

class ProductCard extends StatelessWidget {
  final String name;
  final String price;
  final IconData icon;

  const ProductCard({
    super.key,
    required this.name,
    required this.price,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      elevation: 5,
      child: ListTile(
        leading: Icon(icon, size: 40, color: Colors.green),
        title: Text(name,
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
        subtitle: Text(price, style: const TextStyle(color: Colors.grey)),
        trailing: ElevatedButton(
          onPressed: () {},
          child: const Text("Beli"),
        ),
      ),
    );
  }
}
