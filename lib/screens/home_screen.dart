import 'package:flutter/material.dart';
import '../models/habit.dart'; // Pastikan import model ini ada
import '../screens/add_habit_screen.dart';
import '../services/storage_service.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}


class _HomeScreenState extends State<HomeScreen> {
  // Ini adalah "Wadah" untuk menyimpan daftar habit secara sementara
  // 📝 Review: Penggunaan List untuk menampung state sudah benar. 
  // Untuk aplikasi besar, nantinya kamu bisa eksplor State Management seperti Provider atau Bloc! 🏗️
  List<Habit> daftarHabit = [];

  bool sudahMemenuhiTarget(Habit habit) {
    return habit.progresHariIni >= habit.target;
  }

  void hapusHabit(int index) {
    setState(() {
      daftarHabit.removeAt(index);
    });
    // 🌟 Mantap! Integrasi dengan StorageService membuat aplikasi ini terasa "nyata".
    StorageService.saveHabits(daftarHabit);
  }
  void loadHabit() async {
    final data = await StorageService.getHabits();
    setState(() {
      daftarHabit = data;
    });
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("My Habits"),
        backgroundColor: Colors.blueAccent,
      ),
      // Kondisi: Jika daftar kosong tampilkan teks, jika ada isinya tampilkan List
      body: daftarHabit.isEmpty
          ? const Center(
        child: Text("Belum ada habit.\nKlik tombol + untuk menambah.",
            textAlign: TextAlign.center),
      )
          : ListView.builder(
        itemCount: daftarHabit.length,
        itemBuilder: (context, index) {
          final habit = daftarHabit[index];
          final isDone = habit.isSelesaiHariIni;

          return Card(
            elevation: 4,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
            color: isDone ? Colors.grey.shade200 : Colors.white,
            margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [

                  /// 🔹 HEADER (NAMA + AKSI)
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [

                      /// Nama & Progress
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            habit.nama,
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: isDone ? Colors.grey : Colors.black,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            "Progress: ${habit.progresHariIni}/${habit.target}",
                            style: TextStyle(
                              color: isDone ? Colors.grey : Colors.black54,
                            ),
                          ),
                        ],
                      ),

                      /// Tombol + dan Hapus
                      Row(
                        children: [
                          IconButton(
                            icon: const Icon(Icons.add_circle),
                            color: Colors.green,
                            onPressed: (!isDone &&
                                habit.progresHariIni < habit.target)
                                ? () {
                              setState(() {
                                habit.progresHariIni++;
                              });
                              StorageService.saveHabits(daftarHabit);
                            }
                                : null,
                          ),
                          IconButton(
                            icon: const Icon(Icons.delete),
                            color: Colors.red,
                            onPressed: () {
                              hapusHabit(index);
                            },
                          ),
                        ],
                      ),
                    ],
                  ),

                  const SizedBox(height: 12),

                  /// 🔹 PROGRESS BAR
                  LinearProgressIndicator(
                    value: habit.progresHariIni / habit.target,
                    backgroundColor: Colors.grey.shade300,
                    valueColor: AlwaysStoppedAnimation<Color>(
                      isDone ? Colors.grey : Colors.blue,
                    ),
                  ),

                  const SizedBox(height: 12),

                  /// 🔹 TOMBOL SELESAI
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: (!isDone && habit.progresHariIni >= habit.target)
                          ? () {
                        setState(() {
                          habit.isSelesaiHariIni = true;
                        });
                        StorageService.saveHabits(daftarHabit);

                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text("${habit.nama} selesai hari ini 🎉"),
                          ),
                        );
                      }
                          : null,
                      child: const Text("Selesai"),
                    ),
                  ),
                ],
              ),
            ),
          );
        },

      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          // Berpindah ke halaman input dan menunggu data 'habitBaru' kembali
          final Habit? habitBaru = await Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const AddHabitScreen()),
          );

          // Jika user menekan tombol simpan (data tidak null), tambahkan ke list
          if (habitBaru != null) {
            setState(() {
              daftarHabit.add(habitBaru);
            });
            StorageService.saveHabits(daftarHabit);
          }
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}

