
import 'package:flutter/material.dart';
import 'package:easy_localization/easy_localization.dart';

import '../widgets/product_card.dart';
import 'settings_page.dart';
import 'product_details_page.dart';

class HomePage extends StatefulWidget {
  final Function(bool) onThemeChanged;
  final bool isDark;

  const HomePage({
    super.key,
    required this.onThemeChanged,
    required this.isDark,
  });

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  static const Color olive = Color(0xFF78866B);
  static const Color beige = Color(0xFFF7F3EC);
  static const Color dark = Color(0xFF3D3935);

  String selectedCategory = 'All';
  String searchQuery = '';

  final List<Map<String, String>> products = [
    {
      'name': 'Ceramic Coffee Set',
      'price': '85.00',
      'category': 'Kitchen',
      'image': 'assets/images/coffee_set.jpg',
      'description':
      'An elegant ceramic coffee set, perfect for your daily coffee moments.',
    },
    {
      'name': 'Elegant Serving Tray',
      'price': '120.00',
      'category': 'Decor',
      'image': 'assets/images/serving_tray.jpg',
      'description':
      'A stylish serving tray designed to add elegance to your home.',
    },
    {
      'name': 'Luxury Dinnerware Set',
      'price': '250.00',
      'category': 'Kitchen',
      'image': 'assets/images/dinnerware.jpg',
      'description':
      'A beautiful dinnerware collection for memorable family gatherings.',
    },
    {
      'name': 'Decorative Vase',
      'price': '65.00',
      'category': 'Decor',
      'image': 'assets/images/vase.jpg',
      'description':
      'A modern decorative vase that brings a refined touch to any room.',
    },
    {
      'name': 'Soft Cotton Towels',
      'price': '95.00',
      'category': 'Textiles',
      'image': 'assets/images/towels.jpg',
      'description':
      'Soft and comfortable cotton towels for everyday use.',
    },
    {
      'name': 'Kitchen Storage Set',
      'price': '75.00',
      'category': 'Kitchen',
      'image': 'assets/images/storage.jpg',
      'description':
      'Practical and elegant storage containers for an organized kitchen.',
    },
  ];

  final List<String> categories = [
    'All',
    'Kitchen',
    'Decor',
    'Textiles',
  ];

  List<Map<String, String>> get filteredProducts {
    return products.where((product) {
      final matchesCategory =
          selectedCategory == 'All' ||
              product['category'] == selectedCategory;

      final matchesSearch = product['name']!
          .toLowerCase()
          .contains(searchQuery.toLowerCase());

      return matchesCategory && matchesSearch;
    }).toList();
  }

  void openSettings() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => SettingsPage(
          onThemeChanged: widget.onThemeChanged,
          isDark: widget.isDark,
        ),
      ),
    );
  }

  void openProductDetails(Map<String, String> product) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => ProductDetailsPage(
          product: product,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isDarkTheme =
        Theme.of(context).brightness == Brightness.dark;

    final background =
    isDarkTheme ? const Color(0xFF20231F) : beige;

    return Scaffold(
      backgroundColor: background,
      appBar: AppBar(
        backgroundColor: background,
        elevation: 0,
        automaticallyImplyLeading: false,
        title: Text(
          'LIVIA HOME',
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            letterSpacing: 3,
            color: isDarkTheme ? Colors.white : dark,
          ),
        ),
        actions: [
          IconButton(
            tooltip: 'settings'.tr(),
            onPressed: openSettings,
            icon: const Icon(Icons.settings_outlined),
          ),
          const SizedBox(width: 10),
        ],
      ),

      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(20, 18, 20, 8),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(25),
                      decoration: BoxDecoration(
                        color: olive,
                        borderRadius: BorderRadius.circular(24),
                      ),
                      child: Column(
                        crossAxisAlignment:
                        CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'THE LIVIA COLLECTION',
                            style: TextStyle(
                              color: Color(0xFFECE9DF),
                              fontSize: 11,
                              letterSpacing: 2,
                            ),
                          ),
                          const SizedBox(height: 12),
                          Text(
                            'home_banner_title'.tr(),
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 28,
                              fontWeight: FontWeight.bold,
                              height: 1.2,
                            ),
                          ),
                          const SizedBox(height: 10),
                          Text(
                            'home_banner_subtitle'.tr(),
                            style: const TextStyle(
                              color: Colors.white70,
                              fontSize: 14,
                            ),
                          ),
                          const SizedBox(height: 18),
                          const Icon(
                            Icons.arrow_forward_rounded,
                            color: Colors.white,
                            size: 28,
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 30),

                    Text(
                      'discover_products'.tr(),
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: isDarkTheme ? Colors.white : dark,
                      ),
                    ),

                    const SizedBox(height: 8),

                    Text(
                      'discover_subtitle'.tr(),
                      style: TextStyle(
                        color: isDarkTheme
                            ? Colors.white70
                            : const Color(0xFF8A8279),
                      ),
                    ),

                    const SizedBox(height: 22),

                    TextField(
                      onChanged: (value) {
                        setState(() {
                          searchQuery = value;
                        });
                      },
                      decoration: InputDecoration(
                        hintText: 'search_products'.tr(),
                        prefixIcon: const Icon(
                          Icons.search_rounded,
                          color: olive,
                        ),
                        filled: true,
                        fillColor: isDarkTheme
                            ? const Color(0xFF30342E)
                            : Colors.white,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(16),
                          borderSide: BorderSide.none,
                        ),
                      ),
                    ),

                    const SizedBox(height: 20),

                    SizedBox(
                      height: 45,
                      child: ListView.separated(
                        scrollDirection: Axis.horizontal,
                        itemCount: categories.length,
                        separatorBuilder: (_, _) =>
                        const SizedBox(width: 10),
                        itemBuilder: (context, index) {
                          final category = categories[index];
                          final isSelected =
                              selectedCategory == category;

                          return ChoiceChip(
                            label: Text(category),
                            selected: isSelected,
                            selectedColor: olive,
                            backgroundColor: isDarkTheme
                                ? const Color(0xFF30342E)
                                : Colors.white,
                            labelStyle: TextStyle(
                              color: isSelected
                                  ? Colors.white
                                  : isDarkTheme
                                  ? Colors.white
                                  : dark,
                              fontWeight: FontWeight.w600,
                            ),
                            showCheckmark: false,
                            side: BorderSide.none,
                            onSelected: (_) {
                              setState(() {
                                selectedCategory = category;
                              });
                            },
                          );
                        },
                      ),
                    ),

                    const SizedBox(height: 25),
                  ],
                ),
              ),
            ),

            if (filteredProducts.isEmpty)
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.all(35),
                  child: Center(
                    child: Text(
                      'no_products'.tr(),
                      style: const TextStyle(fontSize: 16),
                    ),
                  ),
                ),
              )
            else
              SliverPadding(
                padding: const EdgeInsets.fromLTRB(20, 0, 20, 30),
                sliver: SliverLayoutBuilder(
                  builder: (context, constraints) {
                    final width = constraints.crossAxisExtent;
                    final columns = width >= 700 ? 3 : 2;

                    return SliverGrid(
                      gridDelegate:
                      SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: columns,
                        mainAxisSpacing: 15,
                        crossAxisSpacing: 15,
                        mainAxisExtent: 255,
                      ),
                      delegate: SliverChildBuilderDelegate(
                            (context, index) {
                          final product = filteredProducts[index];

                          return ProductCard(
                            name: product['name']!,
                            price: product['price']!,
                            image: product['image']!,
                            onTap: () => openProductDetails(product),
                          );
                        },
                        childCount: filteredProducts.length,
                      ),
                    );
                  },
                ),
              ),
          ],
        ),
      ),
    );
  }
}
