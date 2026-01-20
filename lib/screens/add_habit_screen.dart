import 'package:flutter/material.dart';
import '../models/habit.dart';

class AddHabitScreen extends StatefulWidget {
  const AddHabitScreen({super.key});

  @override
  _AddHabitScreenState createState() => _AddHabitScreenState();
}

class _AddHabitScreenState extends State<AddHabitScreen> {
  final _formKey = GlobalKey<FormState>();
  String nama = '';
  int target = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 1,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              /// 🔹 JUDUL
              const Center(
                child: Text(
                  "Buat Kebiasaan Baru",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              const SizedBox(height: 8),
              const Center(
                child: Text(
                  "Tambahkan kebiasaan yang ingin kamu bangun setiap hari.",
                  textAlign: TextAlign.center,
                  style: TextStyle(color: Colors.black54),
                ),
              ),

              const SizedBox(height: 24),

              /// 🔹 CARD FORM
              Card(
                elevation: 4,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    children: [

                      /// INPUT NAMA
                      TextFormField(
                        decoration: InputDecoration(
                          labelText: "Nama Kebiasaan",
                          prefixIcon: const Icon(Icons.edit),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        validator: (val) {
                          if (val == null || val.trim().isEmpty) {
                            return "Nama kebiasaan wajib diisi";
                          }
                          return null;
                        },
                        onChanged: (val) => nama = val,
                      ),

                      const SizedBox(height: 16),

                      /// INPUT TARGET
                      TextFormField(
                        decoration: InputDecoration(
                          labelText: "Target Harian",
                          prefixIcon: const Icon(Icons.flag),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        keyboardType: TextInputType.number,
                        validator: (val) {
                          if (val == null || val.isEmpty) {
                            return "Target wajib diisi";
                          }
                          final angka = int.tryParse(val);
                          if (angka == null || angka <= 0) {
                            return "Target harus angka > 0";
                          }
                          return null;
                        },
                        onChanged: (val) => target = int.tryParse(val) ?? 0,
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 28),

              /// 🔹 TOMBOL SIMPAN
              SizedBox(
                width: double.infinity,
                height: 52,
                child: ElevatedButton(
                  onPressed: () {
                    if (_formKey.currentState!.validate()) {
                      final habitBaru = Habit(
                        nama: nama,
                        frekuensi: "Setiap Hari",
                        target: target,
                        warna: "Biru",
                      );

                      Navigator.pop(context, habitBaru);
                    }
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue.shade700,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                    elevation: 4,
                  ),
                  child: const Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      SizedBox(width: 8),
                      Text(
                        "Tambahkan Kebiasaan",
                        style: TextStyle(
                          fontSize: 16,
                          color: Colors.white, // ⚪ teks putih
                        ),
                      ),
                    ],
                  ),

                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}