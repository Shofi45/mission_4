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

  Map<String, dynamic> toJson() => {
    'tanggal': tanggal.toIso8601String(),
    'jumlah': jumlah,
    'isSelesai': isSelesai,
    'catatan': catatan,
  };

  factory DailyRecord.fromJson(Map<String, dynamic> json) {
    return DailyRecord(
      tanggal: DateTime.parse(json['tanggal']),
      jumlah: json['jumlah'],
      isSelesai: json['isSelesai'],
      catatan: json['catatan'],
    );
  }
}
