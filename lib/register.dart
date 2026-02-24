import 'package:flutter/material.dart';
import 'log_in.dart';

class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _usernameController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _confirmPasswordController =
      TextEditingController();
  bool _obscurePassword = true;
  bool _obscureConfirmPassword = true;

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _usernameController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  InputDecoration _buildInputDecoration({
    required String hintText,
    required IconData prefixIcon,
    Widget? suffixIcon,
  }) {
    return InputDecoration(
      hintText: hintText,
      hintStyle: const TextStyle(
        fontFamily: 'Junge',
        fontSize: 15,
        color: Color(0xFFB0B7C3),
        fontWeight: FontWeight.w900,
      ),
      prefixIcon: Icon(prefixIcon, color: const Color(0xFFB0B7C3), size: 22),
      suffixIcon: suffixIcon,
      filled: true,
      fillColor: Colors.white,
      contentPadding: const EdgeInsets.symmetric(vertical: 18, horizontal: 16),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(30),
        borderSide: BorderSide.none,
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(30),
        borderSide: const BorderSide(color: Color(0xFFE4E9F0), width: 1),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(30),
        borderSide: const BorderSide(color: Color(0xFF2D3142), width: 1.5),
      ),
    );
  }

  TextStyle get _inputTextStyle => const TextStyle(
    fontFamily: 'Junge',
    fontSize: 15,
    color: Color(0xFF2D3142),
    fontWeight: FontWeight.w900,
  );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF0F4F8),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 28.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 20),

                // Logo
                Center(
                  child: Image.asset(
                    'assets/images/Zenith (1).png',
                    height: 250,
                    fit: BoxFit.fill,
                  ),
                ),
                Transform.translate(
                  offset: const Offset(0, -45),
                  child: const Center(
                    child: Text(
                      'ZENITH',
                      style: TextStyle(
                        fontFamily: 'Junge',
                        fontSize: 22,
                        fontWeight: FontWeight.w900,
                        color: Color(0xFF2D3142),
                        letterSpacing: 2.0,
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 5),

                // Ad Soyad
                TextField(
                  controller: _nameController,
                  style: _inputTextStyle,
                  decoration: _buildInputDecoration(
                    hintText: 'Ad Soyad',
                    prefixIcon: Icons.person_outline,
                  ),
                ),

                const SizedBox(height: 16),

                // E-posta
                TextField(
                  controller: _emailController,
                  keyboardType: TextInputType.emailAddress,
                  style: _inputTextStyle,
                  decoration: _buildInputDecoration(
                    hintText: 'E-posta',
                    prefixIcon: Icons.email_outlined,
                  ),
                ),

                const SizedBox(height: 16),

                // Kullanici Adi
                TextField(
                  controller: _usernameController,
                  style: _inputTextStyle,
                  decoration: _buildInputDecoration(
                    hintText: 'Kullanici Adi',
                    prefixIcon: Icons.badge_outlined,
                  ),
                ),

                const SizedBox(height: 16),

                // Sifre
                TextField(
                  controller: _passwordController,
                  obscureText: _obscurePassword,
                  style: _inputTextStyle,
                  decoration: _buildInputDecoration(
                    hintText: 'Sifre',
                    prefixIcon: Icons.lock_outline,
                    suffixIcon: IconButton(
                      icon: Icon(
                        _obscurePassword
                            ? Icons.visibility_off_outlined
                            : Icons.visibility_outlined,
                        color: const Color(0xFFB0B7C3),
                        size: 22,
                      ),
                      onPressed: () {
                        setState(() {
                          _obscurePassword = !_obscurePassword;
                        });
                      },
                    ),
                  ),
                ),

                const SizedBox(height: 16),

                // Sifre Tekrar
                TextField(
                  controller: _confirmPasswordController,
                  obscureText: _obscureConfirmPassword,
                  style: _inputTextStyle,
                  decoration: _buildInputDecoration(
                    hintText: 'Sifre Tekrar',
                    prefixIcon: Icons.lock_reset_outlined,
                    suffixIcon: IconButton(
                      icon: Icon(
                        _obscureConfirmPassword
                            ? Icons.visibility_off_outlined
                            : Icons.visibility_outlined,
                        color: const Color(0xFFB0B7C3),
                        size: 22,
                      ),
                      onPressed: () {
                        setState(() {
                          _obscureConfirmPassword = !_obscureConfirmPassword;
                        });
                      },
                    ),
                  ),
                ),

                const SizedBox(height: 24),

                // Kayit Ol Butonu
                SizedBox(
                  width: double.infinity,
                  height: 56,
                  child: ElevatedButton(
                    onPressed: () {
                      // Kayıt ol aksiyonu
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF1E1E2C),
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30),
                      ),
                      elevation: 4,
                      shadowColor: const Color(
                        0xFF1E1E2C,
                      ).withValues(alpha: 0.4),
                    ),
                    child: const Text(
                      'Kayit Ol',
                      style: TextStyle(
                        fontFamily: 'Junge',
                        fontSize: 17,
                        fontWeight: FontWeight.w900,
                        letterSpacing: 0.5,
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 30),

                // Zaten hesabin var mi? Giris Yap
                Center(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Text(
                        'Zaten hesabin var mi?  ',
                        style: TextStyle(
                          fontFamily: 'Junge',
                          fontSize: 14,
                          color: Color(0xFF7B8794),
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                      GestureDetector(
                        onTap: () {
                          Navigator.pushReplacement(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const LogInPage(),
                            ),
                          );
                        },
                        child: const Text(
                          'Giris Yap',
                          style: TextStyle(
                            fontFamily: 'Junge',
                            fontSize: 14,
                            color: Color(0xFF2D3142),
                            fontWeight: FontWeight.w900,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 40),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
