import 'package:apk_pln/login.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class ProfileYanbung extends StatefulWidget {
  const ProfileYanbung({super.key});

  @override
  State<ProfileYanbung> createState() => _ProfileYanbungState();
}

class _ProfileYanbungState extends State<ProfileYanbung> {
  //dummy data
  String nama = "Ahmad";
  String jabatan = "Yanbung";
  String unit = "ULP Mariana";
  String telp = "0812-3456-7890";
  String email = "ahmad123@gmail.com";

    // simpan bahasa yang dipilih
  String bahasa = "Indonesia"; // default Indonesia
@override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 247, 246, 246),
      body: Column(
        children: [
          // bagian header profile
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(vertical: 20),
            decoration: const BoxDecoration(
              color: Color.fromARGB(255, 207, 204, 204),
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(25),
                bottomRight: Radius.circular(25),
              ),
            ),
            child: Column(
              children: [
                const CircleAvatar(
                  radius: 40,
                  backgroundColor: Colors.white,
                  child: Icon(
                    Icons.person,
                    size: 50,
                    color: Colors.grey,
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  nama,
                  style: GoogleFonts.montserrat(
                    textStyle: const TextStyle(
                      color: Colors.black,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                Text(
                  jabatan,
                  style: GoogleFonts.montserrat(
                    textStyle: const TextStyle(
                      color: Colors.black,
                      fontSize: 14,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),

          // Bagian Detail Profile
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(16),
              children: [
                _buildProfileItem(Icons.business, unit),
                _buildProfileItem(Icons.phone, telp),
                _buildProfileItem(Icons.email, email),
                _buildProfileItem(
                  Icons.language,
                  "Bahasa: $bahasa", // tampilkan bahasa terpilih
                  trailing: const Icon(
                    Icons.arrow_forward_ios,
                    size: 16,
                    color: Colors.black,
                  ),
                  onTap: () {
                    _showLanguageDialog(context);
                  },
                ),
                _buildProfileItem(
                  Icons.logout,
                  "Keluar",
                  fontWeight: FontWeight.bold,
                  textColor: const Color.fromRGBO(212, 17, 13, 100),
                  iconColor: const Color.fromRGBO(212, 17, 13, 100),
                  bgColor: const Color.fromRGBO(255, 242, 30, 42),
                  onTap: () {
                    _showLogoutDialog(context);
                  },
                ),
              ],
            ),
          )
        ],
      ),
    );
  }

  // Widget untuk item profile
  Widget _buildProfileItem(
    IconData icon,
    String text, {
    Widget? trailing,
    FontWeight? fontWeight,
    Color? textColor,
    Color? iconColor,
    Color? bgColor,
    VoidCallback? onTap,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: bgColor ?? Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.3),
            blurRadius: 4,
            offset: const Offset(2, 2),
          ),
        ],
      ),
      child: ListTile(
        leading: Icon(icon, color: iconColor ?? Colors.blue),
        title: Text(
          text,
          style: TextStyle(
            fontSize: 15,
            color: textColor ?? Colors.black,
            fontWeight: fontWeight ?? FontWeight.w500,
          ),
        ),
        trailing: trailing,
        onTap: onTap,
      ),
    );
  }

  // ✅ Dialog konfirmasi logout
  void _showLogoutDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("Konfirmasi"),
        content: const Text("Apakah Anda yakin ingin keluar?"),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context); // tutup dialog
            },
            child: const Text("Batal"),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(builder: (context) => const Login()),
                (route) => false,
              );
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color.fromRGBO(212, 17, 13, 100),
            ),
            child: const Text("Keluar"),
          ),
        ],
      ),
    );
  }

  // ✅ Dialog pengaturan bahasa
  void _showLanguageDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("Pilih Bahasa"),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: const Icon(Icons.flag, color: Colors.red),
              title: const Text("Bahasa Indonesia"),
              onTap: () {
                setState(() {
                  bahasa = "Indonesia";
                });
                Navigator.pop(context);
              },
            ),
            ListTile(
              leading: const Icon(Icons.flag, color: Colors.blue),
              title: const Text("English"),
              onTap: () {
                setState(() {
                  bahasa = "English";
                });
                Navigator.pop(context);
              },
            ),
          ],
        ),
      ),
    );
  }
}
