import 'package:flutter/material.dart';
import 'package:project/pertemuan11/main.dart';

// === IMPORT SEMUA FILE LATIHAN ===
import 'package:project/pertemuan2/latihan1.dart';
import 'package:project/pertemuan3/latihan1.dart';
import 'package:project/pertemuan4/latihan1.dart';
import 'package:project/pertemuan4/tugas.dart';
import 'package:project/pertemuan5/latihan1.dart';
import 'package:project/pertemuan5/tugas.dart';
import 'package:project/pertemuan7/main.dart';
import 'package:project/pertemuan8/main_pertemuan8.dart';
import 'package:project/pertemuan8/tugas/tugas_pertemuan8.dart';
import 'package:project/pertemuan9/main.dart';
import 'package:project/pertemuan10/login_api.dart';





class PageMain extends StatefulWidget {
  const PageMain({Key? key}) : super(key: key);

  @override
  State<PageMain> createState() => _PageMainState();
}

class _PageMainState extends State<PageMain> {
  int _selectedIndex = 0;

  final List<Widget> _pages = [
    const MateriPage(),
    const NavigasiPage(),
    const ProfilePage(),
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
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withOpacity(0.3),
              blurRadius: 10,
              offset: const Offset(0, -3),
            ),
          ],
        ),
        child: BottomNavigationBar(
          items: const [
            BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Materi'),
            BottomNavigationBarItem(icon: Icon(Icons.navigation), label: 'Navigasi'),
            BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
          ],
          currentIndex: _selectedIndex,
          selectedItemColor: Colors.blue,
          unselectedItemColor: Colors.grey,
          onTap: _onItemTapped,
        ),
      ),
    );
  }
}

// ==========================================
// 1. HALAMAN MATERI (GRID MENU LENGKAP)
// ==========================================
class MateriPage extends StatelessWidget {
  const MateriPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        backgroundColor: Colors.blue,
        elevation: 0,
        leading: const Icon(Icons.bookmark, color: Colors.white),
        title: const Text(
          'Mobile Programming',
          style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.w500),
        ),
        actions: const [
          Icon(Icons.notifications, color: Colors.white),
          SizedBox(width: 16),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header Card
            Container(
              width: double.infinity,
              margin: const EdgeInsets.all(20), // Padding luar card
              padding: const EdgeInsets.all(24), // Padding dalam card
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.withOpacity(0.1),
                    blurRadius: 15,
                    offset: const Offset(0, 5),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Selamat datang,',
                    style: TextStyle(fontSize: 14, color: Colors.grey[600]),
                  ),
                  const SizedBox(height: 6),
                  const Text(
                    'NAYSILA FANNY RAFANIA',
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                    ),
                  ),
                ],
              ),
            ),

            // Bagian Grid dengan Padding yang Anda minta
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20), // Padding sisi kiri & kanan
              child: GridView.count(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                crossAxisCount: 2,
                mainAxisSpacing: 20, // Jarak vertikal antar menu
                crossAxisSpacing: 20, // Jarak horizontal antar menu
                childAspectRatio: 1.0,
                children: [
                  _buildMenuItem(context, Icons.folder, const Color.fromARGB(255, 4, 25, 60), 'Pertemuan 1', const PageEmpat()),
                  _buildMenuItem(context, Icons.folder, Colors.green, 'Pertemuan 2', const MainPages()),
                  _buildMenuItem(context, Icons.folder_shared, Colors.blue, 'Pertemuan 3', const PageBasicList()),
                  _buildMenuItem(context, Icons.folder_copy, Colors.purple, 'Pertemuan 4', const PageMain()),
                  _buildMenuItem(context, Icons.assignment_turned_in, Colors.deepPurple, 'Tugas P4', const MenuUtama1()),
                  _buildMenuItem(context, Icons.folder_special, Colors.red, 'Pertemuan 5', const MyListView()),
                  _buildMenuItem(context, Icons.assignment, Colors.orange, 'Tugas P5', const MyHomePage()),
                  _buildMenuItem(context, Icons.assignment, Color.fromARGB(255, 145, 228, 67), 'pertemuan 7', pages7()),             
                  _buildMenuItem(context, Icons.assignment, Color.fromARGB(255, 93, 105, 4), 'pertemuan 8', HomePage_p8()),
                  _buildMenuItem(context, Icons.assignment, Color.fromARGB(255, 116, 24, 214), 'tugas p8', TugasPertemuan8()),
                  _buildMenuItem(context, Icons.assignment, Color.fromARGB(255, 116, 24, 214), 'tugas p9', MyApp3()),
                  _buildMenuItem(context, Icons.assignment, Color.fromARGB(255, 116, 24, 214), 'tugas p10', Login()),
                  _buildMenuItem(context, Icons.assignment, Color.fromARGB(255, 116, 24, 214), 'tugas p11', MyApp11()),

               
               
               
                  ],
              ),
            ),
            const SizedBox(height: 30), // Padding bawah agar tidak mepet navbar
          ],
        ),
      ),
    );
  }

  Widget _buildMenuItem(BuildContext context, IconData icon, Color color, String label, Widget target) {
    return InkWell(
      onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => target)),
      borderRadius: BorderRadius.circular(20),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withOpacity(0.1),
              blurRadius: 12,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: color.withOpacity(0.1),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Icon(icon, size: 34, color: color),
            ),
            const SizedBox(height: 14),
            Text(
              label,
              style: const TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w600,
                color: Colors.black87,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ==========================================
// 2. HALAMAN NAVIGASI (LENGKAP)
// ==========================================
class NavigasiPage extends StatelessWidget {
  const NavigasiPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        backgroundColor: Colors.blue,
        elevation: 0,
        title: const Text('Navigasi', style: TextStyle(color: Colors.white, fontSize: 18)),
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          _buildNavigasiCard(context, Icons.map, 'Peta Kampus', 'Lihat denah lokasi', Colors.blue),
          _buildNavigasiCard(context, Icons.school, 'Ruang Kelas', 'Cari lokasi kelas', Colors.green),
          _buildNavigasiCard(context, Icons.local_library, 'Perpustakaan', 'Jam operasional', Colors.orange),
          _buildNavigasiCard(context, Icons.restaurant, 'Kantin', 'Temukan makanan', Colors.red),
        ],
      ),
    );
  }

  Widget _buildNavigasiCard(BuildContext context, IconData icon, String title, String subtitle, Color color) {
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      child: ListTile(
        contentPadding: const EdgeInsets.all(16),
        leading: Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(color: color.withOpacity(0.1), borderRadius: BorderRadius.circular(10)),
          child: Icon(icon, color: color),
        ),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text(subtitle),
        trailing: const Icon(Icons.arrow_forward_ios, size: 16),
        onTap: () {},
      ),
    );
  }
}

// ==========================================
// 3. HALAMAN PROFILE (LENGKAP)
// ==========================================
class ProfilePage extends StatelessWidget {
  const ProfilePage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(backgroundColor: Colors.blue, elevation: 0, title: const Text('Profile', style: TextStyle(color: Colors.white))),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 40),
              decoration: const BoxDecoration(
                color: Colors.blue,
                borderRadius: BorderRadius.only(bottomLeft: Radius.circular(40), bottomRight: Radius.circular(40)),
              ),
              child: Column(
                children: [
                  const CircleAvatar(radius: 55, backgroundColor: Colors.white, child: Icon(Icons.person, size: 60, color: Colors.blue)),
                  const SizedBox(height: 16),
                  const Text('Naysila Fanny Rafania Palmintyoso', style: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold)),
                  const Text('Mahasiswa Sistem Informasi', style: TextStyle(color: Colors.white70)),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                children: [
                  _buildProfileOption(Icons.email, 'Email', 'naysilafanny@gmail.com'),
                  _buildProfileOption(Icons.phone, 'Telepon', '083171758688'),
                  _buildProfileOption(Icons.badge, 'NIM', '241011700874'),
                  _buildProfileOption(Icons.school, 'Program Studi', 'Sistem Informasi'),
                  const SizedBox(height: 10),
                  _buildProfileOption(Icons.logout, 'Keluar', 'Logout dari aplikasi', isRed: true),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildProfileOption(IconData icon, String title, String subtitle, {bool isRed = false}) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: ListTile(
        leading: Icon(icon, color: isRed ? Colors.red : Colors.blue),
        title: Text(title, style: TextStyle(fontWeight: FontWeight.bold, color: isRed ? Colors.red : Colors.black87)),
        subtitle: Text(subtitle),
        trailing: const Icon(Icons.arrow_forward_ios, size: 14),
        onTap: () {},
      ),
    );
  }
}