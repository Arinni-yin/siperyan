import 'package:apk_pln/login.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:shared_preferences/shared_preferences.dart';

class Profiles extends StatefulWidget {
  const Profiles({super.key});

  @override
  State<Profiles> createState() => _ProfilesState();
}

class _ProfilesState extends State<Profiles> {
  String nama = "";
  String jabatan = "";
  String unit = "";
  String telp = "";
  String email = "";
  String bahasa = "Indonesia";

  @override
  void initState() {
    super.initState();
    _loadUserData();
  }

  Future<void> _loadUserData() async {
    final prefs = await SharedPreferences.getInstance();
    final userId = prefs.getString('userId'); // ambil id user yang login

    if (userId != null) {
      final doc =
          await FirebaseFirestore.instance.collection('users').doc(userId).get();

      if (doc.exists) {
        setState(() {
          nama = doc['username'] ?? "";
          jabatan = doc['role'] ?? "";
          unit = doc['unit'] ?? "";
          telp = doc['telp'] ?? "";
          email = doc['email'] ?? "";
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 247, 246, 246),
      body: Column(
        children: [
          // Header Profile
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
                  child: Icon(Icons.person, size: 50, color: Colors.grey),
                ),
                const SizedBox(height: 10),
                Text(
                  nama.isNotEmpty ? nama : "Loading...",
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

          // Detail Profile
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(16),
              children: [
                _buildProfileItem(Icons.business, unit),
                _buildProfileItem(Icons.phone, telp),
                _buildProfileItem(Icons.email, email),
                _buildProfileItem(
                  Icons.language,
                  "Bahasa: $bahasa",
                  trailing: const Icon(Icons.arrow_forward_ios, size: 16, color: Colors.black),
                  onTap: () => _showLanguageDialog(context),
                ),
                _buildProfileItem(
                  Icons.logout,
                  "Keluar",
                  fontWeight: FontWeight.bold,
                  textColor: const Color.fromRGBO(212, 17, 13, 100),
                  iconColor: const Color.fromRGBO(212, 17, 13, 100),
                  bgColor: const Color.fromRGBO(255, 242, 30, 42),
                  onTap: () async {
                    final prefs = await SharedPreferences.getInstance();
                    await prefs.clear(); // hapus data login
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(builder: (_) => const Login()),
                    );
                  },
                ),
              ],
            ),
          )
        ],
      ),
    );
  }

  Widget _buildProfileItem(IconData icon, String text,
      {Widget? trailing,
      FontWeight? fontWeight,
      Color? textColor,
      Color? iconColor,
      Color? bgColor,
      VoidCallback? onTap}) {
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
          text.isNotEmpty ? text : "-",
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
                setState(() => bahasa = "Indonesia");
                Navigator.pop(context);
              },
            ),
            ListTile(
              leading: const Icon(Icons.flag, color: Colors.blue),
              title: const Text("English"),
              onTap: () {
                setState(() => bahasa = "English");
                Navigator.pop(context);
              },
            ),
          ],
        ),
      ),
    );
  }
}
