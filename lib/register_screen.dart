import 'package:flutter/material.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _kunciForm = GlobalKey<FormState>();
  final _namaCtr = TextEditingController();
  final _domisiliCtr = TextEditingController();
  final _nomorTeleponCtr = TextEditingController();
  final _emailCtr = TextEditingController();
  final _passwordCtr = TextEditingController();
  String _jenisKelamin = '';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Registrasi"),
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
                      hintText: "Masukkan Nama",
                      border: OutlineInputBorder(),
                    ),
                  ),
                  SizedBox(height: 15),
                  TextFormField(
                    controller: _domisiliCtr,
                    autovalidateMode: AutovalidateMode.onUserInteraction,
                    validator: (value) {
                      if (value!.isEmpty) {
                        return "Domisili tidak boleh kosong";
                      }
                      return null;
                    },
                    decoration: InputDecoration(
                      label: Text("Domisili"),
                      hintText: "Masukkan Domisili",
                      border: OutlineInputBorder(),
                    ),
                  ),
                  SizedBox(height: 15),
                  TextFormField(
                    controller: _nomorTeleponCtr,
                    autovalidateMode: AutovalidateMode.onUserInteraction,
                    validator: (value) {
                      if (value!.isEmpty) {
                        return "Nomor Telepon tidak boleh kosong";
                      }
                      if (!RegExp(r'^[0-9]+$').hasMatch(value)) {
                        return "Nomor Telepon hanya boleh berisi angka";
                      }
                      if (value.length < 10 || value.length > 13) {
                        return "Nomor Telepon harus 10-13 digit";
                      }
                      return null;
                    },
                    keyboardType: TextInputType.phone,
                    decoration: InputDecoration(
                      label: Text("Nomor Telepon"),
                      hintText: "Masukkan Nomor Telepon",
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
                  SizedBox(height: 15),
                  TextFormField(
                    controller: _emailCtr,
                    autovalidateMode: AutovalidateMode.onUserInteraction,
                    validator: (value) {
                      if (value!.isEmpty) {
                        return "Email tidak boleh kosong";
                      }
                      if (!value.contains('@')) {
                        return "Email harus mengandung @";
                      }
                      if (!value.endsWith('.com') && !value.endsWith('.id') && !value.endsWith('.ac.id')) {
                        return "Email harus berakhiran .com, .id, atau .ac.id";
                      }
                      return null;
                    },
                    keyboardType: TextInputType.emailAddress,
                    decoration: InputDecoration(
                      label: Text("Email"),
                      hintText: "Masukkan Email",
                      border: OutlineInputBorder(),
                    ),
                  ),
                  SizedBox(height: 15),
                  TextFormField(
                    controller: _passwordCtr,
                    autovalidateMode: AutovalidateMode.onUserInteraction,
                    validator: (value) {
                      if (value!.isEmpty) {
                        return "Password tidak boleh kosong";
                      }
                      if (value.length < 8) {
                        return "Password harus terdiri dari 8 karakter";
                      }
                      return null;
                    },
                    obscureText: true,
                    decoration: InputDecoration(
                      label: Text("Password"),
                      hintText: "Masukkan Password",
                      border: OutlineInputBorder(),
                    ),
                  ),
                  SizedBox(height: 20),
                  ElevatedButton(
                    onPressed: () {
                      if (_kunciForm.currentState!.validate() && _jenisKelamin.isNotEmpty) {
                        Navigator.pop(context);
                      } else if (_jenisKelamin.isEmpty) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text("Pilih Jenis Kelamin")),
                        );
                      }
                    },
                    child: Text("DAFTAR"),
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