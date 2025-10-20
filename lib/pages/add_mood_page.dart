import 'package:flutter/material.dart';

class AddMoodPage extends StatefulWidget {
  @override
  _AddMoodPageState createState() => _AddMoodPageState();
}

class _AddMoodPageState extends State<AddMoodPage> {
  String _selectedMood = "";
  final TextEditingController _controller = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Tambah Mood Hari Ini')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Bagaimana perasaanmu hari ini?",
              style: TextStyle(fontSize: 18),
            ),
            SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: ["😊", "😐", "😔", "😡", "😍", "😴"].map((emoji) {
                return GestureDetector(
                  onTap: () {
                    setState(() => _selectedMood = emoji);
                  },
                  child: Container(
                    padding: EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: _selectedMood == emoji
                          ? Colors.blue.shade100
                          : Colors.grey.shade200,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(emoji, style: TextStyle(fontSize: 28)),
                  ),
                );
              }).toList(),
            ),
            SizedBox(height: 20),
            TextField(
              controller: _controller,
              decoration: InputDecoration(
                hintText: "Tulis sedikit tentang harimu...",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              maxLines: 4,
            ),
            SizedBox(height: 20),
            Center(
              child: ElevatedButton(
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text("Mood kamu tersimpan! 💙")),
                  );
                  _controller.clear();
                  setState(() => _selectedMood = "");
                },
                child: Text("Simpan Mood"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
