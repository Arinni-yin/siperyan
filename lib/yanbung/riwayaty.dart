import 'package:apk_pln/widgets/navigationy.dart';
import 'package:apk_pln/yanbung/inputy.dart';
import 'package:flutter/material.dart';

class Riwayat extends StatefulWidget {
  const Riwayat({super.key});

  @override
  State<Riwayat> createState() => _RiwayatState();
}

class _RiwayatState extends State<Riwayat> {
  // Dummy data laporan
  final List<Map<String, String>> dummyData = [
    {
      "tanggal": "12/08/2025",
      "lokasi": "Masuk/Gudang keramasan",
    },
    {
      "tanggal": "13/08/2025",
      "lokasi": "Keluar/Telang",
    },
    {
      "tanggal": "14/08/2025",
      "lokasi": "Keluar/Air Salek",
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: (){
              Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=> const Navigation()));
          },
        ),
        title: Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
                  'Pelaporan',
                  style: const TextStyle(
                      fontSize: 14, fontWeight: FontWeight.w600),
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
              Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=> const InputYanbung()));}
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
          String lokasi = laporan["lokasi"] ?? "-";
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
                Text(tanggal,
                    style: const TextStyle(color: Colors.black, fontWeight: FontWeight.bold)),
                const SizedBox(height: 6),
                const Text("Lokasi",
                    style: TextStyle(
                        fontWeight: FontWeight.w500,
                        color: Colors.black54)),
                Text(
                  lokasi,
                  style: const TextStyle(
                      fontSize: 14, fontWeight: FontWeight.w600),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
