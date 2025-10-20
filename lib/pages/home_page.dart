import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('MoodMate')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Mood Hari Ini",
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 20),
            Center(
              child: Column(
                children: [
                  Icon(Icons.emoji_emotions, color: Colors.amber, size: 80),
                  Text(
                    "Kamu merasa Bahagia hari ini!",
                    style: TextStyle(fontSize: 18),
                  ),
                ],
              ),
            ),
            SizedBox(height: 40),
            Text(
              "Riwayat Singkat",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
            ),
            ListTile(
              leading: Icon(Icons.emoji_emotions_outlined, color: Colors.green),
              title: Text("Senin, 20 Oktober 2025"),
              subtitle: Text("😊 Bahagia"),
            ),
            ListTile(
              leading: Icon(
                Icons.sentiment_satisfied_alt,
                color: Colors.orange,
              ),
              title: Text("Minggu, 19 Oktober 2025"),
              subtitle: Text("😐 Netral"),
            ),
          ],
        ),
      ),
    );
  }
}
