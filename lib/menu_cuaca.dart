import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart'; // animasi cuaca

class CuacaPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.lightBlue[50],
      body: SingleChildScrollView(
        padding: EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            SizedBox(height: 30),

            Text(
              "Informasi Cuaca Hari Ini",
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Colors.blueAccent,
              ),
            ),
            SizedBox(height: 10),
            Text(
              "Kota Bandung",
              style: TextStyle(fontSize: 18, color: Colors.black54),
            ),
            SizedBox(height: 20),

            // ANIMASI CUACA (gunakan file lottie)
            Container(height: 200, child: Lottie.asset('assets/Clouds.json')),
            SizedBox(height: 10),

            // SUHU
            Text(
              "27°C",
              style: TextStyle(
                fontSize: 60,
                fontWeight: FontWeight.bold,
                color: Colors.orangeAccent,
              ),
            ),
            Text(
              "Cerah Berawan ☁️",
              style: TextStyle(fontSize: 18, color: Colors.black87),
            ),

            SizedBox(height: 30),

            // INFO DETAIL
            Card(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
              elevation: 4,
              child: Padding(
                padding: const EdgeInsets.all(20.0),
                child: Column(
                  children: [
                    _buildRow(Icons.thermostat, "Suhu", "27°C"),
                    Divider(),
                    _buildRow(Icons.water_drop, "Kelembapan", "65%"),
                    Divider(),
                    _buildRow(Icons.air, "Kecepatan Angin", "12 km/jam"),
                    Divider(),
                    _buildRow(Icons.cloud, "Kondisi", "Cerah Berawan"),
                  ],
                ),
              ),
            ),
            SizedBox(height: 30),

            Text(
              "Update terakhir: 13 November 2025, 10:00 WIB",
              style: TextStyle(fontSize: 14, color: Colors.grey[700]),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildRow(IconData icon, String label, String value) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          children: [
            Icon(icon, color: Colors.blueAccent),
            SizedBox(width: 10),
            Text(
              label,
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
            ),
          ],
        ),
        Text(
          value,
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
      ],
    );
  }
}
