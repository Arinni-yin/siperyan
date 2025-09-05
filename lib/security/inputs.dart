import 'dart:io';
import 'package:apk_pln/security/riwayats.dart';
import 'package:apk_pln/widgets/views.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:image_picker/image_picker.dart';

class InputSecurity extends StatefulWidget {
  const InputSecurity({super.key});

  @override
  State<InputSecurity> createState() => _InputSecurityState();
}

class _InputSecurityState extends State<InputSecurity> {
  String? selectedNama;
  String? selectedShift;
  String? selectedKategori;
  DateTime? selectedDate;
  File? selectedImage;

  final TextEditingController deskripsiController = TextEditingController();
  final TextEditingController penanggungJawabController =
      TextEditingController();

  final List<String> namaList = ["Melky Salkeri", "Dinasti Aulia", "Aditya Werdatama", "Toperi", "Mebrianto"];
  final List<String> shiftList = ["Pagi", "Malam"];
  final List<String> kategoriList = ["Administrasi", "CCTV", "Kendaraan Dinas", "Kunjungan/Tamu", "Material", "Pelanggan"];

  final ImagePicker picker = ImagePicker();

  Future<void> _pickImage() async {
    final pickedFile = await picker.pickImage(source: ImageSource.gallery);
    if (pickedFile != null) {
      setState(() {
        selectedImage = File(pickedFile.path);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color.fromRGBO(12, 152, 246, 100),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: (){
              Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=> const Laporan()));
          },
        ),
        title: Text(
          "Input Laporan",
          style: GoogleFonts.montserrat(
              textStyle: const TextStyle(color: Colors.white, fontSize: 14, fontWeight: FontWeight.w600)),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            buildDropdown("Nama Security:", namaList, selectedNama,
                (val) => setState(() => selectedNama = val)),
            buildDatePicker(),
            buildDropdown("Shift:", shiftList, selectedShift,
                (val) => setState(() => selectedShift = val)),
            buildDropdown("Kategori:", kategoriList, selectedKategori,
                (val) => setState(() => selectedKategori = val)),
            buildTextField("Penanggung Jawab:", penanggungJawabController,
                hint: "Ketik di sini"),
            buildTextField("Deskripsi:", deskripsiController,
                hint: "Tulis deskripsi laporan", maxLines: 3),
            const SizedBox(height: 16),
            Text("Foto:"),
            const SizedBox(height: 6),
            Row(
              children: [
                ElevatedButton.icon(
                  onPressed: _pickImage,
                  icon: const Icon(Icons.photo),
                  label: const Text("Pilih Foto"),
                ),
                const SizedBox(width: 16),
                selectedImage != null
                    ? Image.file(
                        selectedImage!,
                        width: 80,
                        height: 80,
                        color: Color.fromRGBO(255, 242, 30, 100),
                        fit: BoxFit.cover,
                      )
                    : const Text("Belum ada foto"),
              ],
            ),
            const SizedBox(height: 24),
            SizedBox(
              width: double.infinity, // tombol selebar layar
              child: ElevatedButton(
                onPressed: () {
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(builder: (context) => Laporan()),
                  );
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
                  style: GoogleFonts.montserrat(
                    textStyle: const TextStyle(fontSize: 18),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

buildDatePicker() {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text("Tanggal:"),
          const SizedBox(height: 6),
          TextFormField(
            readOnly: true,
            decoration: InputDecoration(
              hintText: "dd/mm/yyyy",
              suffixIcon:
                  const Icon(Icons.calendar_today, color: Colors.redAccent),
              border:
                  OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
              enabledBorder: OutlineInputBorder(
                borderSide: const BorderSide(color: Colors.yellow),
                borderRadius: BorderRadius.circular(8),
              ),
            ),
            onTap: () async {
              DateTime? picked = await showDatePicker(
                context: context,
                initialDate: DateTime.now(),
                firstDate: DateTime(2020),
                lastDate: DateTime(2100),
              );
              if (picked != null) {
                setState(() {
                  selectedDate = picked;
                });
              }
            },
            controller: TextEditingController(
                text: selectedDate == null
                    ? ""
                    : "${selectedDate!.day}/${selectedDate!.month}/${selectedDate!.year}"),
          ),
        ],
      ),
    );
  }
}
