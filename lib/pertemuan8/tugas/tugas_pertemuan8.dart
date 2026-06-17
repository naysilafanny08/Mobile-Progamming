import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'tugas_db_helper.dart';
import 'mahasiswa_model.dart';

// ============================================================
// TUGAS PERTEMUAN 8 - DATABASE AKADEMIK MAHASISWA
// ============================================================
class TugasPertemuan8 extends StatelessWidget {
  const TugasPertemuan8({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Database Akademik',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo),
        useMaterial3: true,
      ),
      home: const MahasiswaPage(),
    );
  }
}

// ============================================================
// HALAMAN UTAMA - LIST MAHASISWA
// ============================================================
class MahasiswaPage extends StatefulWidget {
  const MahasiswaPage({super.key});

  @override
  State<MahasiswaPage> createState() => _MahasiswaPageState();
}

class _MahasiswaPageState extends State<MahasiswaPage> {
  final TugasDbHelper _dbHelper = TugasDbHelper();
  final TextEditingController _searchController = TextEditingController();

  List<Mahasiswa> _listMahasiswa = [];
  bool _isLoading = true;
  int _totalMahasiswa = 0;

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  // Muat semua data dari database
  Future<void> _loadData() async {
    setState(() => _isLoading = true);
    final maps = await _dbHelper.getAllMahasiswa();
    final total = await _dbHelper.countMahasiswa();
    setState(() {
      _listMahasiswa = maps.map((m) => Mahasiswa.fromMap(m)).toList();
      _totalMahasiswa = total;
      _isLoading = false;
    });
  }

  // Cari mahasiswa
  Future<void> _cariMahasiswa(String keyword) async {
    if (keyword.isEmpty) {
      await _loadData();
      return;
    }
    setState(() => _isLoading = true);
    final maps = await _dbHelper.searchMahasiswa(keyword);
    setState(() {
      _listMahasiswa = maps.map((m) => Mahasiswa.fromMap(m)).toList();
      _isLoading = false;
    });
  }

  // Hapus mahasiswa + konfirmasi dialog
  Future<void> _hapusMahasiswa(Mahasiswa mhs) async {
    final konfirmasi = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: const Row(
          children: [
            Icon(Icons.warning_amber_rounded, color: Colors.red),
            SizedBox(width: 8),
            Text('Konfirmasi Hapus'),
          ],
        ),
        content: RichText(
          text: TextSpan(
            style: const TextStyle(color: Colors.black87, fontSize: 14),
            children: [
              const TextSpan(text: 'Yakin ingin menghapus data mahasiswa\n'),
              TextSpan(
                text: mhs.nama,
                style: const TextStyle(
                    fontWeight: FontWeight.bold, color: Colors.indigo),
              ),
              const TextSpan(text: ' (NIM: '),
              TextSpan(
                text: mhs.nim,
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              const TextSpan(text: ')?\n\nData yang dihapus tidak dapat dikembalikan.'),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Batal'),
          ),
          ElevatedButton(
            onPressed: () => Navigator.pop(ctx, true),
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
            child: const Text('Hapus', style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );

    if (konfirmasi == true) {
      await _dbHelper.deleteMahasiswa(mhs.id!);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Data ${mhs.nama} berhasil dihapus'),
            backgroundColor: Colors.red,
            behavior: SnackBarBehavior.floating,
          ),
        );
      }
      await _loadData();
    }
  }

  // Navigasi ke form tambah
  void _keTambah() async {
    await Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const FormMahasiswaPage()),
    );
    await _loadData(); // Refresh setelah kembali
  }

  // Navigasi ke form edit
  void _keEdit(Mahasiswa mhs) async {
    await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => FormMahasiswaPage(mahasiswaEdit: mhs),
      ),
    );
    await _loadData(); // Refresh setelah kembali
  }

  // Navigasi ke halaman detail
  void _keDetail(Mahasiswa mhs) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => DetailMahasiswaPage(mahasiswa: mhs),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        title: const Text(
          'Database Akademik',
          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
        ),
        backgroundColor: Colors.indigo,
        iconTheme: const IconThemeData(color: Colors.white),
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh, color: Colors.white),
            tooltip: 'Refresh',
            onPressed: _loadData,
          ),
        ],
      ),
      body: Column(
        children: [
          // ── Header statistik ──────────────────────────────
          Container(
            width: double.infinity,
            decoration: const BoxDecoration(
              color: Colors.indigo,
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(24),
                bottomRight: Radius.circular(24),
              ),
            ),
            padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
            child: Row(
              children: [
                const Icon(Icons.school, color: Colors.white70, size: 32),
                const SizedBox(width: 12),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Total Mahasiswa Terdaftar',
                      style: TextStyle(color: Colors.white70, fontSize: 12),
                    ),
                    Text(
                      '$_totalMahasiswa Mahasiswa',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),

          // ── Search Bar ────────────────────────────────────
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: TextField(
              controller: _searchController,
              onChanged: _cariMahasiswa,
              decoration: InputDecoration(
                hintText: 'Cari nama, NIM, atau jurusan...',
                prefixIcon: const Icon(Icons.search, color: Colors.indigo),
                suffixIcon: _searchController.text.isNotEmpty
                    ? IconButton(
                        icon: const Icon(Icons.clear),
                        onPressed: () {
                          _searchController.clear();
                          _loadData();
                        },
                      )
                    : null,
                filled: true,
                fillColor: Colors.white,
                contentPadding: const EdgeInsets.symmetric(vertical: 0),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide(color: Colors.grey.shade300),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: const BorderSide(color: Colors.indigo),
                ),
              ),
            ),
          ),
          const SizedBox(height: 8),

          // Keterangan jumlah hasil
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Row(
              children: [
                Text(
                  'Menampilkan ${_listMahasiswa.length} data',
                  style: TextStyle(
                    color: Colors.grey[600],
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 4),

          // ── List Mahasiswa ────────────────────────────────
          Expanded(
            child: _isLoading
                ? const Center(
                    child: CircularProgressIndicator(color: Colors.indigo),
                  )
                : _listMahasiswa.isEmpty
                    ? _buildEmptyState()
                    : ListView.builder(
                        padding: const EdgeInsets.fromLTRB(16, 4, 16, 80),
                        itemCount: _listMahasiswa.length,
                        itemBuilder: (ctx, i) =>
                            _buildCardMahasiswa(_listMahasiswa[i]),
                      ),
          ),
        ],
      ),

      // Tombol tambah data baru
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _keTambah,
        backgroundColor: Colors.indigo,
        icon: const Icon(Icons.person_add, color: Colors.white),
        label: const Text(
          'Tambah Mahasiswa',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
      ),
    );
  }

  // Widget empty state (tidak ada data)
  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.people_outline, size: 80, color: Colors.grey[350]),
          const SizedBox(height: 16),
          Text(
            'Belum ada data mahasiswa',
            style: TextStyle(
              fontSize: 16,
              color: Colors.grey[500],
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Tekan tombol + untuk menambahkan data',
            style: TextStyle(fontSize: 13, color: Colors.grey[400]),
          ),
        ],
      ),
    );
  }

  // Widget card satu mahasiswa
  Widget _buildCardMahasiswa(Mahasiswa mhs) {
    // Warna avatar berdasarkan semester
    final Color avatarColor =
        mhs.semester <= 2 ? Colors.green :
        mhs.semester <= 4 ? Colors.blue :
        mhs.semester <= 6 ? Colors.orange : Colors.purple;

    return Card(
      margin: const EdgeInsets.only(bottom: 10),
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      child: InkWell(
        borderRadius: BorderRadius.circular(14),
        onTap: () => _keDetail(mhs),
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Row(
            children: [
              // Avatar inisial nama
              CircleAvatar(
                radius: 26,
                backgroundColor: avatarColor.withOpacity(0.15),
                child: Text(
                  mhs.nama.isNotEmpty
                      ? mhs.nama[0].toUpperCase()
                      : '?',
                  style: TextStyle(
                    color: avatarColor,
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              const SizedBox(width: 14),

              // Info mahasiswa
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      mhs.nama,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 15,
                      ),
                    ),
                    const SizedBox(height: 3),
                    Text(
                      'NIM: ${mhs.nim}',
                      style: TextStyle(
                        color: Colors.grey[600],
                        fontSize: 13,
                      ),
                    ),
                    const SizedBox(height: 3),
                    Row(
                      children: [
                        _buildChip(
                          mhs.jurusan,
                          Colors.indigo.shade50,
                          Colors.indigo,
                        ),
                        const SizedBox(width: 6),
                        _buildChip(
                          'Sem ${mhs.semester}',
                          avatarColor.withOpacity(0.1),
                          avatarColor,
                        ),
                        const SizedBox(width: 6),
                        _buildChip(
                          'IPK ${mhs.ipk.toStringAsFixed(2)}',
                          Colors.amber.shade50,
                          Colors.amber.shade700,
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              // Tombol aksi
              Column(
                children: [
                  IconButton(
                    icon: const Icon(Icons.edit_outlined,
                        color: Colors.indigo, size: 20),
                    tooltip: 'Edit',
                    onPressed: () => _keEdit(mhs),
                    constraints: const BoxConstraints(),
                    padding: const EdgeInsets.all(6),
                  ),
                  IconButton(
                    icon: const Icon(Icons.delete_outline,
                        color: Colors.red, size: 20),
                    tooltip: 'Hapus',
                    onPressed: () => _hapusMahasiswa(mhs),
                    constraints: const BoxConstraints(),
                    padding: const EdgeInsets.all(6),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Widget chip kecil label
  Widget _buildChip(String label, Color bg, Color textColor) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 3),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        label,
        style: TextStyle(
          fontSize: 10,
          color: textColor,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}

// ============================================================
// HALAMAN FORM — TAMBAH & EDIT MAHASISWA
// Digunakan untuk dua mode: tambah baru dan edit existing
// ============================================================
class FormMahasiswaPage extends StatefulWidget {
  final Mahasiswa? mahasiswaEdit; // null = mode tambah, isi = mode edit

  const FormMahasiswaPage({super.key, this.mahasiswaEdit});

  @override
  State<FormMahasiswaPage> createState() => _FormMahasiswaPageState();
}

class _FormMahasiswaPageState extends State<FormMahasiswaPage> {
  final TugasDbHelper _dbHelper = TugasDbHelper();
  final _formKey = GlobalKey<FormState>(); // untuk validasi form

  // Controller semua field
  final _nimCtrl = TextEditingController();
  final _namaCtrl = TextEditingController();
  final _noHpCtrl = TextEditingController();
  final _emailCtrl = TextEditingController();
  final _ipkCtrl = TextEditingController();

  // Dropdown value
  String? _jurusanDipilih;
  int _semesterDipilih = 1;
  bool _isSaving = false;

  // Pilihan jurusan
  final List<String> _daftarJurusan = [
    'Teknik Informatika',
    'Sistem Informasi',
    'Teknik Komputer',
    'Ilmu Komputer',
    'Teknologi Informasi',
    'Manajemen Informatika',
    'Teknik Elektro',
    'Teknik Sipil',
    'Manajemen',
    'Akuntansi',
  ];

  bool get _isEditMode => widget.mahasiswaEdit != null;

  @override
  void initState() {
    super.initState();
    // Kalau edit mode, isi semua field dengan data existing
    if (_isEditMode) {
      final mhs = widget.mahasiswaEdit!;
      _nimCtrl.text = mhs.nim;
      _namaCtrl.text = mhs.nama;
      _jurusanDipilih = mhs.jurusan;
      _semesterDipilih = mhs.semester;
      _ipkCtrl.text = mhs.ipk.toString();
      _noHpCtrl.text = mhs.noHp;
      _emailCtrl.text = mhs.email;
    }
  }

  @override
  void dispose() {
    _nimCtrl.dispose();
    _namaCtrl.dispose();
    _noHpCtrl.dispose();
    _emailCtrl.dispose();
    _ipkCtrl.dispose();
    super.dispose();
  }

  // Simpan data (INSERT atau UPDATE)
  Future<void> _simpan() async {
    // Validasi semua field
    if (!_formKey.currentState!.validate()) return;
    if (_jurusanDipilih == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('⚠️ Jurusan harus dipilih!'),
          backgroundColor: Colors.orange,
        ),
      );
      return;
    }

    setState(() => _isSaving = true);

    try {
      final data = Mahasiswa(
        id: _isEditMode ? widget.mahasiswaEdit!.id : null,
        nim: _nimCtrl.text.trim(),
        nama: _namaCtrl.text.trim(),
        jurusan: _jurusanDipilih!,
        semester: _semesterDipilih,
        ipk: double.parse(_ipkCtrl.text.trim()),
        noHp: _noHpCtrl.text.trim(),
        email: _emailCtrl.text.trim(),
      );

      if (_isEditMode) {
        await _dbHelper.updateMahasiswa(data.toMap());
      } else {
        await _dbHelper.insertMahasiswa(data.toMap());
      }

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              _isEditMode
                  ? '✅ Data ${data.nama} berhasil diupdate!'
                  : '✅ Data ${data.nama} berhasil disimpan!',
            ),
            backgroundColor: Colors.green,
            behavior: SnackBarBehavior.floating,
          ),
        );
        Navigator.pop(context); // Kembali ke list
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('❌ Gagal menyimpan: $e'),
            backgroundColor: Colors.red,
          ),
        );
      }
    } finally {
      if (mounted) setState(() => _isSaving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        title: Text(
          _isEditMode ? 'Edit Data Mahasiswa' : 'Tambah Mahasiswa Baru',
          style: const TextStyle(
              fontWeight: FontWeight.bold, color: Colors.white),
        ),
        backgroundColor: Colors.indigo,
        iconTheme: const IconThemeData(color: Colors.white),
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // ── Banner judul form ─────────────────────────
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.indigo,
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Row(
                  children: [
                    const Icon(Icons.person_pin,
                        color: Colors.white70, size: 40),
                    const SizedBox(width: 14),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          _isEditMode
                              ? 'Form Edit Mahasiswa'
                              : 'Form Pendaftaran Mahasiswa',
                          style: const TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                          ),
                        ),
                        Text(
                          _isEditMode
                              ? 'Ubah data mahasiswa yang diperlukan'
                              : 'Isi semua data dengan benar dan lengkap',
                          style: const TextStyle(
                              color: Colors.white70, fontSize: 12),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),

              // ── SEKSI DATA IDENTITAS ──────────────────────
              _buildSectionTitle('📋 Data Identitas'),
              const SizedBox(height: 10),

              // Field NIM
              _buildTextFormField(
                controller: _nimCtrl,
                label: 'NIM (Nomor Induk Mahasiswa)',
                icon: Icons.badge_outlined,
                hint: 'Contoh: 2024001001',
                inputType: TextInputType.number,
                inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                validator: (v) {
                  if (v == null || v.trim().isEmpty) return 'NIM wajib diisi';
                  if (v.trim().length < 8) return 'NIM minimal 8 digit';
                  return null;
                },
              ),
              const SizedBox(height: 12),

              // Field Nama
              _buildTextFormField(
                controller: _namaCtrl,
                label: 'Nama Lengkap',
                icon: Icons.person_outline,
                hint: 'Contoh: Budi Santoso',
                inputType: TextInputType.name,
                validator: (v) {
                  if (v == null || v.trim().isEmpty) return 'Nama wajib diisi';
                  if (v.trim().length < 3) return 'Nama minimal 3 karakter';
                  return null;
                },
              ),
              const SizedBox(height: 20),

              // ── SEKSI DATA AKADEMIK ───────────────────────
              _buildSectionTitle('🎓 Data Akademik'),
              const SizedBox(height: 10),

              // Dropdown Jurusan
              DropdownButtonFormField<String>(
                value: _jurusanDipilih,
                decoration: InputDecoration(
                  labelText: 'Program Studi / Jurusan',
                  prefixIcon: const Icon(Icons.account_balance_outlined,
                      color: Colors.indigo),
                  border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12)),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide(color: Colors.grey.shade400),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide:
                        const BorderSide(color: Colors.indigo, width: 2),
                  ),
                  filled: true,
                  fillColor: Colors.white,
                ),
                hint: const Text('Pilih Jurusan'),
                items: _daftarJurusan
                    .map((j) => DropdownMenuItem(value: j, child: Text(j)))
                    .toList(),
                onChanged: (val) => setState(() => _jurusanDipilih = val),
                validator: (v) =>
                    v == null ? 'Jurusan wajib dipilih' : null,
              ),
              const SizedBox(height: 12),

              // Semester - pakai slider + tampilan angka
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Colors.grey.shade400),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        const Icon(Icons.calendar_today_outlined,
                            color: Colors.indigo, size: 20),
                        const SizedBox(width: 8),
                        const Text('Semester',
                            style: TextStyle(fontSize: 16)),
                        const Spacer(),
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 16, vertical: 6),
                          decoration: BoxDecoration(
                            color: Colors.indigo,
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Text(
                            'Semester $_semesterDipilih',
                            style: const TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ],
                    ),
                    Slider(
                      value: _semesterDipilih.toDouble(),
                      min: 1,
                      max: 14,
                      divisions: 13,
                      activeColor: Colors.indigo,
                      label: 'Semester $_semesterDipilih',
                      onChanged: (val) =>
                          setState(() => _semesterDipilih = val.toInt()),
                    ),
                    const Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text('1', style: TextStyle(color: Colors.grey, fontSize: 11)),
                        Text('14', style: TextStyle(color: Colors.grey, fontSize: 11)),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 12),

              // Field IPK
              _buildTextFormField(
                controller: _ipkCtrl,
                label: 'IPK (Indeks Prestasi Kumulatif)',
                icon: Icons.stars_outlined,
                hint: 'Contoh: 3.75',
                inputType: const TextInputType.numberWithOptions(decimal: true),
                validator: (v) {
                  if (v == null || v.trim().isEmpty) return 'IPK wajib diisi';
                  final ipk = double.tryParse(v.trim());
                  if (ipk == null) return 'Format IPK tidak valid';
                  if (ipk < 0 || ipk > 4) return 'IPK harus antara 0.00 - 4.00';
                  return null;
                },
              ),
              const SizedBox(height: 20),

              // ── SEKSI KONTAK ──────────────────────────────
              _buildSectionTitle('📱 Data Kontak'),
              const SizedBox(height: 10),

              // Field No HP
              _buildTextFormField(
                controller: _noHpCtrl,
                label: 'Nomor HP / WhatsApp',
                icon: Icons.phone_outlined,
                hint: 'Contoh: 08123456789',
                inputType: TextInputType.phone,
                inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                validator: (v) {
                  if (v == null || v.trim().isEmpty) return 'No HP wajib diisi';
                  if (v.trim().length < 10) return 'No HP minimal 10 digit';
                  return null;
                },
              ),
              const SizedBox(height: 12),

              // Field Email
              _buildTextFormField(
                controller: _emailCtrl,
                label: 'Alamat Email',
                icon: Icons.email_outlined,
                hint: 'Contoh: budi@student.ac.id',
                inputType: TextInputType.emailAddress,
                validator: (v) {
                  if (v == null || v.trim().isEmpty) return 'Email wajib diisi';
                  if (!v.contains('@') || !v.contains('.')) {
                    return 'Format email tidak valid';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 28),

              // ── TOMBOL SIMPAN ────────────────────────────
              SizedBox(
                height: 52,
                child: ElevatedButton.icon(
                  onPressed: _isSaving ? null : _simpan,
                  icon: _isSaving
                      ? const SizedBox(
                          width: 18,
                          height: 18,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            color: Colors.white,
                          ),
                        )
                      : Icon(_isEditMode ? Icons.save : Icons.check_circle),
                  label: Text(
                    _isSaving
                        ? 'Menyimpan...'
                        : _isEditMode
                            ? 'Update Data'
                            : 'Simpan Data Mahasiswa',
                    style: const TextStyle(
                        fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.indigo,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12)),
                    elevation: 2,
                  ),
                ),
              ),
              const SizedBox(height: 12),

              // Tombol batal
              SizedBox(
                height: 48,
                child: OutlinedButton.icon(
                  onPressed: () => Navigator.pop(context),
                  icon: const Icon(Icons.arrow_back),
                  label: const Text('Batal / Kembali'),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: Colors.indigo,
                    side: const BorderSide(color: Colors.indigo),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12)),
                  ),
                ),
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }

  // ── Helper: judul seksi form ──
  Widget _buildSectionTitle(String title) {
    return Row(
      children: [
        Text(
          title,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 15,
            color: Colors.indigo,
          ),
        ),
        const SizedBox(width: 8),
        Expanded(child: Divider(color: Colors.indigo.shade100)),
      ],
    );
  }

  // ── Helper: TextFormField standar ──
  Widget _buildTextFormField({
    required TextEditingController controller,
    required String label,
    required IconData icon,
    required String hint,
    required TextInputType inputType,
    required String? Function(String?) validator,
    List<TextInputFormatter>? inputFormatters,
  }) {
    return TextFormField(
      controller: controller,
      keyboardType: inputType,
      inputFormatters: inputFormatters,
      validator: validator,
      decoration: InputDecoration(
        labelText: label,
        hintText: hint,
        prefixIcon: Icon(icon, color: Colors.indigo),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: Colors.grey.shade400),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: Colors.indigo, width: 2),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: Colors.red),
        ),
        filled: true,
        fillColor: Colors.white,
      ),
    );
  }
}

// ============================================================
// HALAMAN DETAIL MAHASISWA
// Tampilkan semua info lengkap satu mahasiswa
// ============================================================
class DetailMahasiswaPage extends StatelessWidget {
  final Mahasiswa mahasiswa;

  const DetailMahasiswaPage({super.key, required this.mahasiswa});

  @override
  Widget build(BuildContext context) {
    // Warna IPK
    final Color ipkColor = mahasiswa.ipk >= 3.5
        ? Colors.green
        : mahasiswa.ipk >= 3.0
            ? Colors.blue
            : mahasiswa.ipk >= 2.5
                ? Colors.orange
                : Colors.red;

    final String ipkLabel = mahasiswa.ipk >= 3.5
        ? 'Cumlaude'
        : mahasiswa.ipk >= 3.0
            ? 'Sangat Memuaskan'
            : mahasiswa.ipk >= 2.5
                ? 'Memuaskan'
                : 'Cukup';

    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        title: const Text(
          'Detail Mahasiswa',
          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
        ),
        backgroundColor: Colors.indigo,
        iconTheme: const IconThemeData(color: Colors.white),
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // ── Kartu avatar & nama ───────────────────────
            Card(
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16)),
              elevation: 3,
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  children: [
                    CircleAvatar(
                      radius: 40,
                      backgroundColor: Colors.indigo.shade100,
                      child: Text(
                        mahasiswa.nama.isNotEmpty
                            ? mahasiswa.nama[0].toUpperCase()
                            : '?',
                        style: const TextStyle(
                          fontSize: 36,
                          color: Colors.indigo,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      mahasiswa.nama,
                      style: const TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'NIM: ${mahasiswa.nim}',
                      style: TextStyle(
                        color: Colors.grey[600],
                        fontSize: 15,
                      ),
                    ),
                    const SizedBox(height: 10),
                    // Badge IPK
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 16, vertical: 8),
                      decoration: BoxDecoration(
                        color: ipkColor.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(color: ipkColor.withOpacity(0.4)),
                      ),
                      child: Text(
                        'IPK ${mahasiswa.ipk.toStringAsFixed(2)} — $ipkLabel',
                        style: TextStyle(
                          color: ipkColor,
                          fontWeight: FontWeight.bold,
                          fontSize: 14,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 14),

            // ── Kartu info akademik ───────────────────────
            _buildInfoCard('🎓 Informasi Akademik', [
              _buildInfoRow(Icons.account_balance_outlined, 'Program Studi',
                  mahasiswa.jurusan),
              _buildInfoRow(Icons.calendar_today_outlined, 'Semester',
                  'Semester ${mahasiswa.semester}'),
              _buildInfoRow(
                  Icons.stars_outlined,
                  'IPK',
                  '${mahasiswa.ipk.toStringAsFixed(2)} / 4.00 ($ipkLabel)'),
            ]),
            const SizedBox(height: 12),

            // ── Kartu info kontak ─────────────────────────
            _buildInfoCard('📱 Informasi Kontak', [
              _buildInfoRow(
                  Icons.phone_outlined, 'No HP', mahasiswa.noHp),
              _buildInfoRow(
                  Icons.email_outlined, 'Email', mahasiswa.email),
            ]),
            const SizedBox(height: 12),

            // ── Kartu info sistem ─────────────────────────
            _buildInfoCard('🗃️ Informasi Sistem', [
              _buildInfoRow(
                  Icons.tag, 'ID Database', '#${mahasiswa.id}'),
            ]),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoCard(String title, List<Widget> rows) {
    return Card(
      shape:
          RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title,
                style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 15,
                    color: Colors.indigo)),
            const Divider(height: 20),
            ...rows,
          ],
        ),
      ),
    );
  }

  Widget _buildInfoRow(IconData icon, String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        children: [
          Icon(icon, size: 18, color: Colors.indigo),
          const SizedBox(width: 10),
          Text('$label: ',
              style: TextStyle(
                  color: Colors.grey[600], fontSize: 13)),
          Expanded(
            child: Text(
              value,
              style: const TextStyle(
                  fontWeight: FontWeight.w600, fontSize: 13),
            ),
          ),
        ],
      ),
    );
  }
}