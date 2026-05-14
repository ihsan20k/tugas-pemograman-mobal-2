import 'package:flutter/material.dart';

import 'home_screen.dart';
import 'form_screen.dart';
import 'profile_screen.dart';

void main() {
  runApp(const MyApp());
  
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Student App',

      theme: ThemeData(
        useMaterial3: true,
        brightness: Brightness.dark,
      ),

      home: const MainPage(),
    );
  }
}

class MainPage extends StatefulWidget {
  const MainPage({super.key});

  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  int selectedIndex = 0;

  // ================= DATA MAHASISWA =================
  List<Map<String, String>> _daftarMahasiswa = [
    {
      'nama': 'Andi Pratama',
      'nim': '2021001',
      'jurusan': 'Teknik Informatika',
    },
    {
      'nama': 'Budi Santoso',
      'nim': '2021002',
      'jurusan': 'Sistem Informasi',
    },
    {
      'nama': 'Citra Dewi',
      'nim': '2021003',
      'jurusan': 'Teknik Informatika',
    },
    {
      'nama': 'Dian Rahayu',
      'nim': '2021004',
      'jurusan': 'Manajemen Informatika',
    },
    {
      'nama': 'Eka Kurniawan',
      'nim': '2021005',
      'jurusan': 'Sistem Informasi',
    },
    {
      'nama': 'Fajar Ramadhan',
      'nim': '2021006',
      'jurusan': 'Teknik Informatika',
    },
    {
      'nama': 'Gita Permata',
      'nim': '2021007',
      'jurusan': 'Sistem Informasi',
    },
    {
      'nama': 'Hendra Wijaya',
      'nim': '2021008',
      'jurusan': 'Teknik Informatika',
    },
    {
      'nama': 'Indra Saputra',
      'nim': '2021009',
      'jurusan': 'Teknik Informatika',
    },
    {
      'nama': 'Joko Susilo',
      'nim': '2021010',
      'jurusan': 'Sistem Informasi',
    },
    {
      'nama': 'Kartika Putri',
      'nim': '2021011',
      'jurusan': 'Manajemen Informatika',
    },
    {
      'nama': 'Lukman Hakim',
      'nim': '2021012',
      'jurusan': 'Teknik Informatika',
    },
    {
      'nama': 'Maya Sari',
      'nim': '2021013',
      'jurusan': 'Sistem Informasi',
    },
  ];

  void _addMahasiswa(Map<String, String> newData) {
    setState(() {
      _daftarMahasiswa.add(newData);
    });
  }

  void changePage(int index) {
    setState(() {
      selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    final pages = [
      HomeScreen(mahasiswa: _daftarMahasiswa),
      FormScreen(onSave: _addMahasiswa),
      const ProfileScreen(),
    ];

    return Scaffold(
      body: IndexedStack(
        index: selectedIndex,
        children: pages,
      ),

      bottomNavigationBar: BottomNavigationBar(
        currentIndex: selectedIndex,
        onTap: changePage,

        backgroundColor: const Color(0xFF0F172A),

        selectedItemColor: Colors.cyan,
        unselectedItemColor: Colors.white54,

        type: BottomNavigationBarType.fixed,

        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Home',
          ),

          BottomNavigationBarItem(
            icon: Icon(Icons.edit_note),
            label: 'Form',
          ),

          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: 'Profil',
          ),
        ],
      ),
    );
  }
}