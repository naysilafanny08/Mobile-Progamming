// ============================================================
// MODEL DATA MAHASISWA
// Representasi objek dari baris data di tabel 'mahasiswa'
// Field: id, nim, nama, jurusan, semester, ipk, no_hp, email
// ============================================================
class Mahasiswa {
  int? id;           // Primary key, auto dari database
  String nim;        // Nomor Induk Mahasiswa
  String nama;       // Nama lengkap
  String jurusan;    // Jurusan / Program Studi
  int semester;      // Semester saat ini (1-14)
  double ipk;        // Indeks Prestasi Kumulatif (0.00 - 4.00)
  String noHp;       // Nomor HP
  String email;      // Email mahasiswa

  Mahasiswa({
    this.id,
    required this.nim,
    required this.nama,
    required this.jurusan,
    required this.semester,
    required this.ipk,
    required this.noHp,
    required this.email,
  });

  // Konversi objek Mahasiswa → Map untuk disimpan ke database
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'nim': nim,
      'nama': nama,
      'jurusan': jurusan,
      'semester': semester,
      'ipk': ipk,
      'no_hp': noHp,
      'email': email,
    };
  }

  // Factory: buat objek Mahasiswa dari Map hasil query database
  factory Mahasiswa.fromMap(Map<String, dynamic> map) {
    return Mahasiswa(
      id: map['id'],
      nim: map['nim'],
      nama: map['nama'],
      jurusan: map['jurusan'],
      semester: map['semester'],
      ipk: map['ipk'],
      noHp: map['no_hp'],
      email: map['email'],
    );
  }

  // copyWith: buat salinan dengan beberapa field diubah (untuk UPDATE)
  Mahasiswa copyWith({
    int? id,
    String? nim,
    String? nama,
    String? jurusan,
    int? semester,
    double? ipk,
    String? noHp,
    String? email,
  }) {
    return Mahasiswa(
      id: id ?? this.id,
      nim: nim ?? this.nim,
      nama: nama ?? this.nama,
      jurusan: jurusan ?? this.jurusan,
      semester: semester ?? this.semester,
      ipk: ipk ?? this.ipk,
      noHp: noHp ?? this.noHp,
      email: email ?? this.email,
    );
  }

  @override
  String toString() {
    return 'Mahasiswa{id: $id, nim: $nim, nama: $nama, jurusan: $jurusan, '
        'semester: $semester, ipk: $ipk, noHp: $noHp, email: $email}';
  }
}