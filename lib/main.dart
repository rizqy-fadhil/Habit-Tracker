import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Habit Tracker',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal),
        useMaterial3: true,
      ),
      home: const HabitTrackerScreen(),
    );
  }
}

// --- Model Data Habit ---
class Habit {
  String name;
  bool isDone;

  Habit({required this.name, this.isDone = false});
}

// --- Screen Utama ---
class HabitTrackerScreen extends StatefulWidget {
  const HabitTrackerScreen({super.key});

  @override
  State<HabitTrackerScreen> createState() => _HabitTrackerScreenState();
}

class _HabitTrackerScreenState extends State<HabitTrackerScreen> {
  // 1. Daftar Habit Awal
  final List<Habit> _habits = [
    Habit(name: 'Minum air'),
    Habit(name: 'Belajar'),
    Habit(name: 'Olahraga'),
    Habit(name: 'Membaca buku'),
  ];

  final TextEditingController _habitController = TextEditingController();

  // Fungsi untuk Menandai habit selesai/belum
  void _toggleHabit(int index, bool? value) {
    setState(() {
      _habits[index].isDone = value ?? false;
    });
  }

  // Fungsi untuk Menghapus habit
  void _deleteHabit(int index) {
    setState(() {
      _habits.removeAt(index);
    });
  }

  // Fungsi untuk Menambahkan habit baru
  void _addHabit() {
    if (_habitController.text.trim().isNotEmpty) {
      setState(() {
        _habits.add(Habit(name: _habitController.text.trim()));
      });
      _habitController.clear();
      Navigator.of(context).pop(); // Tutup dialog setelah menyimpan
    }
  }

  // Dialog untuk input habit baru
  void _showAddHabitDialog() {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Tambah Habit Baru'),
          content: TextField(
            controller: _habitController,
            decoration: const InputDecoration(
              hintText: 'Misal: Belajar Flutter',
              border: OutlineInputBorder(),
            ),
            autofocus: true,
            onSubmitted: (_) => _addHabit(),
          ),
          actions: [
            TextButton(
              onPressed: () {
                _habitController.clear();
                Navigator.of(context).pop(); // Batal
              },
              child: const Text('Batal'),
            ),
            ElevatedButton(
              onPressed: _addHabit,
              child: const Text('Simpan'),
            ),
          ],
        );
      },
    );
  }

  @override
  void dispose() {
    _habitController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        title: const Text(
          'Habit Tracker',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        elevation: 0,
      ),
      body: _habits.isEmpty
          ? const Center(
              child: Text(
                'Belum ada habit. Yuk tambah baru!',
                style: TextStyle(fontSize: 16, color: Colors.grey),
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: _habits.length,
              itemBuilder: (context, index) {
                final habit = _habits[index];
                return Card(
                  elevation: 2,
                  margin: const EdgeInsets.only(bottom: 12),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: ListTile(
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 8,
                    ),
                    // Checkbox untuk menandai sudah dilakukan
                    leading: Checkbox(
                      value: habit.isDone,
                      onChanged: (value) => _toggleHabit(index, value),
                      activeColor: Colors.teal,
                    ),
                    // Nama habit (Dicoret jika sudah selesai)
                    title: Text(
                      habit.name,
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                        decoration: habit.isDone
                            ? TextDecoration.lineThrough
                            : TextDecoration.none,
                        color: habit.isDone ? Colors.grey : Colors.black87,
                      ),
                    ),
                    // Tombol hapus
                    trailing: IconButton(
                      icon: const Icon(Icons.delete_outline, color: Colors.red),
                      onPressed: () => _deleteHabit(index),
                      tooltip: 'Hapus Habit',
                    ),
                  ),
                );
              },
            ),
      // Tombol tambah (+)
      floatingActionButton: FloatingActionButton(
        onPressed: _showAddHabitDialog,
        tooltip: 'Tambah Habit',
        child: const Icon(Icons.add),
      ),
    );
  }
}