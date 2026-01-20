class Habit {
  final String nama;
  final String frekuensi;
  final int target;
  final String warna;

  int progresHariIni;
  bool isSelesaiHariIni;

  Habit({
    required this.nama,
    required this.frekuensi,
    required this.target,
    required this.warna,
    this.progresHariIni = 0,
    this.isSelesaiHariIni = false,
  });

  // toJson()
  Map<String, dynamic> toJson() {
    return {
      'nama': nama,
      'frekuensi': frekuensi,
      'target': target,
      'warna': warna,
    };
  }

  // fromJson()
  factory Habit.fromJson(Map<String, dynamic> json) {
    return Habit(
      nama: json['nama'],
      frekuensi: json['frekuensi'],
      target: json['target'],
      warna: json['warna'],
    );
  }
}