class DailyRecord {
  final DateTime tanggal;
  final int jumlah;        // jumlah aktivitas hari ini
  final bool isSelesai;
  final String? catatan;

  DailyRecord({
    required this.tanggal,
    required this.jumlah,
    required this.isSelesai,
    this.catatan,
  });

  // 📝 Review: Mantap! Penggunaan DateTime untuk tanggal sangat tepat. ✨
  Map<String, dynamic> toJson() => {
    'tanggal': tanggal.toIso8601String(),
    'jumlah': jumlah,
    'isSelesai': isSelesai,
    'catatan': catatan,
  };

  // 🚀 Good job! Kamu sudah menghandle parsing DateTime dari String dengan benar. 
  // 💡 Saran: Bisa tambahkan default value untuk 'jumlah' jika di JSON-nya null agar lebih aman. 🛡️
  factory DailyRecord.fromJson(Map<String, dynamic> json) {
    return DailyRecord(
      tanggal: DateTime.parse(json['tanggal']),
      jumlah: json['jumlah'],
      isSelesai: json['isSelesai'],
      catatan: json['catatan'],
    );
  }
}
