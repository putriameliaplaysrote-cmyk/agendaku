import 'package:flutter/material.dart';
import 'beranda_screen.dart';

class LoginAgendaScreen extends StatefulWidget {
  const LoginAgendaScreen({super.key});

  @override
  State<LoginAgendaScreen> createState() => _LoginAgendaScreenState();
}

class _LoginAgendaScreenState extends State<LoginAgendaScreen> {
  final _emailCtrl = TextEditingController(text: 'agenda@kampus.ac.id');
  final _sandiCtrl = TextEditingController(text: '123456');

  void _masuk() {
    final email = _emailCtrl.text.trim().isEmpty
        ? 'agenda@kampus.ac.id'
        : _emailCtrl.text.trim();
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (_) => BerandaAgendaScreen(emailUser: email),
      ),
    );
  }

  @override
  void dispose() {
    _emailCtrl.dispose();
    _sandiCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return Scaffold(
      backgroundColor: const Color(0xFFF6FBF7),
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                CircleAvatar(
                  radius: 40,
                  backgroundColor: cs.primaryContainer,
                  child: Icon(
                    Icons.event_available_rounded,
                    size: 40,
                    color: cs.primary,
                  ),
                ),
                const SizedBox(height: 16),
                const Text(
                  'AgendaKu',
                  style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 4),
                Text(
                  'Catatan Tugas & Kegiatan Harian',
                  style: TextStyle(color: Colors.grey[700]),
                ),
                const SizedBox(height: 28),
                TextField(
                  controller: _emailCtrl,
                  keyboardType: TextInputType.emailAddress,
                  decoration: const InputDecoration(
                    labelText: 'Email',
                    prefixIcon: Icon(Icons.email_outlined),
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 14),
                TextField(
                  controller: _sandiCtrl,
                  obscureText: true,
                  decoration: const InputDecoration(
                    labelText: 'Kata Sandi',
                    prefixIcon: Icon(Icons.lock_outline),
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 22),
                SizedBox(
                  width: double.infinity,
                  height: 48,
                  child: FilledButton(
                    onPressed: _masuk,
                    child: const Text('Masuk'),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}