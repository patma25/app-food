import 'dart:math';
import 'package:flutter/material.dart';

void main() {
  runApp(const ParawanPatmaApp());
}

class ParawanPatmaApp extends StatelessWidget {
  const ParawanPatmaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Kedai Parawan Patma',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        fontFamily: 'Arial',
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFFE91E63),
          brightness: Brightness.light,
        ),
        scaffoldBackgroundColor: const Color(0xFFFFF7FA),
        useMaterial3: true,
      ),
      home: const SplashScreen(),
    );
  }
}

/* =========================
   SPLASH SCREEN
========================= */

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();

    Future.delayed(const Duration(seconds: 2), () {
      if (!mounted) return;
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (_) => const MainPage(),
        ),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Color(0xFFFF4F8B),
              Color(0xFFE91E63),
              Color(0xFFFF9DBD),
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: const Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CircleAvatar(
              radius: 58,
              backgroundColor: Colors.white,
              child: Icon(
                Icons.restaurant_menu_rounded,
                size: 62,
                color: Color(0xFFE91E63),
              ),
            ),
            SizedBox(height: 22),
            Text(
              'Kedai Parawan Patma',
              style: TextStyle(
                color: Colors.white,
                fontSize: 28,
                fontWeight: FontWeight.w900,
                letterSpacing: 0.4,
              ),
            ),
            SizedBox(height: 8),
            Text(
              'Food • Snack • Drink',
              style: TextStyle(
                color: Colors.white,
                fontSize: 15,
                fontWeight: FontWeight.w500,
              ),
            ),
            SizedBox(height: 36),
            SizedBox(
              width: 34,
              height: 34,
              child: CircularProgressIndicator(
                color: Colors.white,
                strokeWidth: 3,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/* =========================
   MODEL DATA
========================= */

class MenuItem {
  final String id;
  final String name;
  final String category;
  final int price;
  final String image;
  final String description;
  final IconData fallbackIcon;

  const MenuItem({
    required this.id,
    required this.name,
    required this.category,
    required this.price,
    required this.image,
    required this.description,
    required this.fallbackIcon,
  });
}

class CartItem {
  final MenuItem menu;
  int qty;

  CartItem({
    required this.menu,
    required this.qty,
  });
}

final List<MenuItem> allMenus = [
  const MenuItem(
    id: 'm1',
    name: 'Ayam Geprek Patma',
    category: 'Makanan',
    price: 18000,
    image: 'assets/images/ayam_geprek.png',
    description:
        'Ayam geprek renyah dengan sambal khas Patma yang pedas dan gurih.',
    fallbackIcon: Icons.set_meal_rounded,
  ),
  const MenuItem(
    id: 'm2',
    name: 'Mie Goreng Spesial',
    category: 'Makanan',
    price: 16000,
    image: 'assets/images/mie_goreng.png',
    description:
        'Mie goreng spesial dengan bumbu gurih, sayuran, dan topping pilihan.',
    fallbackIcon: Icons.ramen_dining_rounded,
  ),
  const MenuItem(
    id: 'm3',
    name: 'Nasi Chicken Katsu',
    category: 'Makanan',
    price: 22000,
    image: 'assets/images/nasi_chicken_katsu.png',
    description:
        'Nasi hangat dengan chicken katsu crispy dan saus khas yang creamy.',
    fallbackIcon: Icons.lunch_dining_rounded,
  ),
  const MenuItem(
    id: 'm4',
    name: 'Burger Patma',
    category: 'Makanan',
    price: 20000,
    image: 'assets/images/burger_patma.png',
    description:
        'Burger lembut dengan isian daging, sayuran segar, dan saus premium.',
    fallbackIcon: Icons.fastfood_rounded,
  ),
  const MenuItem(
    id: 's1',
    name: 'Kentang Goreng',
    category: 'Snack',
    price: 12000,
    image: 'assets/images/kentang_goreng.png',
    description:
        'Kentang goreng renyah dengan rasa gurih, cocok untuk teman santai.',
    fallbackIcon: Icons.local_pizza_rounded,
  ),
  const MenuItem(
    id: 's2',
    name: 'Roti Bakar',
    category: 'Snack',
    price: 13000,
    image: 'assets/images/roti_bakar.png',
    description:
        'Roti bakar hangat dengan tekstur lembut dan topping manis pilihan.',
    fallbackIcon: Icons.bakery_dining_rounded,
  ),
  const MenuItem(
    id: 'd1',
    name: 'Es Teh Manis',
    category: 'Minuman',
    price: 5000,
    image: 'assets/images/es_teh.png',
    description:
        'Es teh manis segar, cocok diminum setelah makan makanan pedas.',
    fallbackIcon: Icons.local_drink_rounded,
  ),
  const MenuItem(
    id: 'd2',
    name: 'Es Coklat',
    category: 'Minuman',
    price: 10000,
    image: 'assets/images/es_coklat.png',
    description:
        'Minuman coklat dingin dengan rasa manis, creamy, dan menyegarkan.',
    fallbackIcon: Icons.emoji_food_beverage_rounded,
  ),
  const MenuItem(
    id: 'd3',
    name: 'Matcha Latte',
    category: 'Minuman',
    price: 15000,
    image: 'assets/images/matcha_latte.png',
    description:
        'Matcha latte lembut dengan rasa teh hijau yang harum dan creamy.',
    fallbackIcon: Icons.coffee_rounded,
  ),
  const MenuItem(
    id: 'd4',
    name: 'Kopi Susu Patma',
    category: 'Minuman',
    price: 14000,
    image: 'assets/images/kopi_susu.png',
    description:
        'Kopi susu khas Patma dengan perpaduan kopi, susu, dan gula aren.',
    fallbackIcon: Icons.coffee_maker_rounded,
  ),
];

/* =========================
   MAIN PAGE
========================= */

class MainPage extends StatefulWidget {
  const MainPage({super.key});

  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  int selectedNav = 0;
  String selectedCategory = 'Semua';
  final List<CartItem> cart = [];

  int get totalItems {
    int total = 0;
    for (final item in cart) {
      total += item.qty;
    }
    return total;
  }

  int get totalPrice {
    int total = 0;
    for (final item in cart) {
      total += item.menu.price * item.qty;
    }
    return total;
  }

  List<MenuItem> get filteredMenus {
    if (selectedCategory == 'Semua') return allMenus;
    return allMenus.where((item) => item.category == selectedCategory).toList();
  }

  void addToCart(MenuItem menu) {
    setState(() {
      final index = cart.indexWhere((item) => item.menu.id == menu.id);

      if (index >= 0) {
        cart[index].qty++;
      } else {
        cart.add(CartItem(menu: menu, qty: 1));
      }
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('${menu.name} ditambahkan ke keranjang'),
        backgroundColor: const Color(0xFFE91E63),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
      ),
    );
  }

  void increaseQty(CartItem item) {
    setState(() {
      item.qty++;
    });
  }

  void decreaseQty(CartItem item) {
    setState(() {
      if (item.qty > 1) {
        item.qty--;
      } else {
        cart.remove(item);
      }
    });
  }

  void clearCart() {
    setState(() {
      cart.clear();
    });
  }

  @override
  Widget build(BuildContext context) {
    final bool isWide = MediaQuery.of(context).size.width >= 900;

    return Scaffold(
      body: SafeArea(
        child: Stack(
          children: [
            if (isWide)
              Row(
                children: [
                  Expanded(
                    flex: 7,
                    child: HomeContent(
                      selectedCategory: selectedCategory,
                      filteredMenus: filteredMenus,
                      onCategoryChanged: (value) {
                        setState(() {
                          selectedCategory = value;
                        });
                      },
                      onMenuTap: openDetail,
                      onAddToCart: addToCart,
                    ),
                  ),
                  Expanded(
                    flex: 4,
                    child: CartContent(
                      cart: cart,
                      totalPrice: totalPrice,
                      onIncrease: increaseQty,
                      onDecrease: decreaseQty,
                      onCheckout: openPayment,
                    ),
                  ),
                ],
              )
            else
              IndexedStack(
                index: selectedNav,
                children: [
                  HomeContent(
                    selectedCategory: selectedCategory,
                    filteredMenus: filteredMenus,
                    onCategoryChanged: (value) {
                      setState(() {
                        selectedCategory = value;
                      });
                    },
                    onMenuTap: openDetail,
                    onAddToCart: addToCart,
                  ),
                  CartContent(
                    cart: cart,
                    totalPrice: totalPrice,
                    onIncrease: increaseQty,
                    onDecrease: decreaseQty,
                    onCheckout: openPayment,
                  ),
                  const AboutContent(),
                ],
              ),

            const Positioned(
              right: 16,
              bottom: 86,
              child: WatermarkText(),
            ),
          ],
        ),
      ),
      bottomNavigationBar: isWide
          ? null
          : NavigationBar(
              selectedIndex: selectedNav,
              onDestinationSelected: (index) {
                setState(() {
                  selectedNav = index;
                });
              },
              backgroundColor: Colors.white,
              indicatorColor: const Color(0xFFFFD7E5),
              destinations: [
                const NavigationDestination(
                  icon: Icon(Icons.home_outlined),
                  selectedIcon: Icon(Icons.home_rounded),
                  label: 'Beranda',
                ),
                NavigationDestination(
                  icon: Badge(
                    label: Text('$totalItems'),
                    isLabelVisible: totalItems > 0,
                    child: const Icon(Icons.shopping_bag_outlined),
                  ),
                  selectedIcon: Badge(
                    label: Text('$totalItems'),
                    isLabelVisible: totalItems > 0,
                    child: const Icon(Icons.shopping_bag_rounded),
                  ),
                  label: 'Keranjang',
                ),
                const NavigationDestination(
                  icon: Icon(Icons.info_outline_rounded),
                  selectedIcon: Icon(Icons.info_rounded),
                  label: 'Tentang',
                ),
              ],
            ),
    );
  }

  void openDetail(MenuItem menu) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => DetailPage(
          menu: menu,
          onAddToCart: addToCart,
        ),
      ),
    );
  }

  void openPayment() {
    if (cart.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: const Text('Keranjang masih kosong'),
          backgroundColor: Colors.redAccent,
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
        ),
      );
      return;
    }

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => PaymentPage(
          totalPrice: totalPrice,
          onSuccess: () {
            clearCart();
          },
        ),
      ),
    );
  }
}

/* =========================
   HOME CONTENT
========================= */

class HomeContent extends StatelessWidget {
  final String selectedCategory;
  final List<MenuItem> filteredMenus;
  final ValueChanged<String> onCategoryChanged;
  final ValueChanged<MenuItem> onMenuTap;
  final ValueChanged<MenuItem> onAddToCart;

  const HomeContent({
    super.key,
    required this.selectedCategory,
    required this.filteredMenus,
    required this.onCategoryChanged,
    required this.onMenuTap,
    required this.onAddToCart,
  });

  @override
  Widget build(BuildContext context) {
    final bool isWide = MediaQuery.of(context).size.width >= 900;

    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(18, 18, 18, 110),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const HeaderSection(),
          const SizedBox(height: 18),
          const PromoCard(),
          const SizedBox(height: 20),
          CategoryChips(
            selectedCategory: selectedCategory,
            onCategoryChanged: onCategoryChanged,
          ),
          const SizedBox(height: 18),
          Text(
            'Menu Pilihan',
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.w900,
                  color: const Color(0xFF2A2A2A),
                ),
          ),
          const SizedBox(height: 12),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: filteredMenus.length,
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: isWide ? 3 : 2,
              crossAxisSpacing: 14,
              mainAxisSpacing: 14,
              childAspectRatio: isWide ? 0.82 : 0.72,
            ),
            itemBuilder: (context, index) {
              final menu = filteredMenus[index];
              return MenuCard(
                menu: menu,
                onTap: () => onMenuTap(menu),
                onAdd: () => onAddToCart(menu),
              );
            },
          ),
        ],
      ),
    );
  }
}

class HeaderSection extends StatelessWidget {
  const HeaderSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        const CircleAvatar(
          radius: 28,
          backgroundColor: Color(0xFFFFD7E5),
          child: Icon(
            Icons.restaurant_menu_rounded,
            color: Color(0xFFE91E63),
            size: 30,
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Selamat datang di',
                style: TextStyle(
                  fontSize: 13,
                  color: Color(0xFF777777),
                ),
              ),
              Text(
                'Kedai Parawan Patma',
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.w900,
                      color: const Color(0xFF222222),
                    ),
              ),
            ],
          ),
        ),
        Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(18),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.05),
                blurRadius: 16,
                offset: const Offset(0, 8),
              ),
            ],
          ),
          child: const Icon(
            Icons.notifications_none_rounded,
            color: Color(0xFFE91E63),
          ),
        ),
      ],
    );
  }
}

class PromoCard extends StatelessWidget {
  const PromoCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [
            Color(0xFFFF4F8B),
            Color(0xFFE91E63),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(28),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFFE91E63).withValues(alpha: 0.22),
            blurRadius: 24,
            offset: const Offset(0, 14),
          ),
        ],
      ),
      child: Row(
        children: [
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Menu fresh setiap hari',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 21,
                    fontWeight: FontWeight.w900,
                  ),
                ),
                SizedBox(height: 8),
                Text(
                  'Pilih makanan, snack, dan minuman favoritmu tanpa antre lama.',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 13.5,
                    height: 1.4,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 12),
          Container(
            height: 82,
            width: 82,
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.22),
              borderRadius: BorderRadius.circular(24),
            ),
            child: const Icon(
              Icons.delivery_dining_rounded,
              size: 48,
              color: Colors.white,
            ),
          ),
        ],
      ),
    );
  }
}

class CategoryChips extends StatelessWidget {
  final String selectedCategory;
  final ValueChanged<String> onCategoryChanged;

  const CategoryChips({
    super.key,
    required this.selectedCategory,
    required this.onCategoryChanged,
  });

  @override
  Widget build(BuildContext context) {
    final categories = ['Semua', 'Makanan', 'Snack', 'Minuman'];

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: categories.map((category) {
          final bool active = selectedCategory == category;

          return Padding(
            padding: const EdgeInsets.only(right: 10),
            child: ChoiceChip(
              selected: active,
              label: Text(category),
              onSelected: (_) => onCategoryChanged(category),
              selectedColor: const Color(0xFFE91E63),
              backgroundColor: Colors.white,
              labelStyle: TextStyle(
                color: active ? Colors.white : const Color(0xFF555555),
                fontWeight: FontWeight.w800,
              ),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
                side: BorderSide(
                  color: active
                      ? const Color(0xFFE91E63)
                      : const Color(0xFFFFC2D8),
                ),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }
}

class MenuCard extends StatelessWidget {
  final MenuItem menu;
  final VoidCallback onTap;
  final VoidCallback onAdd;

  const MenuCard({
    super.key,
    required this.menu,
    required this.onTap,
    required this.onAdd,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white,
      borderRadius: BorderRadius.circular(26),
      child: InkWell(
        borderRadius: BorderRadius.circular(26),
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(26),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.04),
                blurRadius: 18,
                offset: const Offset(0, 10),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Hero(
                  tag: menu.id,
                  child: SafeMenuImage(
                    imagePath: menu.image,
                    fallbackIcon: menu.fallbackIcon,
                    radius: 22,
                  ),
                ),
              ),
              const SizedBox(height: 10),
              Text(
                menu.name,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  fontWeight: FontWeight.w900,
                  fontSize: 14.5,
                  color: Color(0xFF232323),
                ),
              ),
              const SizedBox(height: 5),
              Text(
                menu.category,
                style: const TextStyle(
                  color: Color(0xFF999999),
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 8),
              Row(
                children: [
                  Expanded(
                    child: Text(
                      rupiah(menu.price),
                      style: const TextStyle(
                        color: Color(0xFFE91E63),
                        fontSize: 14,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                  ),
                  InkWell(
                    onTap: onAdd,
                    borderRadius: BorderRadius.circular(16),
                    child: Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: const Color(0xFFE91E63),
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: const Icon(
                        Icons.add_rounded,
                        color: Colors.white,
                        size: 20,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/* =========================
   DETAIL PAGE
========================= */

class DetailPage extends StatelessWidget {
  final MenuItem menu;
  final ValueChanged<MenuItem> onAddToCart;

  const DetailPage({
    super.key,
    required this.menu,
    required this.onAddToCart,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFF7FA),
      appBar: AppBar(
        backgroundColor: const Color(0xFFFFF7FA),
        title: const Text(
          'Detail Menu',
          style: TextStyle(fontWeight: FontWeight.w900),
        ),
        centerTitle: true,
      ),
      body: Stack(
        children: [
          SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(18, 10, 18, 110),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Hero(
                  tag: menu.id,
                  child: SafeMenuImage(
                    imagePath: menu.image,
                    fallbackIcon: menu.fallbackIcon,
                    height: 260,
                    radius: 32,
                  ),
                ),
                const SizedBox(height: 22),
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        menu.name,
                        style: const TextStyle(
                          fontSize: 26,
                          fontWeight: FontWeight.w900,
                          color: Color(0xFF222222),
                        ),
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 14,
                        vertical: 8,
                      ),
                      decoration: BoxDecoration(
                        color: const Color(0xFFFFD7E5),
                        borderRadius: BorderRadius.circular(18),
                      ),
                      child: Text(
                        menu.category,
                        style: const TextStyle(
                          color: Color(0xFFE91E63),
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Text(
                  rupiah(menu.price),
                  style: const TextStyle(
                    color: Color(0xFFE91E63),
                    fontSize: 22,
                    fontWeight: FontWeight.w900,
                  ),
                ),
                const SizedBox(height: 20),
                const Text(
                  'Deskripsi',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w900,
                    color: Color(0xFF222222),
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  menu.description,
                  style: const TextStyle(
                    color: Color(0xFF666666),
                    fontSize: 15,
                    height: 1.6,
                  ),
                ),
                const SizedBox(height: 20),
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(24),
                  ),
                  child: const Row(
                    children: [
                      Icon(
                        Icons.access_time_rounded,
                        color: Color(0xFFE91E63),
                      ),
                      SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          'Estimasi dibuat 10 - 20 menit setelah pembayaran berhasil.',
                          style: TextStyle(
                            fontWeight: FontWeight.w700,
                            color: Color(0xFF555555),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const Positioned(
            right: 16,
            bottom: 86,
            child: WatermarkText(),
          ),
        ],
      ),
      bottomNavigationBar: Container(
        padding: const EdgeInsets.fromLTRB(18, 12, 18, 18),
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(
            top: Radius.circular(28),
          ),
        ),
        child: ElevatedButton.icon(
          onPressed: () {
            onAddToCart(menu);
            Navigator.pop(context);
          },
          icon: const Icon(Icons.shopping_bag_rounded),
          label: const Text('Tambah ke Keranjang'),
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFFE91E63),
            foregroundColor: Colors.white,
            minimumSize: const Size(double.infinity, 54),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
            ),
            textStyle: const TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w900,
            ),
          ),
        ),
      ),
    );
  }
}

/* =========================
   CART CONTENT
========================= */

class CartContent extends StatelessWidget {
  final List<CartItem> cart;
  final int totalPrice;
  final ValueChanged<CartItem> onIncrease;
  final ValueChanged<CartItem> onDecrease;
  final VoidCallback onCheckout;

  const CartContent({
    super.key,
    required this.cart,
    required this.totalPrice,
    required this.onIncrease,
    required this.onDecrease,
    required this.onCheckout,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      color: const Color(0xFFFFF7FA),
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(18, 20, 18, 10),
            child: Row(
              children: [
                Text(
                  'Keranjang',
                  style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                        fontWeight: FontWeight.w900,
                        color: const Color(0xFF222222),
                      ),
                ),
                const Spacer(),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 7,
                  ),
                  decoration: BoxDecoration(
                    color: const Color(0xFFFFD7E5),
                    borderRadius: BorderRadius.circular(18),
                  ),
                  child: Text(
                    '${cart.length} item',
                    style: const TextStyle(
                      color: Color(0xFFE91E63),
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: cart.isEmpty
                ? const EmptyCart()
                : ListView.separated(
                    padding: const EdgeInsets.fromLTRB(18, 10, 18, 16),
                    itemCount: cart.length,
                    separatorBuilder: (_, __) => const SizedBox(height: 12),
                    itemBuilder: (context, index) {
                      final item = cart[index];
                      return CartTile(
                        item: item,
                        onIncrease: () => onIncrease(item),
                        onDecrease: () => onDecrease(item),
                      );
                    },
                  ),
          ),
          Container(
            padding: const EdgeInsets.fromLTRB(18, 14, 18, 18),
            decoration: const BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.vertical(
                top: Radius.circular(28),
              ),
            ),
            child: Column(
              children: [
                Row(
                  children: [
                    const Text(
                      'Total Pembayaran',
                      style: TextStyle(
                        color: Color(0xFF666666),
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const Spacer(),
                    Text(
                      rupiah(totalPrice),
                      style: const TextStyle(
                        color: Color(0xFFE91E63),
                        fontSize: 20,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 14),
                ElevatedButton.icon(
                  onPressed: onCheckout,
                  icon: const Icon(Icons.payment_rounded),
                  label: const Text('Lanjut Pembayaran'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFFE91E63),
                    foregroundColor: Colors.white,
                    minimumSize: const Size(double.infinity, 54),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                    textStyle: const TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class EmptyCart extends StatelessWidget {
  const EmptyCart({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        margin: const EdgeInsets.all(24),
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(28),
        ),
        child: const Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.shopping_bag_outlined,
              size: 68,
              color: Color(0xFFE91E63),
            ),
            SizedBox(height: 14),
            Text(
              'Keranjang masih kosong',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w900,
                color: Color(0xFF222222),
              ),
            ),
            SizedBox(height: 8),
            Text(
              'Pilih menu favoritmu terlebih dahulu.',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: Color(0xFF777777),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class CartTile extends StatelessWidget {
  final CartItem item;
  final VoidCallback onIncrease;
  final VoidCallback onDecrease;

  const CartTile({
    super.key,
    required this.item,
    required this.onIncrease,
    required this.onDecrease,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
      ),
      child: Row(
        children: [
          SafeMenuImage(
            imagePath: item.menu.image,
            fallbackIcon: item.menu.fallbackIcon,
            width: 74,
            height: 74,
            radius: 20,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item.menu.name,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontWeight: FontWeight.w900,
                    color: Color(0xFF222222),
                  ),
                ),
                const SizedBox(height: 5),
                Text(
                  rupiah(item.menu.price),
                  style: const TextStyle(
                    color: Color(0xFFE91E63),
                    fontWeight: FontWeight.w900,
                  ),
                ),
              ],
            ),
          ),
          Row(
            children: [
              QtyButton(
                icon: Icons.remove_rounded,
                onTap: onDecrease,
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8),
                child: Text(
                  '${item.qty}',
                  style: const TextStyle(
                    fontWeight: FontWeight.w900,
                  ),
                ),
              ),
              QtyButton(
                icon: Icons.add_rounded,
                onTap: onIncrease,
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class QtyButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;

  const QtyButton({
    super.key,
    required this.icon,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(14),
      child: Container(
        padding: const EdgeInsets.all(6),
        decoration: BoxDecoration(
          color: const Color(0xFFFFD7E5),
          borderRadius: BorderRadius.circular(14),
        ),
        child: Icon(
          icon,
          size: 18,
          color: const Color(0xFFE91E63),
        ),
      ),
    );
  }
}

/* =========================
   PAYMENT PAGE
========================= */

class PaymentPage extends StatefulWidget {
  final int totalPrice;
  final VoidCallback onSuccess;

  const PaymentPage({
    super.key,
    required this.totalPrice,
    required this.onSuccess,
  });

  @override
  State<PaymentPage> createState() => _PaymentPageState();
}

class _PaymentPageState extends State<PaymentPage> {
  String selectedPayment = 'Bayar di Kasir';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFF7FA),
      appBar: AppBar(
        backgroundColor: const Color(0xFFFFF7FA),
        title: const Text(
          'Pembayaran',
          style: TextStyle(fontWeight: FontWeight.w900),
        ),
        centerTitle: true,
      ),
      body: Stack(
        children: [
          SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(18, 16, 18, 120),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                PaymentSummary(totalPrice: widget.totalPrice),
                const SizedBox(height: 20),
                const Text(
                  'Pilih Metode Pembayaran',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w900,
                    color: Color(0xFF222222),
                  ),
                ),
                const SizedBox(height: 12),
                PaymentOption(
                  title: 'Bayar di Kasir',
                  subtitle: 'Bayar langsung saat pesanan dikonfirmasi.',
                  icon: Icons.point_of_sale_rounded,
                  selected: selectedPayment == 'Bayar di Kasir',
                  onTap: () {
                    setState(() {
                      selectedPayment = 'Bayar di Kasir';
                    });
                  },
                ),
                const SizedBox(height: 12),
                PaymentOption(
                  title: 'Transfer',
                  subtitle: 'Transfer ke rekening kedai, lalu konfirmasi kasir.',
                  icon: Icons.account_balance_rounded,
                  selected: selectedPayment == 'Transfer',
                  onTap: () {
                    setState(() {
                      selectedPayment = 'Transfer';
                    });
                  },
                ),
                const SizedBox(height: 20),
                if (selectedPayment == 'Transfer')
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(18),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(24),
                      border: Border.all(
                        color: const Color(0xFFFFC2D8),
                      ),
                    ),
                    child: const Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Informasi Transfer',
                          style: TextStyle(
                            fontWeight: FontWeight.w900,
                            fontSize: 16,
                          ),
                        ),
                        SizedBox(height: 10),
                        Text('Bank: BRI / BNI / Mandiri'),
                        Text('No. Rekening: 1234567890'),
                        Text('Atas Nama: Kedai Parawan Patma'),
                      ],
                    ),
                  ),
              ],
            ),
          ),
          const Positioned(
            right: 16,
            bottom: 86,
            child: WatermarkText(),
          ),
        ],
      ),
      bottomNavigationBar: Container(
        padding: const EdgeInsets.fromLTRB(18, 12, 18, 18),
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(
            top: Radius.circular(28),
          ),
        ),
        child: ElevatedButton.icon(
          onPressed: () {
            final queueNumber = generateQueueNumber();
            widget.onSuccess();

            Navigator.pushReplacement(
              context,
              MaterialPageRoute(
                builder: (_) => SuccessPage(
                  queueNumber: queueNumber,
                  paymentMethod: selectedPayment,
                  totalPrice: widget.totalPrice,
                ),
              ),
            );
          },
          icon: const Icon(Icons.check_circle_rounded),
          label: const Text('Bayar Sekarang'),
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFFE91E63),
            foregroundColor: Colors.white,
            minimumSize: const Size(double.infinity, 54),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
            ),
            textStyle: const TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w900,
            ),
          ),
        ),
      ),
    );
  }
}

class PaymentSummary extends StatelessWidget {
  final int totalPrice;

  const PaymentSummary({
    super.key,
    required this.totalPrice,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [
            Color(0xFFFF4F8B),
            Color(0xFFE91E63),
          ],
        ),
        borderRadius: BorderRadius.circular(28),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Icon(
            Icons.receipt_long_rounded,
            color: Colors.white,
            size: 42,
          ),
          const SizedBox(height: 14),
          const Text(
            'Total yang harus dibayar',
            style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            rupiah(totalPrice),
            style: const TextStyle(
              color: Colors.white,
              fontSize: 30,
              fontWeight: FontWeight.w900,
            ),
          ),
        ],
      ),
    );
  }
}

class PaymentOption extends StatelessWidget {
  final String title;
  final String subtitle;
  final IconData icon;
  final bool selected;
  final VoidCallback onTap;

  const PaymentOption({
    super.key,
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white,
      borderRadius: BorderRadius.circular(24),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(24),
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(24),
            border: Border.all(
              color:
                  selected ? const Color(0xFFE91E63) : const Color(0xFFFFD7E5),
              width: selected ? 2 : 1,
            ),
          ),
          child: Row(
            children: [
              CircleAvatar(
                backgroundColor: const Color(0xFFFFD7E5),
                child: Icon(
                  icon,
                  color: const Color(0xFFE91E63),
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        fontWeight: FontWeight.w900,
                        color: Color(0xFF222222),
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      subtitle,
                      style: const TextStyle(
                        color: Color(0xFF777777),
                        fontSize: 13,
                      ),
                    ),
                  ],
                ),
              ),
              Icon(
                selected
                    ? Icons.radio_button_checked_rounded
                    : Icons.radio_button_off_rounded,
                color: selected
                    ? const Color(0xFFE91E63)
                    : const Color(0xFFBBBBBB),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/* =========================
   SUCCESS PAGE
========================= */

class SuccessPage extends StatelessWidget {
  final String queueNumber;
  final String paymentMethod;
  final int totalPrice;

  const SuccessPage({
    super.key,
    required this.queueNumber,
    required this.paymentMethod,
    required this.totalPrice,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFF7FA),
      body: SafeArea(
        child: Stack(
          children: [
            Center(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(22),
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(24),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(34),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.06),
                        blurRadius: 26,
                        offset: const Offset(0, 14),
                      ),
                    ],
                  ),
                  child: Column(
                    children: [
                      Container(
                        width: 96,
                        height: 96,
                        decoration: const BoxDecoration(
                          color: Color(0xFFFFD7E5),
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(
                          Icons.check_circle_rounded,
                          color: Color(0xFFE91E63),
                          size: 64,
                        ),
                      ),
                      const SizedBox(height: 20),
                      const Text(
                        'Pembayaran Berhasil',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 25,
                          fontWeight: FontWeight.w900,
                          color: Color(0xFF222222),
                        ),
                      ),
                      const SizedBox(height: 10),
                      const Text(
                        'Pesanan anda sedang dibuat. Tunggu pelayan mengantar makanan anda di meja anda 😊.',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: Color(0xFF666666),
                          fontSize: 15,
                          height: 1.5,
                        ),
                      ),
                      const SizedBox(height: 24),
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(18),
                        decoration: BoxDecoration(
                          gradient: const LinearGradient(
                            colors: [
                              Color(0xFFFF4F8B),
                              Color(0xFFE91E63),
                            ],
                          ),
                          borderRadius: BorderRadius.circular(26),
                        ),
                        child: Column(
                          children: [
                            const Text(
                              'Nomor Antrean',
                              style: TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              queueNumber,
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 42,
                                fontWeight: FontWeight.w900,
                                letterSpacing: 2,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 18),
                      InfoRow(
                        label: 'Metode Pembayaran',
                        value: paymentMethod,
                      ),
                      InfoRow(
                        label: 'Total',
                        value: rupiah(totalPrice),
                      ),
                      const SizedBox(height: 24),
                      ElevatedButton.icon(
                        onPressed: () {
                          Navigator.pushAndRemoveUntil(
                            context,
                            MaterialPageRoute(
                              builder: (_) => const MainPage(),
                            ),
                            (route) => false,
                          );
                        },
                        icon: const Icon(Icons.home_rounded),
                        label: const Text('Kembali ke Beranda'),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFFE91E63),
                          foregroundColor: Colors.white,
                          minimumSize: const Size(double.infinity, 54),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(20),
                          ),
                          textStyle: const TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w900,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            const Positioned(
              right: 16,
              bottom: 18,
              child: WatermarkText(),
            ),
          ],
        ),
      ),
    );
  }
}

class InfoRow extends StatelessWidget {
  final String label;
  final String value;

  const InfoRow({
    super.key,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 9),
      child: Row(
        children: [
          Text(
            label,
            style: const TextStyle(
              color: Color(0xFF777777),
              fontWeight: FontWeight.w700,
            ),
          ),
          const Spacer(),
          Text(
            value,
            style: const TextStyle(
              color: Color(0xFF222222),
              fontWeight: FontWeight.w900,
            ),
          ),
        ],
      ),
    );
  }
}

/* =========================
   ABOUT CONTENT
========================= */

class AboutContent extends StatelessWidget {
  const AboutContent({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(18, 28, 18, 110),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Tentang Aplikasi',
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.w900,
                  color: const Color(0xFF222222),
                ),
          ),
          const SizedBox(height: 16),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(28),
            ),
            child: const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(
                  Icons.restaurant_rounded,
                  color: Color(0xFFE91E63),
                  size: 42,
                ),
                SizedBox(height: 14),
                Text(
                  'Kedai Parawan Patma',
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.w900,
                    color: Color(0xFF222222),
                  ),
                ),
                SizedBox(height: 10),
                Text(
                  'Aplikasi ini dibuat untuk pemesanan makanan dan minuman sederhana tanpa login. User dapat memilih menu, memasukkan ke keranjang, memilih pembayaran, lalu mendapatkan nomor antrean otomatis.',
                  style: TextStyle(
                    color: Color(0xFF666666),
                    height: 1.6,
                    fontSize: 15,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/* =========================
   REUSABLE WIDGET
========================= */

class SafeMenuImage extends StatelessWidget {
  final String imagePath;
  final IconData fallbackIcon;
  final double? width;
  final double? height;
  final double radius;

  const SafeMenuImage({
    super.key,
    required this.imagePath,
    required this.fallbackIcon,
    this.width,
    this.height,
    this.radius = 20,
  });

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(radius),
      child: Container(
        width: width ?? double.infinity,
        height: height,
        color: const Color(0xFFFFD7E5),
        child: Image.asset(
          imagePath,
          width: width ?? double.infinity,
          height: height,
          fit: BoxFit.cover,
          errorBuilder: (context, error, stackTrace) {
            return Container(
              width: width ?? double.infinity,
              height: height,
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    Color(0xFFFFD7E5),
                    Color(0xFFFFEDF4),
                  ],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),
              child: Icon(
                fallbackIcon,
                color: const Color(0xFFE91E63),
                size: 46,
              ),
            );
          },
        ),
      ),
    );
  }
}

class WatermarkText extends StatelessWidget {
  const WatermarkText({super.key});

  @override
  Widget build(BuildContext context) {
    return Opacity(
      opacity: 0.36,
      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: 10,
          vertical: 6,
        ),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(99),
          border: Border.all(
            color: const Color(0xFFFFC2D8),
          ),
        ),
        child: const Text(
          'Kedai Parawan Patma',
          style: TextStyle(
            color: Color(0xFFE91E63),
            fontSize: 10,
            fontWeight: FontWeight.w900,
          ),
        ),
      ),
    );
  }
}

/* =========================
   HELPER FUNCTION
========================= */

String rupiah(int value) {
  final text = value.toString();
  final buffer = StringBuffer();

  int counter = 0;
  for (int i = text.length - 1; i >= 0; i--) {
    counter++;
    buffer.write(text[i]);

    if (counter == 3 && i != 0) {
      buffer.write('.');
      counter = 0;
    }
  }

  return 'Rp${buffer.toString().split('').reversed.join()}';
}

String generateQueueNumber() {
  final random = Random();
  final number = 10 + random.nextInt(90);
  return 'PP-$number';
}