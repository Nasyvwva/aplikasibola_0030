import 'package:flutter/material.dart';
import 'package:aplikasibola_0030/detail_pemain_screen.dart';

class TambahPemainScreen extends StatefulWidget {
  const TambahPemainScreen({super.key});

  @override
  State<TambahPemainScreen> createState() => _TambahPemainScreenState();
}

class _TambahPemainScreenState extends State<TambahPemainScreen> {
  final _kunciForm = GlobalKey<FormState>();
  final _namaCtr = TextEditingController();
  final _posisiCtr = TextEditingController();
  final _nomorPunggungCtr = TextEditingController();
  final _kewarganegaraanCtr = TextEditingController();
  final _usiaCtr = TextEditingController();
  final _tinggiBadanCtr = TextEditingController();
  String _jenisKelamin = '';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Tambah Pemain"),
        backgroundColor: Colors.pink[50],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Form(
              key: _kunciForm,
              child: Column(
                children: [
                  TextFormField(
                    controller: _namaCtr,
                    autovalidateMode: AutovalidateMode.onUserInteraction,
                    validator: (value) {
                      if (value!.isEmpty) {
                        return "Nama tidak boleh kosong";
                      }
                      return null;
                    },
                    decoration: InputDecoration(
                      label: Text("Nama"),
                      hintText: "Masukkan Nama Pemain",
                      border: OutlineInputBorder(),
                    ),
                  ),
                  SizedBox(height: 15),
                  TextFormField(
                    controller: _posisiCtr,
                    autovalidateMode: AutovalidateMode.onUserInteraction,
                    validator: (value) {
                      if (value!.isEmpty) {
                        return "Posisi tidak boleh kosong";
                      }
                      return null;
                    },
                    decoration: InputDecoration(
                      label: Text("Posisi"),
                      hintText: "Masukkan Posisi (GK, DF, MF, FW)",
                      border: OutlineInputBorder(),
                    ),
                  ),
                  SizedBox(height: 15),
                  TextFormField(
                    controller: _nomorPunggungCtr,
                    autovalidateMode: AutovalidateMode.onUserInteraction,
                    validator: (value) {
                      if (value!.isEmpty) {
                        return "Nomor Punggung tidak boleh kosong";
                      }
                      if (!RegExp(r'^[0-9]+$').hasMatch(value)) {
                        return "Nomor Punggung harus berupa angka";
                      }
                      int nomor = int.parse(value);
                      if (nomor < 1 || nomor > 99) {
                        return "Nomor Punggung harus antara 1-99";
                      }
                      return null;
                    },
                    keyboardType: TextInputType.number,
                    decoration: InputDecoration(
                      label: Text("Nomor Punggung"),
                      hintText: "Masukkan Nomor Punggung",
                      border: OutlineInputBorder(),
                    ),
                  ),
                  SizedBox(height: 15),
                  TextFormField(
                    controller: _kewarganegaraanCtr,
                    autovalidateMode: AutovalidateMode.onUserInteraction,
                    validator: (value) {
                      if (value!.isEmpty) {
                        return "Kewarganegaraan tidak boleh kosong";
                      }
                      return null;
                    },
                    decoration: InputDecoration(
                      label: Text("Kewarganegaraan"),
                      hintText: "Masukkan Kewarganegaraan",
                      border: OutlineInputBorder(),
                    ),
                  ),
                  SizedBox(height: 15),
                  TextFormField(
                    controller: _usiaCtr,
                    autovalidateMode: AutovalidateMode.onUserInteraction,
                    validator: (value) {
                      if (value!.isEmpty) {
                        return "Usia tidak boleh kosong";
                      }
                      if (!RegExp(r'^[0-9]+$').hasMatch(value)) {
                        return "Usia harus berupa angka";
                      }
                      int usia = int.parse(value);
                      if (usia < 10 || usia > 50) {
                        return "Usia harus antara 10-50 tahun";
                      }
                      return null;
                    },
                    keyboardType: TextInputType.number,
                    decoration: InputDecoration(
                      label: Text("Usia"),
                      hintText: "Masukkan Usia (10-50)",
                      border: OutlineInputBorder(),
                    ),
                  ),
                  SizedBox(height: 15),
                  TextFormField(
                    controller: _tinggiBadanCtr,
                    autovalidateMode: AutovalidateMode.onUserInteraction,
                    validator: (value) {
                      if (value!.isEmpty) {
                        return "Tinggi Badan tidak boleh kosong";
                      }
                      if (!RegExp(r'^[0-9]+$').hasMatch(value)) {
                        return "Tinggi Badan harus berupa angka";
                      }
                      int tinggi = int.parse(value);
                      if (tinggi < 140 || tinggi > 220) {
                        return "Tinggi Badan harus antara 140-220 cm";
                      }
                      return null;
                    },
                    keyboardType: TextInputType.number,
                    decoration: InputDecoration(
                      label: Text("Tinggi Badan (cm)"),
                      hintText: "Masukkan Tinggi Badan dalam cm",
                      border: OutlineInputBorder(),
                    ),
                  ),
                  SizedBox(height: 15),
                  Container(
                    padding: EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.grey),
                      borderRadius: BorderRadius.circular(5),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text("Jenis Kelamin"),
                        Row(
                          children: [
                            Radio(
                              value: "Laki-laki",
                              groupValue: _jenisKelamin,
                              onChanged: (value) {
                                setState(() {
                                  _jenisKelamin = value.toString();
                                });
                              },
                            ),
                            Text("Laki-laki"),
                            Radio(
                              value: "Perempuan",
                              groupValue: _jenisKelamin,
                              onChanged: (value) {
                                setState(() {
                                  _jenisKelamin = value.toString();
                                });
                              },
                            ),
                            Text("Perempuan"),
                          ],
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 20),
                  ElevatedButton(
                    onPressed: () {
                      if (_kunciForm.currentState!.validate() && _jenisKelamin.isNotEmpty) {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => DetailPemainScreen(
                              nama: _namaCtr.text,
                              posisi: _posisiCtr.text,
                              nomorPunggung: _nomorPunggungCtr.text,
                              kewarganegaraan: _kewarganegaraanCtr.text,
                              usia: _usiaCtr.text,
                              tinggiBadan: _tinggiBadanCtr.text,
                              jenisKelamin: _jenisKelamin,
                            ),
                          ),
                        );
                      } else if (_jenisKelamin.isEmpty) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text("Pilih Jenis Kelamin")),
                        );
                      }
                    },
                    child: Text("LANJUTKAN"),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}