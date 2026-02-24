import 'package:flutter/material.dart';
import 'register.dart';

class LogInPage extends StatefulWidget {
  const LogInPage({super.key});

  @override
  State<LogInPage> createState() => _LogInPageState();
}

class _LogInPageState extends State<LogInPage> {
  final TextEditingController _usernameController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  bool _obscurePassword = true;

  @override
  void dispose() {
    _usernameController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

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
                const SizedBox(height: 5),

                // Logo / Üst boşluk alanı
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

                // KULLANICI ADI Label
                const Text(
                  'KULLANICI ADI',
                  style: TextStyle(
                    fontFamily: 'Junge',
                    fontSize: 13,
                    fontWeight: FontWeight.w900,
                    color: Color(0xFF2D3142),
                    letterSpacing: 1.2,
                  ),
                ),
                const SizedBox(height: 8),

                // Kullanıcı adı TextField
                TextField(
                  controller: _usernameController,
                  style: const TextStyle(
                    fontFamily: 'Junge',
                    fontSize: 15,
                    color: Color(0xFF2D3142),
                    fontWeight: FontWeight.w900,
                  ),
                  decoration: InputDecoration(
                    hintText: 'Kullanici Adinizi Giriniz',
                    hintStyle: const TextStyle(
                      fontFamily: 'Junge',
                      fontSize: 15,
                      color: Color(0xFFB0B7C3),
                      fontWeight: FontWeight.w900,
                    ),
                    prefixIcon: const Icon(
                      Icons.person_outline,
                      color: Color(0xFFB0B7C3),
                      size: 22,
                    ),
                    filled: true,
                    fillColor: Colors.white,
                    contentPadding: const EdgeInsets.symmetric(
                      vertical: 18,
                      horizontal: 16,
                    ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(30),
                      borderSide: BorderSide.none,
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(30),
                      borderSide: const BorderSide(
                        color: Color(0xFFE4E9F0),
                        width: 1,
                      ),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(30),
                      borderSide: const BorderSide(
                        color: Color(0xFF2D3142),
                        width: 1.5,
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 24),

                // SIFRE Label
                const Text(
                  'SIFRE',
                  style: TextStyle(
                    fontFamily: 'Junge',
                    fontSize: 13,
                    fontWeight: FontWeight.w900,
                    color: Color(0xFF2D3142),
                    letterSpacing: 1.2,
                  ),
                ),
                const SizedBox(height: 8),

                // Şifre TextField
                TextField(
                  controller: _passwordController,
                  obscureText: _obscurePassword,
                  style: const TextStyle(
                    fontFamily: 'Junge',
                    fontSize: 15,
                    color: Color(0xFF2D3142),
                    fontWeight: FontWeight.w900,
                  ),
                  decoration: InputDecoration(
                    hintText: '••••••••',
                    hintStyle: const TextStyle(
                      fontFamily: 'Junge',
                      fontSize: 15,
                      color: Color(0xFFB0B7C3),
                      fontWeight: FontWeight.w900,
                    ),
                    prefixIcon: const Icon(
                      Icons.lock_outline,
                      color: Color(0xFFB0B7C3),
                      size: 22,
                    ),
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
                    filled: true,
                    fillColor: Colors.white,
                    contentPadding: const EdgeInsets.symmetric(
                      vertical: 18,
                      horizontal: 16,
                    ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(30),
                      borderSide: BorderSide.none,
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(30),
                      borderSide: const BorderSide(
                        color: Color(0xFFE4E9F0),
                        width: 1,
                      ),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(30),
                      borderSide: const BorderSide(
                        color: Color(0xFF2D3142),
                        width: 1.5,
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 10),

                // Şifremi Unuttum
                Align(
                  alignment: Alignment.centerRight,
                  child: TextButton(
                    onPressed: () {
                      // Şifremi unuttum aksiyonu
                    },
                    style: TextButton.styleFrom(
                      padding: EdgeInsets.zero,
                      minimumSize: Size.zero,
                      tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                    ),
                    child: const Text(
                      'Sifremi Unuttum',
                      style: TextStyle(
                        fontFamily: 'Junge',
                        fontSize: 13,
                        color: Color(0xFF2D3142),
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 24),

                // Giriş Yap Butonu
                SizedBox(
                  width: double.infinity,
                  height: 56,
                  child: ElevatedButton(
                    onPressed: () {
                      // Giriş yap aksiyonu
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
                      'Giris Yap',
                      style: TextStyle(
                        fontFamily: 'Junge',
                        fontSize: 17,
                        fontWeight: FontWeight.w900,
                        letterSpacing: 0.5,
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 40),

                // Hesabın yok mu? Kayıt Ol
                Center(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Text(
                        'Hesabin yok mu ?  ',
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
                              builder: (context) => const RegisterPage(),
                            ),
                          );
                        },
                        child: const Text(
                          'Kayit Ol',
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
