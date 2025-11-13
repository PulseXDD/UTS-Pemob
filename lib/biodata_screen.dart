import 'package:flutter/material.dart';

class BiodataScreen extends StatefulWidget {
  const BiodataScreen({super.key});

  @override
  State<BiodataScreen> createState() => _BiodataScreenState();
}

class _BiodataScreenState extends State<BiodataScreen>
    with AutomaticKeepAliveClientMixin {
  final _formKey = GlobalKey<FormState>();
  bool _isEditing = false;

  String _nama = 'Nama Anda';
  String _nim = '1234567890';
  String _gender = 'Laki-laki';
  String _prodi = 'Informatika';
  DateTime _tglLahir = DateTime(2000, 1, 1);

  late TextEditingController _namaController;
  late TextEditingController _nimController;

  final List<String> _listProdi = [
    'Informatika',
    'Sistem Informasi',
    'Teknik Komputer',
    'Teknik Elektro'
  ];

  @override
  void initState() {
    super.initState();
    _namaController = TextEditingController(text: _nama);
    _nimController = TextEditingController(text: _nim);
  }

  @override
  void dispose() {
    _namaController.dispose();
    _nimController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [Color(0xffa8edea), Color(0xfffed6e3)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: Scaffold(
        backgroundColor: Colors.transparent,
        body: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Card(
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
              elevation: 6,
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Form(
                  key: _formKey,
                  child: Column(
                    children: [
                      const CircleAvatar(
                        radius: 60,
                        backgroundImage: AssetImage('assets/images/profile.jpg'),
                      ),
                      const SizedBox(height: 12),
                      Text(_nama,
                          style: const TextStyle(
                              fontSize: 22, fontWeight: FontWeight.bold)),
                      Text('NIM: $_nim',
                          style: const TextStyle(fontSize: 16, color: Colors.black54)),
                      const SizedBox(height: 20),
                      TextFormField(
                        controller: _namaController,
                        enabled: _isEditing,
                        decoration: const InputDecoration(
                          labelText: 'Nama Lengkap',
                          border: OutlineInputBorder(),
                          prefixIcon: Icon(Icons.person),
                        ),
                      ),
                      const SizedBox(height: 12),
                      TextFormField(
                        controller: _nimController,
                        enabled: _isEditing,
                        decoration: const InputDecoration(
                          labelText: 'NIM',
                          border: OutlineInputBorder(),
                          prefixIcon: Icon(Icons.numbers),
                        ),
                        keyboardType: TextInputType.number,
                      ),
                      const SizedBox(height: 12),
                      DropdownButtonFormField<String>(
                        value: _prodi,
                        decoration: const InputDecoration(
                          labelText: 'Program Studi',
                          border: OutlineInputBorder(),
                          prefixIcon: Icon(Icons.school),
                        ),
                        items: _listProdi
                            .map((p) =>
                                DropdownMenuItem(value: p, child: Text(p)))
                            .toList(),
                        onChanged: _isEditing
                            ? (v) => setState(() => _prodi = v!)
                            : null,
                      ),
                      const SizedBox(height: 12),
                      Column(
                        children: [
                          RadioListTile<String>(
                            title: const Text('Laki-laki'),
                            value: 'Laki-laki',
                            groupValue: _gender,
                            onChanged:
                                _isEditing ? (v) => setState(() => _gender = v!) : null,
                          ),
                          RadioListTile<String>(
                            title: const Text('Perempuan'),
                            value: 'Perempuan',
                            groupValue: _gender,
                            onChanged:
                                _isEditing ? (v) => setState(() => _gender = v!) : null,
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                                'Tanggal Lahir: ${_tglLahir.toLocal().toString().split(' ')[0]}'),
                          ),
                          ElevatedButton.icon(
                            onPressed: _isEditing
                                ? () async {
                                    DateTime? picked = await showDatePicker(
                                      context: context,
                                      initialDate: _tglLahir,
                                      firstDate: DateTime(1990),
                                      lastDate: DateTime.now(),
                                    );
                                    if (picked != null) {
                                      setState(() => _tglLahir = picked);
                                    }
                                  }
                                : null,
                            icon: const Icon(Icons.calendar_today),
                            label: const Text('Pilih'),
                          ),
                        ],
                      ),
                      const SizedBox(height: 20),
                      ElevatedButton.icon(
                        style: ElevatedButton.styleFrom(
                            backgroundColor:
                                _isEditing ? Colors.green : Colors.blueAccent),
                        onPressed: () {
                          if (_isEditing) {
                            setState(() {
                              _nama = _namaController.text;
                              _nim = _nimController.text;
                            });
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(content: Text('Perubahan disimpan')),
                            );
                          }
                          setState(() => _isEditing = !_isEditing);
                        },
                        icon: Icon(_isEditing ? Icons.check : Icons.edit),
                        label: Text(_isEditing ? 'Simpan' : 'Edit'),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  @override
  bool get wantKeepAlive => true;
}
