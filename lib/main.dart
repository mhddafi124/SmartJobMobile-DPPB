import 'package:flutter/material.dart';

void main() {
  runApp(const SmartJobApp());
}

class SmartJobApp extends StatelessWidget {
  const SmartJobApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'SmartJob Mobile',
      theme: ThemeData(
        primarySwatch: Colors.indigo,
        useMaterial3: true,
      ),
      routes: {
        '/': (context) => const MainScaffold(),
        '/profile': (context) => const ProfilePage(),
        '/settings': (context) => const SettingsPage(),
      },
      initialRoute: '/',
    );
  }
}

final lowonganList = [
  {
    'posisi': 'Staff IT',
    'perusahaan': 'PT Maju Jaya',
    'lokasi': 'Soreang',
    'tipe': 'Full-time'
  },
  {
    'posisi': 'Admin Gudang',
    'perusahaan': 'CV Sumber Rejeki',
    'lokasi': 'Cileunyi',
    'tipe': 'Kontrak'
  },
  {
    'posisi': 'Desainer Grafis',
    'perusahaan': 'Studio Kreatif',
    'lokasi': 'Bandung',
    'tipe': 'Part-time'
  }
];

// Dummy data lamaran
final lamaranList = [
  {
    'posisi': 'Staff IT',
    'perusahaan': 'PT Maju Jaya',
    'status': 'Diproses',
    'tanggal': '12-11-2025 08:30'
  },
  {
    'posisi': 'Admin Gudang',
    'perusahaan': 'CV Sumber Rejeki',
    'status': 'Diterima',
    'tanggal': '15-11-2025 09:00'
  }
];

// Main scaffold with BottomNavigationBar
class MainScaffold extends StatefulWidget {
  const MainScaffold({super.key});

  @override
  State<MainScaffold> createState() => _MainScaffoldState();
}

class _MainScaffoldState extends State<MainScaffold> {
  int _selectedIndex = 0;

  static const List<Widget> _pages = <Widget>[
    HomePage(),
    LowonganPage(),
    LamaranPage(),
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _pages[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.work), label: 'Lowongan'),
          BottomNavigationBarItem(icon: Icon(Icons.history), label: 'Lamaran'),
        ],
      ),
    );
  }
}

// HomePage
class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('SmartJob Kabupaten Bandung'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Selamat datang di SmartJob Mobile',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            const Text(
                'SmartJob Mobile menampilkan informasi lowongan kerja di wilayah Kabupaten Bandung. Aplikasi ini juga menyimpan riwayat lamaran Anda sehingga mudah untuk dilacak.',
                style: TextStyle(fontSize: 14)),
            const SizedBox(height: 16),
            Center(
              child: Container(
                constraints: const BoxConstraints(maxWidth: 300),
                child: Image.asset(
                  'assets/images/kawasan-industri-di-jawa-barat-meluas-ke-wilayah-baru.jpg',
                  fit: BoxFit.cover,
                  height: 180,
                  errorBuilder: (context, error, stackTrace) => Container(
                    height: 180,
                    color: Colors.grey[200],
                    child: const Center(child: Icon(Icons.image, size: 64)),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                ElevatedButton(
                  onPressed: () => Navigator.pushNamed(context, '/profile'),
                  child: const Text('Profil'),
                ),
                ElevatedButton(
                  onPressed: () => Navigator.pushNamed(context, '/settings'),
                  child: const Text('Pengaturan'),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Center(
              child: ElevatedButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('Kembali'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// LowonganPage
class LowonganPage extends StatelessWidget {
  const LowonganPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Daftar Lowongan Pekerjaan')),
      body: ListView.builder(
        padding: const EdgeInsets.all(8),
        itemCount: lowonganList.length,
        itemBuilder: (context, index) {
          final item = lowonganList[index];
          return Card(
            margin: const EdgeInsets.symmetric(vertical: 8),
            child: Padding(
              padding: const EdgeInsets.all(12.0),
              child: Row(
                children: [
                  const Icon(Icons.work_outline, size: 40),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(item['posisi'] ?? '',
                            style: const TextStyle(
                                fontSize: 16, fontWeight: FontWeight.bold)),
                        const SizedBox(height: 4),
                        Text(item['perusahaan'] ?? ''),
                        const SizedBox(height: 4),
                        Row(
                          children: [
                            const Icon(Icons.location_on, size: 14),
                            const SizedBox(width: 4),
                            Text(item['lokasi'] ?? ''),
                            const SizedBox(width: 12),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 8, vertical: 4),
                              decoration: BoxDecoration(
                                color: Colors.indigo.withValues(alpha: 0.1),
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Text(item['tipe'] ?? ''),
                            )
                          ],
                        )
                      ],
                    ),
                  )
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

// LamaranPage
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

// ProfilePage
class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Profil')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const CircleAvatar(
              radius: 60,
              backgroundImage: AssetImage('assets/images/profile.png'),
            ),
            const SizedBox(height: 16),
            const Text('Nama Mahasiswa',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            const Text('email@example.com'),
            const SizedBox(height: 8),
            const Text('NIM: 1234567890'),
            const SizedBox(height: 24),
            ElevatedButton(
              onPressed: () => Navigator.pushNamed(context, '/settings'),
              child: const Text('Pengaturan'),
            )
          ],
        ),
      ),
    );
  }
}

// SettingsPage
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
