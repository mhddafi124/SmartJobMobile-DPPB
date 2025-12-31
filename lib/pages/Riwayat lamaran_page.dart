import 'package:flutter/material.dart';
import '../data/dummy_data.dart';

class LamaranPage extends StatelessWidget {
  const LamaranPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Riwayat Lamaran')),
      body: ListView.builder(
        padding: const EdgeInsets.all(8),
        itemCount: lamaranList.length,
        itemBuilder: (context, index) {
          final l = lamaranList[index];
          return Card(
            margin: const EdgeInsets.symmetric(vertical: 8),
            child: ListTile(
              title: Text(l['posisi'] ?? ''),
              subtitle: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(l['perusahaan'] ?? ''),
                  const SizedBox(height: 4),
                  Text('Tanggal: ${l['tanggal'] ?? ''}'),
                ],
              ),
              trailing: Text(l['status'] ?? ''),
            ),
          );
        },
      ),
    );
  }
}
