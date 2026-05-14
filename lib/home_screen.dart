import 'package:flutter/material.dart';

import 'detail_screen.dart';

class HomeScreen extends StatelessWidget {
  final List<Map<String, String>> mahasiswa;

  const HomeScreen({super.key, required this.mahasiswa});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,

      appBar: AppBar(
        title: const Text(
          '🎓 Student App',
          style: TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),

        backgroundColor: Colors.transparent,
        elevation: 0,
        foregroundColor: Colors.white,
      ),

      extendBodyBehindAppBar: true,

      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,

            colors: [
              Color(0xFF0F172A),
              Color(0xFF1E3A8A),
              Color(0xFF312E81),
            ],
          ),
        ),

        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(16),

            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,

              children: [
                // ================= TITLE =================
                const Text(
                  'Dashboard Mahasiswa',

                  style: TextStyle(
                    fontSize: 26,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),

                const SizedBox(height: 8),

                const Text(
                  'Pantau data mahasiswa aktif kampus',

                  style: TextStyle(
                    color: Colors.white70,
                    fontSize: 15,
                  ),
                ),

                const SizedBox(height: 25),

                // ================= STATISTIK =================
                Row(
                  children: [
                    Expanded(
                      child: _statCard(
                        'Total',
                        '${mahasiswa.length}',
                        Icons.groups,
                        Colors.cyan,
                      ),
                    ),

                    const SizedBox(width: 15),

                    Expanded(
                      child: _statCard(
                        'Aktif',
                        mahasiswa.length.toString(),
                        Icons.check_circle,
                        Colors.greenAccent,
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 30),

                // ================= TITLE LIST =================
                const Text(
                  'Daftar Mahasiswa',

                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 15),

                // ================= LIST MAHASISWA =================
                Expanded(
                  child: ListView.builder(
                    itemCount: mahasiswa.length,

                    itemBuilder: (context, index) {
                      final data = mahasiswa[index];

                      return _studentCard(
                        context,
                        data,
                        index,
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // ================= CARD STATISTIK =================
  Widget _statCard(
    String title,
    String value,
    IconData icon,
    Color color,
  ) {
    return Container(
      padding: const EdgeInsets.all(18),

      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.08),

        borderRadius: BorderRadius.circular(18),

        border: Border.all(
          color: Colors.white24,
        ),
      ),

      child: Column(
        children: [
          Icon(
            icon,
            color: color,
            size: 35,
          ),

          const SizedBox(height: 10),

          Text(
            value,

            style: TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.bold,
              color: color,
            ),
          ),

          const SizedBox(height: 5),

          Text(
            title,

            style: const TextStyle(
              color: Colors.white70,
            ),
          ),
        ],
      ),
    );
  }

  // ================= CARD MAHASISWA =================
  Widget _studentCard(
    BuildContext context,
    Map<String, String> data,
    int index,
  ) {
    final colors = [
      Colors.cyan,
      Colors.orange,
      Colors.green,
      Colors.purple,
      Colors.red,
    ];

    return Container(
      margin: const EdgeInsets.only(bottom: 14),

      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.08),

        borderRadius: BorderRadius.circular(18),

        border: Border.all(
          color: Colors.white24,
        ),
      ),

      child: ListTile(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => DetailScreen(mahasiswa: data),
            ),
          );
        },
        contentPadding: const EdgeInsets.all(12),

        leading: CircleAvatar(
          radius: 28,

          backgroundColor: colors[index % colors.length],

          child: Text(
            data['nama']![0],

            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),

        title: Text(
          data['nama']!,

          style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),

        subtitle: Padding(
          padding: const EdgeInsets.only(top: 6),

          child: Text(
            'NIM: ${data['nim']}\n${data['jurusan']}',

            style: const TextStyle(
              color: Colors.white70,
            ),
          ),
        ),

        trailing: const Icon(
          Icons.arrow_forward_ios,
          color: Colors.white70,
          size: 18,
        ),
      ),
    );
  }
}