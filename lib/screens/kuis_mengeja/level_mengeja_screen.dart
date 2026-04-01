import 'package:flutter/material.dart';
import '../../core/audio_manager.dart';
import 'materi_mengeja_screen.dart';

class LevelMengejaScreen extends StatelessWidget {
  const LevelMengejaScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Daftar Level',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: const Color(0xFFF4A261),
        foregroundColor: Colors.white,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(20.0),
        itemCount: 20,
        itemBuilder: (context, index) {
          int levelKe = index + 1;
          return GestureDetector(
            onTap: () {
              mainkanSuaraKlik();
              pauseBgm();
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) =>
                      MateriMengejaScreen(levelDimainkan: levelKe),
                ),
              ).then((_) => playBgm());
            },
            child: Container(
              margin: const EdgeInsets.only(bottom: 15),
              height: 80,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(15),
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.withOpacity(0.3),
                    blurRadius: 5,
                    offset: const Offset(0, 3),
                  ),
                ],
                border: Border.all(color: const Color(0xFFF4A261), width: 2),
              ),
              child: Row(
                children: [
                  const SizedBox(width: 20),
                  Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: const Color(0xFFFDE8D1),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: const Icon(
                      Icons.star_rounded,
                      color: Colors.orange,
                      size: 30,
                    ),
                  ),
                  const SizedBox(width: 20),
                  Text(
                    'Level $levelKe',
                    style: const TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF2A9D8F),
                    ),
                  ),
                  const Spacer(),
                  const Icon(
                    Icons.play_arrow_rounded,
                    color: Color(0xFFF4A261),
                    size: 40,
                  ),
                  const SizedBox(width: 20),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
