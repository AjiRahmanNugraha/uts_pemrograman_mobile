import 'package:flutter/material.dart';

class KontakPage extends StatelessWidget {
  // 🔹 Data kontak statis
  final List<Map<String, String>> kontakList = [
    {
      "nama": "Andi Saputra",
      "nomor": "081234567890",
      "foto": "assets/user1.png",
    },
    {
      "nama": "Budi Santoso",
      "nomor": "081223344556",
      "foto": "assets/user2.png",
    },
    {
      "nama": "Citra Lestari",
      "nomor": "081298765432",
      "foto": "assets/user3.png",
    },
    {
      "nama": "Dewi Kurnia",
      "nomor": "081345678901",
      "foto": "assets/user4.png",
    },
    {
      "nama": "Eko Prasetyo",
      "nomor": "081312345678",
      "foto": "assets/user5.png",
    },
    {
      "nama": "Farah Nuraini",
      "nomor": "081223344112",
      "foto": "assets/user1.png",
    },
    {
      "nama": "Gilang Ramadhan",
      "nomor": "081222334455",
      "foto": "assets/user1.png",
    },
    {
      "nama": "Hendra Gunawan",
      "nomor": "081211223344",
      "foto": "assets/user1.png",
    },
    {
      "nama": "Indah Permata",
      "nomor": "081299887766",
      "foto": "assets/user1.png",
    },
    {
      "nama": "Joko Setiawan",
      "nomor": "081255667788",
      "foto": "assets/user1.png",
    },
    {
      "nama": "Karin Putri",
      "nomor": "081344556677",
      "foto": "assets/user1.png",
    },
    {
      "nama": "Lukman Hakim",
      "nomor": "081377788899",
      "foto": "assets/user1.png",
    },
    {"nama": "Maya Sari", "nomor": "081233445566", "foto": "assets/user1.png"},
    {
      "nama": "Nanda Rizky",
      "nomor": "081355566677",
      "foto": "assets/user1.png",
    },
    {
      "nama": "Oka Pratama",
      "nomor": "081388899900",
      "foto": "assets/user1.png",
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blue[50],
      body: ListView.builder(
        padding: EdgeInsets.all(10),
        itemCount: kontakList.length,
        itemBuilder: (context, index) {
          final kontak = kontakList[index];
          return Card(
            elevation: 3,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(15),
            ),
            child: ListTile(
              contentPadding: EdgeInsets.symmetric(horizontal: 15, vertical: 8),
              leading: CircleAvatar(
                radius: 28,
                backgroundImage: AssetImage(kontak['foto']!),
              ),
              title: Text(
                kontak['nama']!,
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
              ),
              subtitle: Text(
                kontak['nomor']!,
                style: TextStyle(color: Colors.grey[700]),
              ),
              trailing: Icon(Icons.phone, color: Colors.green),
            ),
          );
        },
      ),
    );
  }
}
