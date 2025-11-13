import 'package:flutter/material.dart';

class BiodataPage extends StatefulWidget {
  @override
  _BiodataPageState createState() => _BiodataPageState();
}

class _BiodataPageState extends State<BiodataPage> {
  String _selectedGender = 'Laki-laki';
  String _selectedProdi = 'Informatika';
  DateTime? _selectedDate;
  final TextEditingController _namaController = TextEditingController();
  final TextEditingController _nimController = TextEditingController();

  void _pickDate() async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime(2000),
      firstDate: DateTime(1990),
      lastDate: DateTime(2025),
    );
    if (picked != null && picked != _selectedDate) {
      setState(() {
        _selectedDate = picked;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blue[50],
      body: SingleChildScrollView(
        padding: EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // FOTO PROFIL
            CircleAvatar(
              radius: 70,
              backgroundImage: AssetImage('assets/foto.png'),
            ),
            SizedBox(height: 15),

            Text(
              "Biodata Mahasiswa",
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Colors.blueAccent,
              ),
            ),
            SizedBox(height: 20),

            // NAMA
            TextField(
              controller: _namaController,
              decoration: InputDecoration(
                labelText: 'Nama Lengkap',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                prefixIcon: Icon(Icons.person),
              ),
            ),
            SizedBox(height: 15),

            // NIM
            TextField(
              controller: _nimController,
              decoration: InputDecoration(
                labelText: 'NIM',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                prefixIcon: Icon(Icons.badge),
              ),
              keyboardType: TextInputType.number,
            ),
            SizedBox(height: 15),

            // DROPDOWN PRODI
            DropdownButtonFormField<String>(
              value: _selectedProdi,
              decoration: InputDecoration(
                labelText: "Program Studi",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              items:
                  [
                        'Informatika',
                        'Sistem Informasi',
                        'Teknik Komputer',
                        'Manajemen Informatika',
                      ]
                      .map(
                        (prodi) =>
                            DropdownMenuItem(value: prodi, child: Text(prodi)),
                      )
                      .toList(),
              onChanged: (value) {
                setState(() {
                  _selectedProdi = value!;
                });
              },
            ),
            SizedBox(height: 15),

            // RADIO BUTTON
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Jenis Kelamin",
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                ),
                Row(
                  children: [
                    Expanded(
                      child: RadioListTile<String>(
                        title: const Text('Laki-laki'),
                        value: 'Laki-laki',
                        groupValue: _selectedGender,
                        onChanged: (value) {
                          setState(() {
                            _selectedGender = value!;
                          });
                        },
                      ),
                    ),
                    Expanded(
                      child: RadioListTile<String>(
                        title: const Text('Perempuan'),
                        value: 'Perempuan',
                        groupValue: _selectedGender,
                        onChanged: (value) {
                          setState(() {
                            _selectedGender = value!;
                          });
                        },
                      ),
                    ),
                  ],
                ),
              ],
            ),
            SizedBox(height: 15),

            // TANGGAL LAHIR
            InkWell(
              onTap: _pickDate,
              child: InputDecorator(
                decoration: InputDecoration(
                  labelText: 'Tanggal Lahir',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: Text(
                  _selectedDate == null
                      ? 'Pilih tanggal'
                      : "${_selectedDate!.day}-${_selectedDate!.month}-${_selectedDate!.year}",
                  style: TextStyle(fontSize: 16),
                ),
              ),
            ),
            SizedBox(height: 25),

            // TOMBOL SUBMIT
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blueAccent,
                padding: EdgeInsets.symmetric(horizontal: 40, vertical: 15),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
              ),
              onPressed: () {
                showDialog(
                  context: context,
                  builder: (context) => AlertDialog(
                    title: Text("Data Diri Anda"),
                    content: Text(
                      "Nama: ${_namaController.text}\n"
                      "NIM: ${_nimController.text}\n"
                      "Prodi: $_selectedProdi\n"
                      "Jenis Kelamin: $_selectedGender\n"
                      "Tanggal Lahir: ${_selectedDate == null ? '-' : '${_selectedDate!.day}-${_selectedDate!.month}-${_selectedDate!.year}'}",
                    ),
                    actions: [
                      TextButton(
                        onPressed: () => Navigator.pop(context),
                        child: Text("Tutup"),
                      ),
                    ],
                  ),
                );
              },
              child: Text("Tampilkan Data"),
            ),
          ],
        ),
      ),
    );
  }
}
