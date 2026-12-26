
import 'package:flutter/material.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:provider/provider.dart';

import '../providers/product_provider.dart';

class ProductDetailsPage extends StatefulWidget {
  final int productId;

  const ProductDetailsPage({
    super.key,
    required this.productId,
  });

  @override
  State<ProductDetailsPage> createState() =>
      _ProductDetailsPageState();
}

class _ProductDetailsPageState
    extends State<ProductDetailsPage> {
  static const Color olive = Color(0xFF78866B);
  static const Color beige = Color(0xFFF7F3EC);
  static const Color dark = Color(0xFF3D3935);

  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;

      context.read<ProductProvider>()
          .fetchProductDetails(widget.productId);
    });
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<ProductProvider>();
    final product = provider.selectedProduct;

    final isDark =
        Theme.of(context).brightness == Brightness.dark;

    final ar = context.locale.languageCode == 'ar';

    final background =
    isDark ? const Color(0xFF20231F) : beige;

    return Scaffold(
      backgroundColor: background,

      appBar: AppBar(
        backgroundColor: background,
        elevation: 0,
        title: Text(
          'product_details'.tr(),
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w600,
          ),
        ),
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_rounded),
          onPressed: () => Navigator.pop(context),
        ),
      ),

      body: SafeArea(
        child: provider.isDetailsLoading
            ? const Center(
          child: CircularProgressIndicator(
            color: olive,
          ),
        )
            : provider.detailsError != null
            ? Center(
          child: Padding(
            padding: const EdgeInsets.all(25),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(
                  Icons.wifi_off_rounded,
                  size: 55,
                  color: olive,
                ),

                const SizedBox(height: 16),

                Text(
                  ar
                      ? 'تعذر تحميل تفاصيل المنتج'
                      : 'Unable to load product details',
                  textAlign: TextAlign.center,
                ),

                const SizedBox(height: 15),

                OutlinedButton(
                  onPressed: () {
                    provider.fetchProductDetails(
                      widget.productId,
                    );
                  },
                  child: Text(
                    ar ? 'إعادة المحاولة' : 'Retry',
                  ),
                ),
              ],
            ),
          ),
        )
            : product == null ||
            product.id != widget.productId
            ? const Center(
          child: CircularProgressIndicator(
            color: olive,
          ),
        )
            : SingleChildScrollView(
          padding: const EdgeInsets.all(22),

          child: Column(
            crossAxisAlignment:
            CrossAxisAlignment.start,
            children: [
              Container(
                height: 310,
                width: double.infinity,

                decoration: BoxDecoration(
                  color: isDark
                      ? const Color(0xFF30342E)
                      : Colors.white,
                  borderRadius:
                  BorderRadius.circular(25),
                ),

                clipBehavior: Clip.antiAlias,

                child: Image.network(
                  product.images.isNotEmpty
                      ? product.images.first
                      : product.thumbnail,

                  fit: BoxFit.contain,

                  loadingBuilder:
                      (context, child, progress) {
                    if (progress == null) {
                      return child;
                    }

                    return const Center(
                      child:
                      CircularProgressIndicator(
                        color: olive,
                      ),
                    );
                  },

                  errorBuilder:
                      (context, error, stackTrace) {
                    return const Icon(
                      Icons.home_outlined,
                      size: 95,
                      color: olive,
                    );
                  },
                ),
              ),

              const SizedBox(height: 30),

              Container(
                padding:
                const EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 8,
                ),

                decoration: BoxDecoration(
                  color: olive.withValues(
                    alpha: 0.12,
                  ),
                  borderRadius:
                  BorderRadius.circular(20),
                ),

                child: Text(
                  categoryName(
                    product.category,
                    ar,
                  ),
                  style: const TextStyle(
                    color: olive,
                    fontWeight: FontWeight.w600,
                    fontSize: 13,
                  ),
                ),
              ),

              const SizedBox(height: 20),

              Text(
                product.title,
                style: TextStyle(
                  fontSize: 29,
                  fontWeight: FontWeight.bold,
                  color: isDark
                      ? Colors.white
                      : dark,
                ),
              ),

              const SizedBox(height: 15),

              Text(
                '${product.price.toStringAsFixed(2)} USD',
                style: const TextStyle(
                  fontSize: 25,
                  fontWeight: FontWeight.bold,
                  color: olive,
                ),
              ),

              const SizedBox(height: 20),

              Row(
                children: [
                  const Icon(
                    Icons.star_rounded,
                    color: Colors.amber,
                  ),

                  const SizedBox(width: 6),

                  Text(
                    '${product.rating} / 5',
                    style: const TextStyle(
                      fontWeight: FontWeight.w600,
                    ),
                  ),

                  const Spacer(),

                  Flexible(
                    child: Text(
                      product.stock > 0
                          ? ar
                          ? 'متوفر: ${product.stock}'
                          : 'In stock: ${product.stock}'
                          : ar
                          ? 'غير متوفر'
                          : 'Out of stock',

                      style: TextStyle(
                        color: product.stock > 0
                            ? olive
                            : Colors.red,
                        fontWeight:
                        FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 25),

              Divider(
                color: isDark
                    ? Colors.white24
                    : const Color(0xFFE3DED5),
              ),

              const SizedBox(height: 25),

              Text(
                'description'.tr(),
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: isDark
                      ? Colors.white
                      : dark,
                ),
              ),

              const SizedBox(height: 14),

              Text(
                product.description,
                style: TextStyle(
                  fontSize: 16,
                  height: 1.7,
                  color: isDark
                      ? Colors.white70
                      : const Color(0xFF80776E),
                ),
              ),

              const SizedBox(height: 40),

              SizedBox(
                width: double.infinity,
                height: 55,

                child: OutlinedButton.icon(
                  onPressed: () =>
                      Navigator.pop(context),

                  icon: const Icon(
                    Icons.arrow_back_rounded,
                  ),

                  label: Text(
                    'back_to_shop'.tr(),
                  ),

                  style: OutlinedButton.styleFrom(
                    foregroundColor: olive,
                    side: const BorderSide(
                      color: olive,
                      width: 1.5,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius:
                      BorderRadius.circular(16),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  String categoryName(String category, bool ar) {
    switch (category) {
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
}
