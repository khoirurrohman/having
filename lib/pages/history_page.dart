import 'package:flutter/material.dart';

class HistoryPage extends StatelessWidget {
  final List<Map<String, String>> moodList = [
    {
      "date": "19 Oktober 2025",
      "mood": "😊 Bahagia",
      "note": "Hari ini aku jalan bareng teman!",
    },
    {
      "date": "18 Oktober 2025",
      "mood": "😔 Sedih",
      "note": "Tugas numpuk, tapi masih semangat!",
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Riwayat Mood')),
      body: ListView.builder(
        itemCount: moodList.length,
        itemBuilder: (context, index) {
          final item = moodList[index];
          return Card(
            margin: EdgeInsets.all(12),

            child: ListTile(
              leading: Text(item["mood"]!, style: TextStyle(fontSize: 26)),
              title: Text(
                item["date"]!,
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              subtitle: Text(item["note"]!),
            ),
          );
        },
      ),
    );
  }
}
