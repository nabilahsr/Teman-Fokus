import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';

class DetailHurufScreen extends StatefulWidget {
  final Map<String, String> data;
  const DetailHurufScreen({super.key, required this.data});
  @override
  State<DetailHurufScreen> createState() => _DetailHurufScreenState();
}

class _DetailHurufScreenState extends State<DetailHurufScreen> {
  final FlutterTts flutterTts = FlutterTts();
  @override
  void initState() {
    super.initState();
    _aturBahasa();
  }

  Future<void> _aturBahasa() async {
    await flutterTts.setVolume(1.0);
    await flutterTts.setLanguage("id-ID");
    await flutterTts.setSpeechRate(0.35);
    await flutterTts.setPitch(1.6);
    await flutterTts.awaitSpeakCompletion(true);
  }

  Future<void> _bunyikanSuara(String teks) async {
    try {
      await flutterTts.speak(teks);
    } catch (e) {
      if (mounted)
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Error Audio: $e'),
            backgroundColor: Colors.red,
          ),
        );
    }
  }

  @override
  void dispose() {
    flutterTts.stop();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    String huruf = widget.data['huruf']!;
    String kata = widget.data['kata']!;
    String emoji = widget.data['emoji']!;
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Belajar Huruf $huruf',
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: const Color(0xFFE9C46A),
        foregroundColor: Colors.black87,
      ),
      body: Center(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            GestureDetector(
              onTap: () => _bunyikanSuara(huruf),
              child: Container(
                width: 150,
                height: 200,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.grey.withOpacity(0.4),
                      blurRadius: 10,
                      offset: const Offset(3, 5),
                    ),
                  ],
                  border: Border.all(color: const Color(0xFF2A9D8F), width: 3),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      huruf,
                      style: const TextStyle(
                        fontSize: 80,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF2A9D8F),
                      ),
                    ),
                    const SizedBox(height: 10),
                    const Icon(Icons.volume_up, size: 40, color: Colors.orange),
                  ],
                ),
              ),
            ),
            GestureDetector(
              onTap: () => _bunyikanSuara("$huruf untuk $kata"),
              child: Container(
                width: 150,
                height: 200,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.grey.withOpacity(0.4),
                      blurRadius: 10,
                      offset: const Offset(3, 5),
                    ),
                  ],
                  border: Border.all(color: const Color(0xFFE9C46A), width: 3),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(emoji, style: const TextStyle(fontSize: 60)),
                    const SizedBox(height: 10),
                    Text(
                      kata,
                      style: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 10),
                    const Icon(Icons.volume_up, size: 40, color: Colors.green),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
