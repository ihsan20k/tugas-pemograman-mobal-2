import 'package:flutter/material.dart';

class FormScreen extends StatefulWidget {
  final Function(Map<String, String>) onSave;

  const FormScreen({super.key, required this.onSave});

  @override
  State<FormScreen> createState() => _FormScreenState();
}

class _FormScreenState extends State<FormScreen> {
  // ================= FORM KEY =================
  final _formKey = GlobalKey<FormState>();

  // ================= CONTROLLER =================
  final _namaController = TextEditingController();
  final _nimController = TextEditingController();
  final _emailController = TextEditingController();
  final _teleponController = TextEditingController();

  // ================= JURUSAN OPTIONS =================
  final List<String> _jurusanOptions = [
    'Teknik Informatika',
    'Sistem Informasi',
    'Teknik Elektro',
    'Teknik Sipil',
    'Manajemen',
    'Akuntansi',
  ];
  String? _selectedJurusan;

  // ================= SIMPAN DATA =================
  void _simpanData() {
    if (_formKey.currentState!.validate()) {
      final newData = {
        'nama': _namaController.text,
        'nim': _nimController.text,
        'email': _emailController.text,
        'jurusan': _selectedJurusan!,
        'telepon': _teleponController.text,
      };

      widget.onSave(newData);

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Data berhasil disimpan'),
          backgroundColor: Colors.green,
        ),
      );

      _resetForm();
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Harap lengkapi semua data'),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  // ================= RESET =================
  void _resetForm() {
    _formKey.currentState!.reset();

    _namaController.clear();
    _nimController.clear();
    _emailController.clear();
    _teleponController.clear();

    _selectedJurusan = null;
  }

  @override
  void dispose() {
    _namaController.dispose();
    _nimController.dispose();
    _emailController.dispose();
    _teleponController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,

      appBar: AppBar(
        title: const Text(
          '📝 Pendaftaran Mahasiswa',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),

        backgroundColor: Colors.transparent,
        elevation: 0,
        foregroundColor: Colors.white,
      ),

      extendBodyBehindAppBar: true,

      body: Container(
        width: double.infinity,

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
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(16),

            child: Form(
              key: _formKey,

              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,

                children: [
                  // ================= CARD INFO =================
                  Container(
                    padding: const EdgeInsets.all(16),

                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.1),

                      borderRadius: BorderRadius.circular(16),

                      border: Border.all(
                        color: Colors.white24,
                      ),
                    ),

                    child: const Row(
                      children: [
                        Icon(
                          Icons.info_outline,
                          color: Colors.white,
                        ),

                        SizedBox(width: 10),

                        Expanded(
                          child: Text(
                            'Isi semua data mahasiswa dengan lengkap',
                            style: TextStyle(
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 25),

                  // ================= FIELD =================
                  _buildTextField(
                    controller: _namaController,
                    label: 'Nama Lengkap',
                    hint: 'Contoh: Andi Pratama',
                    icon: Icons.person,

                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Nama tidak boleh kosong';
                      }

                      if (value.length < 3) {
                        return 'Nama minimal 3 karakter';
                      }

                      return null;
                    },
                  ),

                  _buildTextField(
                    controller: _nimController,
                    label: 'NIM',
                    hint: 'Contoh: 2021001',
                    icon: Icons.badge,
                    keyboardType: TextInputType.number,

                    validator: (value) {
                      if (value == null ) {
                        return 'NIM tidak boleh kosong';
                      }

                      if (value.length < 5) {
                        return 'NIM minimal 5 digit';
                      }

                      if (!RegExp(r'^\d+$').hasMatch(value)) {
                        return 'NIM harus berupa angka';
                      }

                      return null;
                    },
                  ),

                  _buildTextField(
                    controller: _emailController,
                    label: 'Email',
                    hint: 'Contoh: mahasiswa@gmail.com',
                    icon: Icons.email,
                    keyboardType: TextInputType.emailAddress,

                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Email tidak boleh kosong';
                      }

                      if (!value.contains('@')) {
                        return 'Format email salah';
                      }

                      return null;
                    },
                  ),

                  Padding(
                    padding: const EdgeInsets.only(bottom: 18),
                    child: DropdownButtonFormField<String>(
                      value: _selectedJurusan,
                      decoration: InputDecoration(
                        labelText: 'Jurusan',
                        hintText: 'Pilih Jurusan',
                        hintStyle: const TextStyle(
                          color: Colors.white54,
                        ),
                        labelStyle: const TextStyle(
                          color: Colors.white,
                        ),
                        prefixIcon: Icon(
                          Icons.school,
                          color: Colors.white,
                        ),
                        filled: true,
                        fillColor: Colors.white.withOpacity(0.08),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(16),
                          borderSide: BorderSide.none,
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(16),
                          borderSide: const BorderSide(
                            color: Colors.cyan,
                            width: 2,
                          ),
                        ),
                        errorBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(16),
                          borderSide: const BorderSide(
                            color: Colors.red,
                          ),
                        ),
                      ),
                      dropdownColor: Colors.black.withOpacity(0.8),
                      style: const TextStyle(
                        color: Colors.white,
                      ),
                      items: _jurusanOptions.map((String value) {
                        return DropdownMenuItem<String>(
                          value: value,
                          child: Text(value),
                        );
                      }).toList(),
                      onChanged: (value) {
                        setState(() {
                          _selectedJurusan = value;
                        });
                      },
                      validator: (value) {
                        if (value == null) {
                          return 'Jurusan tidak boleh kosong';
                        }
                        return null;
                      },
                    ),
                  ),

                  _buildTextField(
                    controller: _teleponController,
                    label: 'No. Telepon',
                    hint: 'Contoh: 08123456789',
                    icon: Icons.phone,
                    keyboardType: TextInputType.phone,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'No. Telepon tidak boleh kosong';
                      }

                      if (!RegExp(r'^\d+$').hasMatch(value)) {
                        return 'No. Telepon harus berupa angka';
                      }

                      return null;
                    },
                  ),

                  const SizedBox(height: 30),

                  // ================= BUTTON SIMPAN =================
                  ElevatedButton.icon(
                    onPressed: _simpanData,

                    icon: const Icon(Icons.save),

                    label: const Text(
                      'SIMPAN DATA',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.cyan,
                      foregroundColor: Colors.black,

                      padding: const EdgeInsets.symmetric(
                        vertical: 16,
                      ),

                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                    ),
                  ),

                  const SizedBox(height: 12),

                  // ================= BUTTON RESET =================
                  OutlinedButton.icon(
                    onPressed: _resetForm,

                    icon: const Icon(Icons.refresh),

                    label: const Text('Reset Form'),

                    style: OutlinedButton.styleFrom(
                      foregroundColor: Colors.white,

                      side: const BorderSide(
                        color: Colors.white54,
                      ),

                      padding: const EdgeInsets.symmetric(
                        vertical: 16,
                      ),

                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  // ================= TEXTFIELD =================
  Widget _buildTextField({
    required TextEditingController controller,
    required String label,
    required String hint,
    required IconData icon,

    TextInputType? keyboardType,

    String? Function(String?)? validator,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 18),

      child: TextFormField(
        controller: controller,
        keyboardType: keyboardType,
        validator: validator,

        style: const TextStyle(
          color: Colors.white,
        ),

        decoration: InputDecoration(
          labelText: label,
          hintText: hint,

          hintStyle: const TextStyle(
            color: Colors.white54,
          ),

          labelStyle: const TextStyle(
            color: Colors.white,
          ),

          prefixIcon: Icon(
            icon,
            color: Colors.white,
          ),

          filled: true,

          fillColor: Colors.white.withOpacity(0.08),

          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
            borderSide: BorderSide.none,
          ),

          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),

            borderSide: const BorderSide(
              color: Colors.cyan,
              width: 2,
            ),
          ),

          errorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),

            borderSide: const BorderSide(
              color: Colors.red,
            ),
          ),
        ),
      ),
    );
  }
}