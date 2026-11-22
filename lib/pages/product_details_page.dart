
import 'package:flutter/material.dart';
import 'package:easy_localization/easy_localization.dart';

class ProductDetailsPage extends StatelessWidget {
  final Map<String, String> product;

  const ProductDetailsPage({
    super.key,
    required this.product,
  });

  static const Color olive = Color(0xFF78866B);
  static const Color beige = Color(0xFFF7F3EC);
  static const Color dark = Color(0xFF3D3935);

  @override
  Widget build(BuildContext context) {
    final isDark =
        Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor:
      isDark ? const Color(0xFF20231F) : beige,

      appBar: AppBar(
        backgroundColor:
        isDark ? const Color(0xFF20231F) : beige,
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
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(22),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                height: 310,
                width: double.infinity,
                decoration: BoxDecoration(
                  color: isDark
                      ? const Color(0xFF30342E)
                      : Colors.white,
                  borderRadius: BorderRadius.circular(25),
                ),
                clipBehavior: Clip.antiAlias,
                child: Image.asset(
                  product['image'] ?? '',
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) {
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
                padding: const EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 8,
                ),
                decoration: BoxDecoration(
                  color: olive.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  product['category'] ?? '',
                  style: const TextStyle(
                    color: olive,
                    fontWeight: FontWeight.w600,
                    fontSize: 13,
                  ),
                ),
              ),

              const SizedBox(height: 20),

              Text(
                product['name'] ?? '',
                style: TextStyle(
                  fontSize: 29,
                  fontWeight: FontWeight.bold,
                  color: isDark ? Colors.white : dark,
                ),
              ),

              const SizedBox(height: 15),

              Text(
                '${product['price'] ?? '0.00'} LYD',
                style: const TextStyle(
                  fontSize: 25,
                  fontWeight: FontWeight.bold,
                  color: olive,
                ),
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
                  color: isDark ? Colors.white : dark,
                ),
              ),

              const SizedBox(height: 14),

              Text(
                product['description'] ?? '',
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
                  onPressed: () => Navigator.pop(context),
                  icon: const Icon(Icons.arrow_back_rounded),
                  label: Text('back_to_shop'.tr()),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: olive,
                    side: const BorderSide(
                      color: olive,
                      width: 1.5,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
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
}
