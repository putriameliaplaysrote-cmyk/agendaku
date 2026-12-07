class AgendaItem {
  final String id;
  String judul;
  String topik;
  String tenggat;
  String catatan;
  bool selesai;

  AgendaItem({
    required this.id,
    required this.judul,
    required this.topik,
    required this.tenggat,
    required this.catatan,
    this.selesai = false,
  });
}