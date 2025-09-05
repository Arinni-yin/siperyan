import 'package:apk_pln/security/inputs.dart';
import 'package:apk_pln/widgets/navigations.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class Laporan extends StatefulWidget {
  const Laporan({super.key});

  @override
  State<Laporan> createState() => _LaporanState();
}

class _LaporanState extends State<Laporan> {
// Dummy data laporan
  final List<Map<String, String>> dummyData = [
    {
      "nama": "Ahmad",
      "tanggal": "12/08/2025",
      "kategori": "Administrasi",
    },
    {
      "nama": "Ahmad",
      "tanggal": "13/08/2025",
      "kategori": "Material",
    },
    {
      "nama": "Ahmad",
      "tanggal": "14/08/2025",
      "kategori": "Kendaraan Dinas",
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: (){
              Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=> const Navigations()));
          },
        ),
        title: Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
                  'Pelaporan',
                  style: GoogleFonts.montserrat(
                    textStyle: TextStyle(fontSize: 14, fontWeight: FontWeight.w600)
                  ),
                ),
        Padding(
          padding: const EdgeInsets.only(
              right: 3.0), // Adjust this value to move the icon to the right
          child: IconButton(
            icon: const Icon(
              Icons.add_box_rounded,
              color: Color.fromRGBO(12, 152, 246, 100),
              size: 30.0,
            ),
            onPressed: (){
              Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=> const InputSecurity()));}
          ),
        ),
      ]
      ),
      ),
      backgroundColor: Colors.grey[200],
      body: ListView.builder(
        padding: const EdgeInsets.all(12),
        itemCount: dummyData.length,
        itemBuilder: (context, index) {
          var laporan = dummyData[index];
          String nama = laporan["nama"] ?? "Tanpa Nama";
          String kategori = laporan["kategori"] ?? "-";
          String tanggal = laporan["tanggal"] ?? "-";

          return Container(
            margin: const EdgeInsets.only(bottom: 12),
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: Colors.yellow, width: 2),
              boxShadow: [
                BoxShadow(
                  color: Colors.black,
                  blurRadius: 4,
                  offset: const Offset(2, 2),
                )
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(nama,
                    style: GoogleFonts.montserrat(textStyle: TextStyle(fontWeight: FontWeight.bold, fontSize: 14))),
                const SizedBox(height: 4),
                Text(tanggal,
                    style: GoogleFonts.montserrat(textStyle: TextStyle(
                      color: Colors.black87
                    ))),
                const SizedBox(height: 6),
                Text("Kategori",
                    style: GoogleFonts.montserrat(textStyle: TextStyle(fontWeight: FontWeight.w500,
                        color: Colors.black54))),
                Text(
                  kategori,
                  style: GoogleFonts.montserrat(textStyle: TextStyle(
                    fontSize: 14, fontWeight: FontWeight.w600
                  )),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}