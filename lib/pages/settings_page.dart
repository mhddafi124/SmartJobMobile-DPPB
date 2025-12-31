import 'package:flutter/material.dart';

class SettingsPage extends StatefulWidget {
  const SettingsPage({super.key});

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  bool notifLowongan = true;
  bool modeGelap = false;
  bool notifStatus = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Pengaturan')),
      body: ListView(
        children: [
          SwitchListTile(
            title: const Text('Notifikasi Lowongan Baru'),
            value: notifLowongan,
            onChanged: (v) => setState(() => notifLowongan = v),
          ),
          SwitchListTile(
            title: const Text('Mode Gelap'),
            value: modeGelap,
            onChanged: (v) => setState(() => modeGelap = v),
          ),
          SwitchListTile(
            title: const Text('Notifikasi Status Lamaran'),
            value: notifStatus,
            onChanged: (v) => setState(() => notifStatus = v),
          ),
        ],
      ),
    );
  }
}
