import 'package:apk_pln/yanbung/riwayaty.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class InputYanbung extends StatefulWidget {
  const InputYanbung({super.key});

  @override
  State<InputYanbung> createState() => _InputYanbungState();
}

class _InputYanbungState extends State<InputYanbung> {
DateTime? selectedDate;
  String? selectedLokasi;
  String? selectedDeskripsi;
  String? selectedPengirim;
  DateTime? selectedWaktu;

  final TextEditingController kendaraanController = TextEditingController();
  final TextEditingController jumlahController = TextEditingController();
  final TextEditingController pengirimLainController = TextEditingController();

  final List<String> lokasiList = ["Masuk/Gudang Keramasan", "Masuk/Gudang UP3", "Keluar/Air Salek", "Keluar/Air Sugihan", "Keluar/Cinta Manis", "Keluar/Makarti", "Keluar/Muara Sugihan", "Keluar/Sumber Makmur", "Keluar/Sungsang", "Keluar/Telang"];
  final List<String> deskripsiList = ["CCO", "KWH", "Segel", "SR", "TR"];
  final List<String> pengirimList = ["PT.AG+", "PT.CIA", "Lainnya"];

  void _pickTanggal() async {
    DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2020),
      lastDate: DateTime(2030),
    );
    if (picked != null) {
      setState(() {
        selectedDate = picked;
      });
    }
  }

  void _pickWaktu() async {
    DateTime now = DateTime.now();
    DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: now,
      firstDate: DateTime(2020),
      lastDate: DateTime(3000),
    );

    if (pickedDate != null) {
      TimeOfDay? pickedTime = await showTimePicker(
        // ignore: use_build_context_synchronously
        context: context,
        initialTime: TimeOfDay.now(),
      );

      if (pickedTime != null) {
        setState(() {
          selectedWaktu = DateTime(
            pickedDate.year,
            pickedDate.month,
            pickedDate.day,
            pickedTime.hour,
            pickedTime.minute,
          );
        });
      }
    }
  }

  void _submit() {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text("Laporan berhasil dikirim", style: GoogleFonts.montserrat(),)),
    );
  }
  

@override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: (){
              Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=> const Riwayat()));
          },
        ),
        title: const Text("Input Laporan"),
        titleTextStyle: GoogleFonts.montserrat(color: Colors.black, fontSize: 14, fontWeight: FontWeight.w600),
        backgroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Tanggal
            TextFormField(
              readOnly: true,
              decoration: InputDecoration(
                labelText: "Tanggal",
                labelStyle: GoogleFonts.montserrat(),
                suffixIcon: IconButton(
                  icon: const Icon(Icons.calendar_today, color: Color.fromRGBO(12, 152, 246, 100)),
                  onPressed: _pickTanggal,
                ),
                enabledBorder: OutlineInputBorder(
      borderSide: const BorderSide(
          color: Color.fromRGBO(255, 242, 30, 100), width: 2),
      borderRadius: BorderRadius.circular(12),
    ),
    focusedBorder: OutlineInputBorder(
      borderSide: const BorderSide(
          color: Color.fromRGBO(12, 152, 246, 100), width: 2),
      borderRadius: BorderRadius.circular(12),
    ),
              ),
              controller: TextEditingController(
                text: selectedDate == null
                    ? ""
                    : "${selectedDate!.day}/${selectedDate!.month}/${selectedDate!.year}",
              ),
            ),
            const SizedBox(height: 16),

            // Lokasi
            DropdownButtonFormField<String>(
              decoration: InputDecoration(
                labelText: "Lokasi",
                labelStyle: GoogleFonts.montserrat(),
                enabledBorder: OutlineInputBorder(
      borderSide: const BorderSide(
          color: Color.fromRGBO(255, 242, 30, 100), width: 2),
      borderRadius: BorderRadius.circular(12),
    ),
    focusedBorder: OutlineInputBorder(
      borderSide: const BorderSide(
          color: Color.fromRGBO(12, 152, 246, 100), width: 2),
      borderRadius: BorderRadius.circular(12),
    ),
              ),
              value: selectedLokasi,
              items: lokasiList
                  .map((e) => DropdownMenuItem(value: e, child: Text(e)))
                  .toList(),
              onChanged: (val) => setState(() => selectedLokasi = val),
            ),
            const SizedBox(height: 16),

            // Deskripsi
            DropdownButtonFormField<String>(
              decoration: InputDecoration(
                labelText: "Deskripsi",
                labelStyle: GoogleFonts.montserrat(),
              enabledBorder: OutlineInputBorder(
                borderSide: const BorderSide(
                  color: Color.fromRGBO(255, 242, 30, 100), width: 2),
                  borderRadius: BorderRadius.circular(12),
              ),
              focusedBorder: OutlineInputBorder(
                borderSide: const BorderSide(
                  color: Color.fromRGBO(12, 152, 246, 100), width: 2),
                  borderRadius: BorderRadius.circular(12),
              ),
              ),
              value: selectedDeskripsi,
              items: deskripsiList
                  .map((e) => DropdownMenuItem(value: e, child: Text(e)))
                  .toList(),
              onChanged: (val) {
                setState(() {
                  selectedDeskripsi = val;
                  jumlahController.clear();
                });
              },
            ),
            const SizedBox(height: 12),

            // Jika butuh jumlah
            if (selectedDeskripsi == "CCO" || selectedDeskripsi == "MCB" || selectedDeskripsi == "KWH" || selectedDeskripsi == "Segel" || selectedDeskripsi == "SR" || selectedDeskripsi == "TR")
              TextFormField(
                controller: jumlahController,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  labelText: selectedDeskripsi == "CCO" "MCB" "KWH" "Segel" "SR" "TR"
                      ? "Jumlah"
                      : "Jumlah",
                      labelStyle: GoogleFonts.montserrat(),
                  enabledBorder: OutlineInputBorder(
      borderSide: const BorderSide(
          color: Color.fromRGBO(255, 242, 30, 100), width: 2),
      borderRadius: BorderRadius.circular(12),
    ),
    focusedBorder: OutlineInputBorder(
      borderSide: const BorderSide(
          color: Color.fromRGBO(22, 152, 246, 100), width: 2),
      borderRadius: BorderRadius.circular(12),
    ),
                ),
              ),

            const SizedBox(height: 16),

            // Pengirim
            DropdownButtonFormField<String>(
              decoration: InputDecoration(
                labelText: "Pengirim",
                labelStyle: GoogleFonts.montserrat(),
                enabledBorder: OutlineInputBorder(
      borderSide: const BorderSide(
          color: Color.fromRGBO(255, 242, 30, 100), width: 2),
      borderRadius: BorderRadius.circular(12),
    ),
    focusedBorder: OutlineInputBorder(
      borderSide: const BorderSide(
          color: Color.fromRGBO(12, 152, 246, 100), width: 2),
      borderRadius: BorderRadius.circular(12),
    ),
              ),
              value: selectedPengirim,
              items: pengirimList
                  .map((e) => DropdownMenuItem(value: e, child: Text(e)))
                  .toList(),
              onChanged: (val) => setState(() => selectedPengirim = val),
            ),
            const SizedBox(height: 12),

            // Jika pilih Lainnya → input manual
            if (selectedPengirim == "Lainnya")
              TextFormField(
                controller: pengirimLainController,
                decoration: InputDecoration(
                  labelText: "Masukkan Pengirim",
                  labelStyle: GoogleFonts.montserrat(),
                  enabledBorder: OutlineInputBorder(
      borderSide: const BorderSide(
          color: Color.fromRGBO(255, 242, 30, 100), width: 2),
      borderRadius: BorderRadius.circular(12),
    ),
    focusedBorder: OutlineInputBorder(
      borderSide: const BorderSide(
          color: Color.fromRGBO(12, 152, 246, 100), width: 2),
      borderRadius: BorderRadius.circular(12),
    ),
                ),
              ),

            const SizedBox(height: 16),

            // Kendaraan
            TextFormField(
              controller: kendaraanController,
              decoration: InputDecoration(
                labelText: "Kendaraan",
                labelStyle: GoogleFonts.montserrat(),
              enabledBorder: OutlineInputBorder(
      borderSide: const BorderSide(
          color: Color.fromRGBO(255, 242, 30, 100), width: 2),
      borderRadius: BorderRadius.circular(12),
    ),
    focusedBorder: OutlineInputBorder(
      borderSide: const BorderSide(
          color: Color.fromRGBO(12, 152, 246, 100), width: 2),
      borderRadius: BorderRadius.circular(12),
    ),
              ),
            ),
            const SizedBox(height: 16),

            // Waktu kirim
            TextFormField(
              readOnly: true,
              decoration: InputDecoration(
                labelText: "Waktu kirim",
                labelStyle: GoogleFonts.montserrat(),
                suffixIcon: const Icon(Icons.access_time, color: Color.fromRGBO(12, 152, 246, 100)),
                enabledBorder: OutlineInputBorder(
      borderSide: const BorderSide(
          color: Color.fromRGBO(255, 242, 30, 100), width: 2),
      borderRadius: BorderRadius.circular(12),
    ),
    focusedBorder: OutlineInputBorder(
      borderSide: const BorderSide(
          color: Color.fromRGBO(12, 152, 246, 100), width: 2),
      borderRadius: BorderRadius.circular(12),
    ),
              ),
              controller: TextEditingController(
                text: selectedWaktu == null
                    ? ""
                    : "${selectedWaktu!.day}/${selectedWaktu!.month}/${selectedWaktu!.year} ${selectedWaktu!.hour}:${selectedWaktu!.minute.toString().padLeft(2, '0')}",
              ),
              onTap: _pickWaktu,
            ),
            const SizedBox(height: 24),

            // Tombol kirim
SizedBox(
  width: double.infinity,
  child: ElevatedButton(
    onPressed: () {
      // logika submit laporan di sini
      _submit();

      // setelah submit, kembali ke halaman sebelumnya (Riwayat)
      Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=> const Riwayat()));
          },
    style: ElevatedButton.styleFrom(
      backgroundColor: const Color.fromRGBO(255, 242, 30, 100),
      foregroundColor: Colors.black,
      padding: const EdgeInsets.symmetric(vertical: 14),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
    ),
    child: Text(
      "Kirim",
      style: GoogleFonts.montserrat(fontSize: 18, fontWeight: FontWeight.w600),
    ),
  ),
),
          ],
        ),
      ),
    );
  }
}