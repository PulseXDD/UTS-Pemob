import 'package:flutter/material.dart';

class KontakScreen extends StatefulWidget {
  const KontakScreen({super.key});

  @override
  State<KontakScreen> createState() => _KontakScreenState();
}

class _KontakScreenState extends State<KontakScreen> {
  final TextEditingController _searchController = TextEditingController();
  List<Map<String, String>> kontakList = [];
  List<Map<String, String>> filteredList = [];

  @override
  void initState() {
    super.initState();
    kontakList = [
      {'nama': 'Andi Saputra', 'telepon': '081234567890'},
      {'nama': 'Budi Santoso', 'telepon': '081223344556'},
      {'nama': 'Citra Dewi', 'telepon': '081278945612'},
      {'nama': 'Dedi Firmansyah', 'telepon': '081345678901'},
      {'nama': 'Eka Pratiwi', 'telepon': '081332211098'},
      {'nama': 'Fajar Rahman', 'telepon': '081345111222'},
      {'nama': 'Gina Lestari', 'telepon': '081234888999'},
    ];
    filteredList = List.from(kontakList);
  }

  void _searchContact(String query) {
    final results = kontakList
        .where((kontak) =>
            kontak['nama']!.toLowerCase().contains(query.toLowerCase()))
        .toList();
    setState(() => filteredList = results);
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [Color(0xff89f7fe), Color(0xff66a6ff)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: Scaffold(
        backgroundColor: Colors.transparent,
        body: SafeArea(
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.all(12),
                child: TextField(
                  controller: _searchController,
                  decoration: InputDecoration(
                    hintText: 'Cari kontak...',
                    prefixIcon: const Icon(Icons.search),
                    filled: true,
                    fillColor: Colors.white,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(30),
                      borderSide: BorderSide.none,
                    ),
                  ),
                  onChanged: _searchContact,
                ),
              ),
              Expanded(
                child: filteredList.isEmpty
                    ? const Center(
                        child: Text('Tidak ada kontak ditemukan 😅',
                            style: TextStyle(color: Colors.white)),
                      )
                    : ListView.builder(
                        padding: const EdgeInsets.all(8),
                        itemCount: filteredList.length,
                        itemBuilder: (context, index) {
                          final kontak = filteredList[index];
                          return Card(
                            shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(15)),
                            elevation: 4,
                            margin: const EdgeInsets.symmetric(
                                vertical: 6, horizontal: 4),
                            child: ListTile(
                              leading: CircleAvatar(
                                backgroundColor: Colors.blueAccent.shade100,
                                child: Text(
                                  kontak['nama']![0],
                                  style: const TextStyle(
                                      color: Colors.white, fontSize: 18),
                                ),
                              ),
                              title: Text(kontak['nama']!,
                                  style: const TextStyle(
                                      fontWeight: FontWeight.bold)),
                              subtitle: Text(kontak['telepon']!),
                              trailing: const Icon(Icons.call,
                                  color: Colors.greenAccent),
                            ),
                          );
                        },
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
