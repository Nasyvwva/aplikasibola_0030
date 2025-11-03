import 'package:flutter/material.dart';

class DetailPemainScreen extends StatefulWidget {
  const DetailPemainScreen({
    super.key,
    required this.nama,
    required this.posisi,
    required this.nomorPunggung,
    required this.kewarganegaraan,
    required this.usia,
    required this.tinggiBadan,
    required this.jenisKelamin,
  });

  final String nama;
  final String posisi;
  final String nomorPunggung;
  final String kewarganegaraan;
  final String usia;
  final String tinggiBadan;
  final String jenisKelamin;

  @override
  State<DetailPemainScreen> createState() => _DetailPemainScreenState();
}

class _DetailPemainScreenState extends State<DetailPemainScreen> {
  String get tinggiBadanMeter {
    double tinggiCm = double.parse(widget.tinggiBadan);
    double tinggiM = tinggiCm / 100;
    return tinggiM.toStringAsFixed(2) + " m";
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Detail Data Pemain"),
        backgroundColor: Colors.pink[50],
        automaticallyImplyLeading: false,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Card(
              elevation: 4,
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Informasi Pemain",
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Divider(thickness: 2),
                    SizedBox(height: 10),
                    Row(
                      children: [
                        Text(
                          "Nama: ",
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                        Text(widget.nama),
                      ],
                    ),
                    SizedBox(height: 8),
                    Row(
                      children: [
                        Text(
                          "Posisi: ",
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                        Text(widget.posisi),
                      ],
                    ),
                    SizedBox(height: 8),
                    Row(
                      children: [
                        Text(
                          "Nomor Punggung: ",
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                        Text(widget.nomorPunggung),
                      ],
                    ),
                    SizedBox(height: 8),
                    Row(
                      children: [
                        Text(
                          "Kewarganegaraan: ",
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                        Text(widget.kewarganegaraan),
                      ],
                    ),
                    SizedBox(height: 8),
                    Row(
                      children: [
                        Text(
                          "Usia: ",
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                        Text("${widget.usia} tahun"),
                      ],
                    ),
                    SizedBox(height: 8),
                    Row(
                      children: [
                        Text(
                          "Tinggi Badan: ",
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                        Text(tinggiBadanMeter),
                      ],
                    ),
                    SizedBox(height: 8),
                    Row(
                      children: [
                        Text(
                          "Jenis Kelamin: ",
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                        Text(widget.jenisKelamin),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            Spacer(),
            Row(
              children: [
                Expanded(
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.pop(context);
                    },
                    style: ElevatedButton.styleFrom(
                      padding: EdgeInsets.symmetric(vertical: 15),
                      backgroundColor: Colors.pink[50],
                    ),
                    child: Text("KEMBALI"),
                  ),
                ),
                SizedBox(width: 10),
                Expanded(
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.popUntil(context, (route) => route.isFirst);
                    },
                    style: ElevatedButton.styleFrom(
                      padding: EdgeInsets.symmetric(vertical: 15),
                      backgroundColor: Colors.pink,
                    ),
                    child: Text("SIMPAN"),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}