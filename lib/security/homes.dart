import 'package:apk_pln/widgets/views.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:intl/date_symbol_data_local.dart'; 

class Homes extends StatefulWidget {
  const Homes({super.key});

  @override
  State<Homes> createState() => _HomesState();
}

class _HomesState extends State<Homes> {
  // Dummy data laporan
  int laporanHariIni = 1;
  int laporanMingguIni = 3;
  int laporanBulanIni = 3;
  int laporanSemua = 3;

  String tanggal = "";

@override
  void initState() {
    super.initState();
    // inisialisasi locale ID
    initializeDateFormatting('id_ID', null).then((_) {
      setState(() {
        tanggal = DateFormat("EEEE, dd MMMM yyyy", "id_ID").format(DateTime.now());
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            //konten header
            Row(
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      padding: const EdgeInsets.only(top: 50, left: 20),
                      child: textView(
                          EdgeInsets.zero,
                          'User! Selamat Datang di',
                          TextAlign.left,
                          Colors.black,
                          FontWeight.normal,
                          15.0,
                          ),
                    ),
                    Container(
                      padding: const EdgeInsets.only(top: 5, left: 20),
                      child: textView(
                          EdgeInsets.zero,
                          'SIPERYAN',
                          TextAlign.left,
                          const Color.fromRGBO(12, 152, 246, 1),
                          FontWeight.bold,
                          15.0,
                          ),
                    ),
                  ],
                ),
              ],
            ),

            //konten slider
            Container(
              margin: const EdgeInsets.only(top: 20),
              padding: const EdgeInsets.symmetric(horizontal: 10),
              width: MediaQuery.of(context).size.width * 0.9,
              height: MediaQuery.of(context).size.height * 0.35,
              child: ClipRRect(
                borderRadius: BorderRadius.circular(5),
                child: Image.asset(
                  'assets/pln.jpg', 
                  fit: BoxFit.cover,
                ),
              ),
            ),
            SizedBox(height: 15,),
            //tanggal
            const SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.calendar_today, size: 18, color: Colors.black54),
                const SizedBox(width: 6),
                Text(
                  tanggal.isNotEmpty ? tanggal : "Memuat...",
                  style: GoogleFonts.montserrat(textStyle: TextStyle(fontSize: 14, fontWeight: FontWeight.w500)),
                ),
              ],
            ),

            //dashboard
            Container(
              margin: const EdgeInsets.only(top: 20),
              padding: const EdgeInsets.symmetric(horizontal: 10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  textView(
                    EdgeInsets.zero,
                    'Report Pelaporan',
                    TextAlign.left,
                    Colors.black,
                    FontWeight.bold,
                    15.0
                  ),
                ],
              ),
            ),
            SizedBox(height: 20,),
            // konten dashboard 
            GridView(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            padding: const EdgeInsets.symmetric(horizontal: 40),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 40,
              mainAxisSpacing: 40,
              childAspectRatio: 1, 
            ),
            children: [
              buildCard("Jumlah laporan hari ini", laporanHariIni),
              buildCard("Jumlah laporan minggu ini", laporanMingguIni),
              buildCard("Jumlah laporan bulan ini", laporanBulanIni),
              buildCard("Jumlah seluruh laporan", laporanSemua),
            ],
          )
          ],
        ),
      ),
    );
  }
}