
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class PasswordVisibilityProvider extends ChangeNotifier {
  bool _hidePassword = true;

  bool get hidePassword => _hidePassword;

  void togglePassword() {
    _hidePassword = !_hidePassword;
    notifyListeners();
  }
}

class AppTextField extends StatelessWidget {
  final String label;
  final String hint;
  final IconData icon;
  final TextEditingController? controller;
  final bool isPassword;
  final TextInputType keyboardType;

  const AppTextField({
    super.key,
    required this.label,
    required this.hint,
    required this.icon,
    this.controller,
    this.isPassword = false,
    this.keyboardType = TextInputType.text,
  });

  @override
  Widget build(BuildContext context) {
    final isDark =
        Theme.of(context).brightness == Brightness.dark;

    return ChangeNotifierProvider(
      create: (_) => PasswordVisibilityProvider(),

      child: Consumer<PasswordVisibilityProvider>(
        builder: (context, visibility, child) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: isDark
                      ? Colors.white
                      : const Color(0xFF3D3935),
                ),
              ),

              const SizedBox(height: 9),

              TextField(
                controller: controller,
                keyboardType: keyboardType,

                obscureText:
                isPassword && visibility.hidePassword,

                decoration: InputDecoration(
                  hintText: hint,

                  prefixIcon: Icon(
                    icon,
                    color: const Color(0xFF78866B),
                  ),

                  suffixIcon: isPassword
                      ? IconButton(
                    icon: Icon(
                      visibility.hidePassword
                          ? Icons.visibility_off_outlined
                          : Icons.visibility_outlined,
                    ),

                    onPressed: visibility.togglePassword,
                  )
                      : null,

                  filled: true,

                  fillColor: isDark
                      ? const Color(0xFF30342E)
                      : Colors.white,

                  contentPadding:
                  const EdgeInsets.symmetric(
                    horizontal: 18,
                    vertical: 18,
                  ),

                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(16),
                    borderSide: BorderSide.none,
                  ),

                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(16),

                    borderSide: BorderSide(
                      color: isDark
                          ? Colors.white12
                          : const Color(0xFFE8E3DA),
                    ),
                  ),

                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(16),

                    borderSide: const BorderSide(
                      color: Color(0xFF78866B),
                      width: 1.8,
                    ),
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
