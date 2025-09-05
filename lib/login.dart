import 'package:apk_pln/widgets/navigations.dart';
import 'package:apk_pln/widgets/navigationy.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:shared_preferences/shared_preferences.dart';

class Login extends StatefulWidget {
  const Login({super.key});

  @override
  State<Login> createState() => _LoginState();
}

class _LoginState extends State<Login> {
  String selectedRole = "Security"; // default role
  final TextEditingController usernameController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  /// Fungsi utama login
  Future<void> _loginUser() async {
    String username = usernameController.text.trim();
    String password = passwordController.text.trim();

    if (username.isEmpty || password.isEmpty) {
      _showMessage("Username dan Password harus diisi");
      return;
    }

    try {
      // Cek user di Firestore
      final query = await FirebaseFirestore.instance
          .collection('users')
          .where('username', isEqualTo: username)
          .where('password', isEqualTo: password)
          .limit(1)
          .get();

      if (query.docs.isNotEmpty) {
        final userDoc = query.docs.first;
        final userData = userDoc.data();
        final role = userData['role'];
        final userId = userDoc.id; // ambil ID dokumen

        // Simpan ke SharedPreferences
        final prefs = await SharedPreferences.getInstance();
        await prefs.setString('userId', userId);
        await prefs.setString('role', role);

        // Arahkan sesuai role
        if (role == "yanbung") {
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (context) => const Navigation()),
          );
        } else if (role == "security") {
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (context) => const Navigations()),
          );
        }

        _showMessage("Login berhasil sebagai $role", success: true);
      } else {
        _showMessage("Username atau password salah");
      }
    } catch (e) {
      _showMessage("Error: $e");
    }
  }

  /// Fungsi untuk menampilkan snackbar
  void _showMessage(String msg, {bool success = false}) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          msg,
          style: GoogleFonts.montserrat(
            textStyle: TextStyle(
              fontSize: 16,
              color: success ? Colors.black : Colors.white,
            ),
          ),
        ),
        backgroundColor:
            success ? const Color.fromRGBO(255, 242, 30, 1.0) : Colors.red,
        behavior: SnackBarBehavior.floating,
        duration: const Duration(seconds: 2),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: Container(
          margin: const EdgeInsets.all(16),
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(24),
          ),
          width: 350,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // logo
              SizedBox(
                height: 80,
                child: Image.asset('assets/logo.png', width: 65, height: 65),
              ),
              const SizedBox(height: 12),
              Text(
                "SIPERYAN",
                style: GoogleFonts.montserrat(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: const Color.fromRGBO(12, 152, 246, 1.0),
                ),
              ),
              const SizedBox(height: 4),
              Text(
                "Silahkan masuk untuk membuat\nlaporan kamu!",
                textAlign: TextAlign.center,
                style: GoogleFonts.montserrat(fontSize: 15),
              ),
              const SizedBox(height: 16),

              // Toggle Security / Yanbung
              _buildRoleToggle(),
              const SizedBox(height: 16),

              // Username Input
              _buildTextField(usernameController, "Username", false),
              const SizedBox(height: 16),

              // Password Input
              _buildTextField(passwordController, "Password", true),
              const SizedBox(height: 20),

              // Tombol Masuk
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: _loginUser,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color.fromRGBO(255, 242, 30, 1.0),
                    foregroundColor: Colors.black,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: Text(
                    "Masuk",
                    style: GoogleFonts.montserrat(fontSize: 20),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// Widget untuk textfield
  Widget _buildTextField(TextEditingController controller, String label, bool isPassword) {
    return TextField(
      controller: controller,
      obscureText: isPassword,
      decoration: InputDecoration(
        labelText: label,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        enabledBorder: OutlineInputBorder(
          borderSide: const BorderSide(
            color: Color.fromRGBO(255, 242, 30, 1.0),
            width: 2,
          ),
          borderRadius: BorderRadius.circular(12),
        ),
        focusedBorder: OutlineInputBorder(
          borderSide: const BorderSide(
            color: Color.fromRGBO(12, 152, 246, 1.0),
            width: 2,
          ),
          borderRadius: BorderRadius.circular(12),
        ),
      ),
    );
  }

  /// Widget toggle role
  Widget _buildRoleToggle() {
    return Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        border: Border.all(
          color: const Color.fromRGBO(255, 242, 30, 1.0),
          width: 2,
        ),
        borderRadius: BorderRadius.circular(24),
      ),
      child: Row(
        children: [
          _buildRoleOption("Security"),
          _buildRoleOption("Yanbung"),
        ],
      ),
    );
  }

  /// Widget untuk pilihan role
  Widget _buildRoleOption(String role) {
    final isSelected = selectedRole == role;
    return Expanded(
      child: GestureDetector(
        onTap: () {
          setState(() {
            selectedRole = role;
          });
        },
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 8),
          decoration: BoxDecoration(
            color: isSelected
                ? const Color.fromRGBO(12, 152, 246, 1.0)
                : Colors.transparent,
            borderRadius: BorderRadius.circular(20),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.person,
                  color: Color.fromRGBO(255, 242, 30, 1.0)),
              const SizedBox(width: 4),
              Text(
                role,
                style: GoogleFonts.montserrat(
                  color: isSelected ? Colors.white : Colors.black,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
