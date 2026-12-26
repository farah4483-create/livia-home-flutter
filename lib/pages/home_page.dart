
import 'package:flutter/material.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:provider/provider.dart';

import '../providers/product_provider.dart';
import '../providers/settings_provider.dart';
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

  final List<String> categories = [
    'All',
    'kitchen-accessories',
    'home-decoration',
    'furniture',
  ];

  late final TextEditingController searchController;

  @override
  void initState() {
    super.initState();

    searchController = TextEditingController(
      text: context.read<ProductProvider>().searchQuery,
    );

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;

      context.read<ProductProvider>().fetchProducts();
    });
  }

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  String categoryName(String category, bool ar) {
    switch (category) {
      case 'All':
        return ar ? 'الكل' : 'All';

      case 'kitchen-accessories':
        return ar ? 'المطبخ' : 'Kitchen';

      case 'home-decoration':
        return ar ? 'الديكور' : 'Decor';

      case 'furniture':
        return ar ? 'الأثاث' : 'Furniture';

      default:
        return category;
    }
  }

  void openSettings() {
    final settings = context.read<SettingsProvider>();

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => SettingsPage(
          onThemeChanged: settings.changeTheme,
          isDark: settings.isDark,
        ),
      ),
    );
  }

  void openProductDetails(int productId) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => ProductDetailsPage(
          productId: productId,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<ProductProvider>();
    final products = provider.filteredProducts;

    final ar = context.locale.languageCode == 'ar';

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
        child: RefreshIndicator(
          color: olive,
          onRefresh: provider.fetchProducts,

          child: CustomScrollView(
            physics: const AlwaysScrollableScrollPhysics(),

            slivers: [
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(
                    20, 18, 20, 8,
                  ),

                  child: Column(
                    crossAxisAlignment:
                    CrossAxisAlignment.start,

                    children: [
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(25),

                        decoration: BoxDecoration(
                          color: olive,
                          borderRadius:
                          BorderRadius.circular(24),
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
                          color: isDarkTheme
                              ? Colors.white
                              : dark,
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
                        controller: searchController,

                        onChanged: provider.setSearchQuery,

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
                            borderRadius:
                            BorderRadius.circular(16),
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
                                provider.selectedCategory ==
                                    category;

                            return ChoiceChip(
                              label: Text(
                                categoryName(category, ar),
                              ),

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
                                provider.setCategory(category);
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

              if (provider.isLoading)
                const SliverToBoxAdapter(
                  child: Padding(
                    padding: EdgeInsets.all(40),

                    child: Center(
                      child: CircularProgressIndicator(
                        color: olive,
                      ),
                    ),
                  ),
                )

              else if (provider.error != null)
                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.all(30),

                    child: Column(
                      children: [
                        const Icon(
                          Icons.wifi_off_rounded,
                          color: olive,
                          size: 50,
                        ),

                        const SizedBox(height: 15),

                        Text(
                          ar
                              ? 'تعذر تحميل المنتجات'
                              : 'Unable to load products',
                          textAlign: TextAlign.center,
                        ),

                        const SizedBox(height: 15),

                        OutlinedButton(
                          onPressed: provider.fetchProducts,

                          child: Text(
                            ar ? 'إعادة المحاولة' : 'Retry',
                          ),
                        ),
                      ],
                    ),
                  ),
                )

              else if (products.isEmpty)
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
                    padding: const EdgeInsets.fromLTRB(
                      20, 0, 20, 30,
                    ),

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
                              final product = products[index];

                              return ProductCard(
                                name: product.title,

                                price: product.price
                                    .toStringAsFixed(2),

                                image: product.thumbnail,

                                onTap: () => openProductDetails(
                                  product.id,
                                ),
                              );
                            },

                            childCount: products.length,
                          ),
                        );
                      },
                    ),
                  ),
            ],
          ),
        ),
      ),
    );
  }
}
