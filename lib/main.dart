import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Cấu hình game',
      home: const SettingsScreen(),
    );
  }
}

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  bool soundEnabled = false;
  bool autoSaveEnabled = false;
  double volume = 10;
  int highScore = 3500;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Cấu hình game đố vui'),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 10),

            Row(
              children: [
                const Expanded(
                  child: Text(
                    'Âm thanh',
                    style: TextStyle(fontSize: 18),
                  ),
                ),
                Checkbox(
                  value: soundEnabled,
                  onChanged: (value) {
                    setState(() {
                      soundEnabled = value ?? false;
                    });
                  },
                ),
                const Text(
                  'Bật',
                  style: TextStyle(fontSize: 16),
                ),
              ],
            ),

            const SizedBox(height: 12),

            Row(
              children: [
                const Expanded(
                  child: Text(
                    'Điểm cao nhất',
                    style: TextStyle(fontSize: 18),
                  ),
                ),
                Text(
                  '$highScore',
                  style: const TextStyle(fontSize: 18),
                ),
              ],
            ),

            const SizedBox(height: 12),

            Row(
              children: [
                const Expanded(
                  child: Text(
                    'Tự động lưu game',
                    style: TextStyle(fontSize: 18),
                  ),
                ),
                Checkbox(
                  value: autoSaveEnabled,
                  onChanged: (value) {
                    setState(() {
                      autoSaveEnabled = value ?? false;
                    });
                  },
                ),
                const Text(
                  'Bật',
                  style: TextStyle(fontSize: 16),
                ),
              ],
            ),

            const SizedBox(height: 20),

            const Text(
              'Volume',
              style: TextStyle(fontSize: 18),
            ),

            Slider(
              value: volume,
              min: 0,
              max: 100,
              divisions: 100,
              label: volume.round().toString(),
              onChanged: (value) {
                setState(() {
                  volume = value;
                });
              },
            ),
          ],
        ),
      ),
    );
  }
}