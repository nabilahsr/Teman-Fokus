import 'package:flutter/material.dart';
import '../../core/audio_manager.dart';
import 'detail_huruf_screen.dart';

class MateriHurufScreen extends StatelessWidget {
  const MateriHurufScreen({super.key});
  final List<Map<String, String>> dataHuruf = const [
    {'huruf': 'A', 'kata': 'Ayam', 'emoji': '🐔'},
    {'huruf': 'B', 'kata': 'Bebek', 'emoji': '🦆'},
    {'huruf': 'C', 'kata': 'Cicak', 'emoji': '🦎'},
    {'huruf': 'D', 'kata': 'Domba', 'emoji': '🐑'},
    {'huruf': 'E', 'kata': 'Elang', 'emoji': '🦅'},
    {'huruf': 'F', 'kata': 'Foto', 'emoji': '📸'},
    {'huruf': 'G', 'kata': 'Gajah', 'emoji': '🐘'},
    {'huruf': 'H', 'kata': 'Harimau', 'emoji': '🐅'},
    {'huruf': 'I', 'kata': 'Ikan', 'emoji': '🐟'},
    {'huruf': 'J', 'kata': 'Jerapah', 'emoji': '🦒'},
    {'huruf': 'K', 'kata': 'Kucing', 'emoji': '🐈'},
    {'huruf': 'L', 'kata': 'Lebah', 'emoji': '🐝'},
    {'huruf': 'M', 'kata': 'Monyet', 'emoji': '🐒'},
    {'huruf': 'N', 'kata': 'Nyamuk', 'emoji': '🦟'},
    {'huruf': 'O', 'kata': 'Obat', 'emoji': '💊'},
    {'huruf': 'P', 'kata': 'Panda', 'emoji': '🐼'},
    {'huruf': 'Q', 'kata': 'Quran', 'emoji': '📖'},
    {'huruf': 'R', 'kata': 'Rusa', 'emoji': '🦌'},
    {'huruf': 'S', 'kata': 'Sapi', 'emoji': '🐄'},
    {'huruf': 'T', 'kata': 'Tikus', 'emoji': '🐁'},
    {'huruf': 'U', 'kata': 'Ular', 'emoji': '🐍'},
    {'huruf': 'V', 'kata': 'Vespa', 'emoji': '🛵'},
    {'huruf': 'W', 'kata': 'Wortel', 'emoji': '🥕'},
    {'huruf': 'X', 'kata': 'Xilofon', 'emoji': '🎹'},
    {'huruf': 'Y', 'kata': 'Yoyo', 'emoji': '🪀'},
    {'huruf': 'Z', 'kata': 'Zebra', 'emoji': '🦓'},
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Pilih Huruf',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: const Color(0xFFE9C46A),
        foregroundColor: Colors.black87,
      ),
      body: Padding(
        padding: const EdgeInsets.all(15.0),
        child: GridView.builder(
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 3,
            crossAxisSpacing: 15,
            mainAxisSpacing: 15,
          ),
          itemCount: dataHuruf.length,
          itemBuilder: (context, index) {
            final item = dataHuruf[index];
            return GestureDetector(
              onTap: () {
                mainkanSuaraKlik();
                pauseBgm();
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => DetailHurufScreen(data: item),
                  ),
                ).then((_) => playBgm());
              },
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.grey.withOpacity(0.3),
                      blurRadius: 5,
                      offset: const Offset(2, 4),
                    ),
                  ],
                  border: Border.all(color: const Color(0xFF2A9D8F), width: 2),
                ),
                child: Center(
                  child: Text(
                    item['huruf']!,
                    style: const TextStyle(
                      fontSize: 50,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF2A9D8F),
                    ),
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
