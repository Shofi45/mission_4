class Habit {
  final String nama;
  final String frekuensi;
  final int target;
  final String warna;

  int progresHariIni;
  bool isSelesaiHariIni;

  // 📝 Review: Bagus banget, properti sudah lengkap untuk kebutuhan dasar! 🌟
  // 💡 Saran: Untuk model yang lebih robust, pertimbangkan pakai 'final' untuk semua field 
  // jika datanya immutable, lalu gunakan kopi objek (copyWith) untuk perubahan state.
  Habit({
    required this.nama,
    required this.frekuensi,
    required this.target,
    required this.warna,
    this.progresHariIni = 0,
    this.isSelesaiHariIni = false,
  });

  // toJson()
  // ⚠️ Kritik & Saran: Jangan lupa simpan 'progresHariIni' dan 'isSelesaiHariIni' ke JSON juga ya! 
  // Kalau tidak, progress user bakal hilang saat aplikasi dibuka kembali. 🔄
  Map<String, dynamic> toJson() {
    return {
      'nama': nama,
      'frekuensi': frekuensi,
      'target': target,
      'warna': warna,
    };
  }

  // fromJson()
  // 🚀 Keren! Penggunaan factory method sudah tepat. 
  // Pastikan key-nya sama persis dengan yang ada di toJson() ya.
  factory Habit.fromJson(Map<String, dynamic> json) {
    return Habit(
      nama: json['nama'],
      frekuensi: json['frekuensi'],
      target: json['target'],
      warna: json['warna'],
    );
  }
}