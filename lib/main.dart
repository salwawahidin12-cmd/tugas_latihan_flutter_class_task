import 'package:flutter/material.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) => const MaterialApp(
        debugShowCheckedModeBanner: false,
        home: TaskListPage(),
      );
}

// ── CLASS — cetak biru data satu tugas ───────────────────
class Task {
  final String judul;
  final String kategori;
  final bool selesai;
  final int prioritas; // 1 = rendah, 2 = sedang, 3 = tinggi

  // Constructor BIASA
  Task({
    required this.judul,
    required this.kategori,
    this.selesai = false,
    this.prioritas = 1,
  });

  // NAMED CONSTRUCTOR — variasi pembuatan object
  Task.penting(String judul)
      : judul = judul,
        kategori = 'Penting',
        selesai = false,
        prioritas = 3;

  // FACTORY CONSTRUCTOR — biasa dipakai untuk parsing dari JSON/API
  factory Task.dariMap(Map<String, dynamic> map) {
    return Task(
      judul: map['judul'],
      kategori: map['kategori'],
      selesai: map['selesai'] ?? false,
      prioritas: map['prioritas'] ?? 1,
    );
  }

  // Method biasa — logika terkait object ini
  String get labelPrioritas {
    switch (prioritas) {
      case 3:
        return 'Tinggi';
      case 2:
        return 'Sedang';
      default:
        return 'Rendah';
    }
  }
} // <-- Kurung kurawal penutup class Task (Sebelumnya tidak ada)

class TaskListPage extends StatelessWidget {
  const TaskListPage({super.key});

  @override
  Widget build(BuildContext context) {
    // Membuat OBJECT dari class Task dengan 3 cara constructor berbeda
    final List<Task> daftarTugas = [
      Task(
        judul: 'Kerjakan Laporan', 
        kategori: 'Kuliah', 
        prioritas: 2,
      ),
      Task.penting('Bayar UKT'), // named constructor
      Task.dariMap({ // factory constructor — seolah dari API
        'judul': 'Revisi Skripsi',
        'kategori': 'Tugas Akhir',
        'prioritas': 3,
      }),
      Task(
        judul: 'Beli Bahan Praktikum', 
        kategori: 'Kuliah',
      ),
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Daftar Tugas (Studi Kasus Class)'),
      ),
      body: ListView.builder(
        itemCount: daftarTugas.length,
        itemBuilder: (context, index) {
          final task = daftarTugas[index]; // ambil SATU object Task
          return Card(
            margin: const EdgeInsets.symmetric(
              horizontal: 12, 
              vertical: 6,
            ),
            child: ListTile(
              title: Text(task.judul), // akses PROPERTI object
              subtitle: Text(
                '${task.kategori} • Prioritas: ${task.labelPrioritas}',
              ),
              trailing: task.selesai
                  ? const Icon(Icons.check_circle, color: Color.fromARGB(248, 249, 97, 208))
                  : const Icon(Icons.radio_button_unchecked),
            ),
          );
        },
      ),
    );
  }
}