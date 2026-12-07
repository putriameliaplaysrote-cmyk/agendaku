import 'package:flutter/material.dart';
import '../models/agenda_item.dart';

class DetailAgendaScreen extends StatefulWidget {
  final AgendaItem agenda;
  const DetailAgendaScreen({super.key, required this.agenda});

  @override
  State<DetailAgendaScreen> createState() => _DetailAgendaScreenState();
}

class _DetailAgendaScreenState extends State<DetailAgendaScreen> {
  @override
  Widget build(BuildContext context) {
    final agenda = widget.agenda;
    return Scaffold(
      backgroundColor: const Color(0xFFF6FBF7),
      appBar: AppBar(title: const Text('Detail Agenda')),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Chip(
              label: Text(agenda.selesai ? 'Status: Selesai' : 'Status: Aktif'),
            ),
            const SizedBox(height: 12),
            Text(
              agenda.judul,
              style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Text('Topik: ${agenda.topik}', style: const TextStyle(fontSize: 16)),
            const SizedBox(height: 4),
            Text('Tenggat: ${agenda.tenggat}', style: const TextStyle(fontSize: 16)),
            const SizedBox(height: 18),
            const Text(
              'Catatan',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 6),
            Text(agenda.catatan, style: const TextStyle(fontSize: 15)),
            const SizedBox(height: 24),
            FilledButton.icon(
              onPressed: () {
                setState(() {
                  agenda.selesai = !agenda.selesai;
                });
              },
              icon: Icon(agenda.selesai ? Icons.undo : Icons.check),
              label: Text(agenda.selesai ? 'Tandai Aktif' : 'Tandai Selesai'),
            ),
          ],
        ),
      ),
    );
  }
}