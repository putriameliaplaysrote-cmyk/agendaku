import 'package:flutter/material.dart';
import '../models/agenda_item.dart';
import 'detail_screen.dart';
import 'login_screen.dart';

class BerandaAgendaScreen extends StatefulWidget {
  final String emailUser;
  const BerandaAgendaScreen({super.key, required this.emailUser});

  @override
  State<BerandaAgendaScreen> createState() => _BerandaAgendaScreenState();
}

class _BerandaAgendaScreenState extends State<BerandaAgendaScreen> {
  int _navIndex = 0;
  int _filterIndex = 0;

  final List<AgendaItem> _daftarAgenda = [
    AgendaItem(
      id: 'a1',
      judul: 'Menyiapkan Screenshot Dokumentasi',
      topik: 'Pemrograman Mobile',
      tenggat: 'Hari ini, 19:00',
      catatan: 'Ambil gambar halaman login, daftar, detail, dan profil.',
      selesai: false,
    ),
    AgendaItem(
      id: 'a2',
      judul: 'Review Struktur Model & Widget',
      topik: 'Rekayasa Perangkat Lunak',
      tenggat: 'Besok, 10:00',
      catatan: 'Pastikan alur navigasi antar halaman berjalan lancar.',
      selesai: true,
    ),
    AgendaItem(
      id: 'a3',
      judul: 'Merapikan Laporan Akhir',
      topik: 'Dokumentasi Proyek',
      tenggat: 'Lusa, 15:00',
      catatan: 'Cek kembali judul halaman dan keterangan fitur.',
      selesai: false,
    ),
  ];

  Future<void> _dialogTambahAgenda() async {
    final judulCtrl = TextEditingController();
    final topikCtrl = TextEditingController(text: 'Kuliah');
    final tenggatCtrl = TextEditingController(text: 'Besok, 16:00');
    final catatanCtrl = TextEditingController();

    final AgendaItem? hasilBaru = await showDialog<AgendaItem>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Tambah Agenda'),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: judulCtrl,
                decoration: const InputDecoration(labelText: 'Judul Agenda'),
              ),
              const SizedBox(height: 8),
              TextField(
                controller: topikCtrl,
                decoration: const InputDecoration(labelText: 'Topik / Mata Kuliah'),
              ),
              const SizedBox(height: 8),
              TextField(
                controller: tenggatCtrl,
                decoration: const InputDecoration(labelText: 'Waktu / Tenggat'),
              ),
              const SizedBox(height: 8),
              TextField(
                controller: catatanCtrl,
                decoration: const InputDecoration(labelText: 'Catatan'),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Batal'),
          ),
          FilledButton(
            onPressed: () {
              final judul = judulCtrl.text.trim();
              if (judul.isEmpty) return;
              Navigator.pop(
                ctx,
                AgendaItem(
                  id: DateTime.now().microsecondsSinceEpoch.toString(),
                  judul: judul,
                  topik: topikCtrl.text.trim().isEmpty
                      ? 'Umum'
                      : topikCtrl.text.trim(),
                  tenggat: tenggatCtrl.text.trim().isEmpty
                      ? 'Belum diatur'
                      : tenggatCtrl.text.trim(),
                  catatan: catatanCtrl.text.trim().isEmpty
                      ? 'Tidak ada catatan tambahan.'
                      : catatanCtrl.text.trim(),
                ),
              );
            },
            child: const Text('Simpan'),
          ),
        ],
      ),
    );

    judulCtrl.dispose();
    topikCtrl.dispose();
    tenggatCtrl.dispose();
    catatanCtrl.dispose();

    if (hasilBaru != null && mounted) {
      setState(() {
        _daftarAgenda.add(hasilBaru);
      });
    }
  }

  Widget _buildDaftarAgenda() {
    final itemsTersaring = _daftarAgenda.where((a) {
      if (_filterIndex == 1) return !a.selesai;
      if (_filterIndex == 2) return a.selesai;
      return true;
    }).toList();

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(14, 14, 14, 6),
          child: SizedBox(
            width: double.infinity,
            child: SegmentedButton<int>(
              segments: const [
                ButtonSegment(value: 0, label: Text('Semua')),
                ButtonSegment(value: 1, label: Text('Aktif')),
                ButtonSegment(value: 2, label: Text('Selesai')),
              ],
              selected: {_filterIndex},
              onSelectionChanged: (set) {
                setState(() => _filterIndex = set.first);
              },
            ),
          ),
        ),
        Expanded(
          child: itemsTersaring.isEmpty
              ? const Center(child: Text('Belum ada agenda pada filter ini.'))
              : ListView.builder(
                  padding: const EdgeInsets.all(14),
                  itemCount: itemsTersaring.length,
                  itemBuilder: (context, index) {
                    final item = itemsTersaring[index];
                    return Card(
                      margin: const EdgeInsets.only(bottom: 10),
                      child: ListTile(
                        leading: Checkbox(
                          value: item.selesai,
                          onChanged: (val) {
                            setState(() => item.selesai = val ?? false);
                          },
                        ),
                        title: Text(
                          item.judul,
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            decoration: item.selesai
                                ? TextDecoration.lineThrough
                                : TextDecoration.none,
                          ),
                        ),
                        subtitle: Text('${item.topik} • ${item.tenggat}'),
                        trailing: IconButton(
                          tooltip: 'Hapus agenda',
                          icon: const Icon(Icons.delete_outline, color: Colors.red),
                          onPressed: () {
                            setState(() {
                              _daftarAgenda.removeWhere((x) => x.id == item.id);
                            });
                          },
                        ),
                        onTap: () async {
                          await Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => DetailAgendaScreen(agenda: item),
                            ),
                          );
                          if (mounted) {
                            setState(() {});
                          }
                        },
                      ),
                    );
                  },
                ),
        ),
      ],
    );
  }

  Widget _buildProfilAgenda() {
    final jumlahSelesai = _daftarAgenda.where((a) => a.selesai).length;
    return Padding(
      padding: const EdgeInsets.all(24),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const CircleAvatar(
            radius: 42,
            child: Icon(Icons.person, size: 42),
          ),
          const SizedBox(height: 16),
          const Text(
            'Pengguna AgendaKu',
            style: TextStyle(fontSize: 21, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 4),
          Text(widget.emailUser, style: TextStyle(color: Colors.grey[700])),
          const SizedBox(height: 16),
          Wrap(
            spacing: 8,
            children: [
              Chip(label: Text('Total: ${_daftarAgenda.length}')),
              Chip(label: Text('Selesai: $jumlahSelesai')),
            ],
          ),
          const SizedBox(height: 24),
          OutlinedButton.icon(
            onPressed: () {
              Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(builder: (_) => const LoginAgendaScreen()),
                (_) => false,
              );
            },
            icon: const Icon(Icons.logout),
            label: const Text('Keluar'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF6FBF7),
      appBar: AppBar(
        title: Text(_navIndex == 0 ? 'AgendaKu' : 'Profil'),
      ),
      body: _navIndex == 0 ? _buildDaftarAgenda() : _buildProfilAgenda(),
      floatingActionButton: _navIndex == 0
          ? FloatingActionButton(
              onPressed: _dialogTambahAgenda,
              child: const Icon(Icons.add),
            )
          : null,
      bottomNavigationBar: NavigationBar(
        selectedIndex: _navIndex,
        onDestinationSelected: (i) => setState(() => _navIndex = i),
        destinations: const [
          NavigationDestination(icon: Icon(Icons.event_note), label: 'Agenda'),
          NavigationDestination(icon: Icon(Icons.person), label: 'Profil'),
        ],
      ),
    );
  }
}