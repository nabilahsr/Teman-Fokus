import 'package:flutter/material.dart';
import '../../core/audio_manager.dart';
import 'package:audioplayers/audioplayers.dart';

class MateriMengejaScreen extends StatefulWidget {
  final int levelDimainkan;
  const MateriMengejaScreen({super.key, required this.levelDimainkan});
  @override
  State<MateriMengejaScreen> createState() => _MateriMengejaScreenState();
}

class _MateriMengejaScreenState extends State<MateriMengejaScreen> {
  final List<Map<String, dynamic>> masterSoal = [
    // --- LEVEL 1 ---
    {
      'level': 1,
      'kataAsli': 'AYAM',
      'emoji': '🐔',
      'bloks': ['A', '___'],
      'pilihan': ['YAM', 'YUM'],
      'jawaban': ['YAM'],
    },
    {
      'level': 1,
      'kataAsli': 'ANGKOT',
      'pathGambar': 'assets/images/kuis/angkot.png',
      'bloks': ['ANG', '___'],
      'pilihan': ['KAT', 'KOT'],
      'jawaban': ['KOT'],
    },
    {
      'level': 1,
      'kataAsli': 'BOLA',
      'emoji': '⚽',
      'bloks': ['BO', '___'],
      'pilihan': ['LA', 'LI'],
      'jawaban': ['LA'],
    },

    // --- LEVEL 2 ---
    {
      'level': 2,
      'kataAsli': 'BECAK',
      'pathGambar': 'assets/images/kuis/becak.png',
      'bloks': ['BE', '___'],
      'pilihan': ['CAK', 'CEK'],
      'jawaban': ['CAK'],
    },
    {
      'level': 2,
      'kataAsli': 'KAIN',
      'pathGambar': 'assets/images/kuis/ulos.png',
      'bloks': ['KA', '___'],
      'pilihan': ['IN', 'UN'],
      'jawaban': ['IN'],
    },
    {
      'level': 2,
      'kataAsli': 'PATUNG',
      'pathGambar': 'assets/images/kuis/patung.png',
      'bloks': ['PA', '___'],
      'pilihan': ['TANG', 'TUNG'],
      'jawaban': ['TUNG'],
    },

    // --- LEVEL 3 ---
    {
      'level': 3,
      'pathGambar': 'assets/images/kuis/bandara.png',
      'bloks': ['BAN', 'DA', '___'],
      'pilihan': ['RI', 'RU', 'RA'],
      'jawaban': ['RA'],
    },
    {
      'level': 3,
      'emoji': '🏠',
      'bloks': ['RU', '___'],
      'pilihan': ['MAH', 'MEH', 'MIH'],
      'jawaban': ['MAH'],
    },
    {
      'level': 3,
      'emoji': '📺',
      'bloks': ['TE', 'LE', 'VI', '___'],
      'pilihan': ['SA', 'SI', 'SU'],
      'jawaban': ['SI'],
    },

    // --- LEVEL 4 ---
    {
      'level': 4,
      'emoji': '🫚',
      'bloks': ['JA', '___'],
      'pilihan': ['HI', 'HU', 'HE'],
      'jawaban': ['HE'],
    },
    {
      'level': 4,
      'emoji': '⚓',
      'bloks': ['JANG', '___'],
      'pilihan': ['KIR', 'KUR', 'KAR'],
      'jawaban': ['KAR'],
    },
    {
      'level': 4,
      'pathGambar': 'assets/images/kuis/kereta.png',
      'bloks': ['KE', 'RE', '___'],
      'pilihan': ['TA', 'TI', 'TU'],
      'jawaban': ['TA'],
    },

    // --- LEVEL 5 ---
    {
      'level': 5,
      'emoji': '🏟️',
      'bloks': ['STA', 'DI', '___'],
      'pilihan': ['AN', 'IN', 'ON'],
      'jawaban': ['ON'],
    },
    {
      'level': 5,
      'emoji': '🎸',
      'bloks': ['GI', '___'],
      'pilihan': ['TAR', 'TIR', 'TUR'],
      'jawaban': ['TAR'],
    },
    {
      'level': 5,
      'emoji': '☎️',
      'bloks': ['TE', 'LE', '___'],
      'pilihan': ['PAN', 'PIN', 'PON'],
      'jawaban': ['PON'],
    },

    // --- LEVEL 6 ---
    {
      'level': 6,
      'pathGambar': 'assets/images/kuis/bika.png',
      'bloks': ['BI', 'KA', '-', 'AM', '___'],
      'pilihan': ['BAN', 'BIN', 'BON'],
      'jawaban': ['BON'],
    },
    {
      'level': 6,
      'pathGambar': 'assets/images/kuis/kipas.png',
      'bloks': ['KI', 'PAS', '-', 'A', '___'],
      'pilihan': ['NGAN', 'NGIN', 'NGUN'],
      'jawaban': ['NGIN'],
    },
    {
      'level': 6,
      'pathGambar': 'assets/images/kuis/durian.png',
      'bloks': ['BU', 'AH', '-', 'DU', 'RI', '___'],
      'pilihan': ['AN', 'IN', 'ON'],
      'jawaban': ['AN'],
    },

    // --- LEVEL 7 ---
    {
      'level': 7,
      'pathGambar': 'assets/images/kuis/lemang.png',
      'bloks': ['LE', 'MANG', '-', 'BAM', '___'],
      'pilihan': ['BA', 'BI', 'BU', 'BO'],
      'jawaban': ['BU'],
    },
    {
      'level': 7,
      'emoji': '🧢',
      'bloks': ['TO', 'PI', '-', 'BI', '___'],
      'pilihan': ['RA', 'RI', 'RU', 'RE'],
      'jawaban': ['RU'],
    },
    {
      'level': 7,
      'pathGambar': 'assets/images/kuis/ulos.png',
      'bloks': ['KA', 'IN', '-', 'U', '___'],
      'pilihan': ['LAS', 'LIS', 'LUS', 'LOS'],
      'jawaban': ['LOS'],
    },

    // --- LEVEL 8 ---
    {
      'level': 8,
      'pathGambar': 'assets/images/kuis/toba.png',
      'bloks': ['DA', 'NAU', '-', 'TO', '___'],
      'pilihan': ['BA', 'BI', 'BU', 'BE'],
      'jawaban': ['BA'],
    },
    {
      'level': 8,
      'emoji': '👕',
      'bloks': ['BA', 'JU', '-', 'ME', '___'],
      'pilihan': ['RAH', 'RIH', 'RUH', 'REH'],
      'jawaban': ['RAH'],
    },
    {
      'level': 8,
      'emoji': '🚪',
      'bloks': ['PIN', 'TU', '-', 'RU', '___'],
      'pilihan': ['MAH', 'MIH', 'MUH', 'MEH'],
      'jawaban': ['MAH'],
    },

    // --- LEVEL 9 ---
    {
      'level': 9,
      'pathGambar': 'assets/images/kuis/ulos.png',
      'bloks': ['KA', '___', '-', 'U', 'LOS'],
      'pilihan': ['AN', 'IN', 'UN', 'EN'],
      'jawaban': ['IN'],
    },
    {
      'level': 9,
      'emoji': '🍉',
      'bloks': ['SE', 'MANG', 'KA', '-', 'ME', '___'],
      'pilihan': ['RAH', 'RIH', 'RUH', 'REH'],
      'jawaban': ['RAH'],
    },
    {
      'level': 9,
      'emoji': '🛵',
      'bloks': ['KE', 'RE', 'TA', '-', 'VES', '___'],
      'pilihan': ['PA', 'PI', 'PU', 'PE'],
      'jawaban': ['PA'],
    },

    // --- LEVEL 10 ---
    {
      'level': 10,
      'pathGambar': 'assets/images/kuis/meranti.png',
      'bloks': ['BO', 'LU', '-', 'ME', 'RAN', '___'],
      'pilihan': ['TA', 'TI', 'TU', 'TE'],
      'jawaban': ['TI'],
    },
    {
      'level': 10,
      'emoji': '🥜',
      'bloks': ['KA', 'CANG', '-', 'GU', '___'],
      'pilihan': ['RAH', 'RIH', 'RUH', 'REH'],
      'jawaban': ['RIH'],
    },
    {
      'level': 10,
      'emoji': '🍧',
      'bloks': ['ES', '-', 'CAM', '___'],
      'pilihan': ['PAR', 'PIR', 'PUR', 'PER'],
      'jawaban': ['PUR'],
    },

    // --- LEVEL 11 ---
    {
      'level': 11,
      'pathGambar': 'assets/images/kuis/lontong.png',
      'bloks': ['LON', '___', '-', 'SA', '___'],
      'pilihan': ['TONG', 'TENG', 'YAR', 'YUR'],
      'jawaban': ['TONG', 'YUR'],
    },
    {
      'level': 11,
      'emoji': '🌹',
      'bloks': ['BU', '___', '-', 'MA', '___'],
      'pilihan': ['NGA', 'NGI', 'WAR', 'WIR'],
      'jawaban': ['NGA', 'WAR'],
    },
    {
      'level': 11,
      'emoji': '🍔',
      'bloks': ['BUR', '___', '-', 'E', '___'],
      'pilihan': ['GAR', 'GER', 'NAK', 'NIK'],
      'jawaban': ['GER', 'NAK'],
    },
    {
      'level': 11,
      'emoji': '🍇',
      'bloks': ['BU', '___', '-', 'ANG', '___'],
      'pilihan': ['AH', 'UH', 'GAR', 'GUR'],
      'jawaban': ['AH', 'GUR'],
    },

    // --- LEVEL 12 ---
    {
      'level': 12,
      'pathGambar': 'assets/images/kuis/masjid.png',
      'bloks': ['MAS', '___', '-', 'RA', '___'],
      'pilihan': ['JAD', 'JID', 'YA', 'YI', 'YU'],
      'jawaban': ['JID', 'YA'],
    },
    {
      'level': 12,
      'emoji': '👑',
      'bloks': ['MAH', 'KO', '___', '-', 'RA', '___'],
      'pilihan': ['TA', 'TI', 'JA', 'JI', 'JU'],
      'jawaban': ['TA', 'JA'],
    },
    {
      'level': 12,
      'emoji': '🩳',
      'bloks': ['CE', 'LA', '___', '-', 'PEN', '___'],
      'pilihan': ['NA', 'NI', 'DAK', 'DEK', 'DIK'],
      'jawaban': ['NA', 'DEK'],
    },
    {
      'level': 12,
      'emoji': '🥜',
      'bloks': ['KA', '___', '-', 'TA', '___'],
      'pilihan': ['CANG', 'CENG', 'NAH', 'NIH', 'NUH'],
      'jawaban': ['CANG', 'NAH'],
    },

    // --- LEVEL 13 ---
    {
      'level': 13,
      'pathGambar': 'assets/images/kuis/rumah.png',
      'bloks': ['RU', '___', '-', 'BO', '___'],
      'pilihan': ['MAH', 'MIH', 'LAN', 'LON', 'LUN'],
      'jawaban': ['MAH', 'LON'],
    },
    {
      'level': 13,
      'emoji': '🏫',
      'bloks': ['GE', '___', '-', 'SE', 'KO', '___'],
      'pilihan': ['DANG', 'DUNG', 'LAH', 'LIH', 'LUH'],
      'jawaban': ['DUNG', 'LAH'],
    },
    {
      'level': 13,
      'emoji': '🎒',
      'bloks': ['TAS', '-', 'SE', '___', '___'],
      'pilihan': ['KA', 'KO', 'KU', 'LAH', 'LIH'],
      'jawaban': ['KO', 'LAH'],
    },
    {
      'level': 13,
      'emoji': '🥑',
      'bloks': ['BU', '___', '-', 'AL', 'PU', '___'],
      'pilihan': ['AH', 'UH', 'KAT', 'KIT', 'KUT'],
      'jawaban': ['AH', 'KAT'],
    },

    // --- LEVEL 14 ---
    {
      'level': 14,
      'pathGambar': 'assets/images/kuis/pancake.png',
      'bloks': ['PAN', '___', '-', 'DU', 'RI', '___'],
      'pilihan': ['CAKE', 'COKE', 'AN', 'IN', 'ON'],
      'jawaban': ['CAKE', 'AN'],
    },
    {
      'level': 14,
      'emoji': '🍫',
      'bloks': ['CO', 'KE', '___', '-', 'MA', '___'],
      'pilihan': ['LAT', 'LIT', 'NAS', 'NIS', 'NUS'],
      'jawaban': ['LAT', 'NIS'],
    },
    {
      'level': 14,
      'emoji': '☕',
      'bloks': ['KO', '___', '-', 'SU', '___'],
      'pilihan': ['PA', 'PI', 'PU', 'SA', 'SU'],
      'jawaban': ['PI', 'SU'],
    },
    {
      'level': 14,
      'emoji': '🐘',
      'bloks': ['GA', '___', '-', 'BE', '___'],
      'pilihan': ['JAH', 'JIH', 'SAR', 'SIR', 'SUR'],
      'jawaban': ['JAH', 'SAR'],
    },

    // --- LEVEL 15 ---
    {
      'level': 15,
      'emoji': '🍟',
      'bloks': ['KEN', '___', '-', 'GO', '___'],
      'pilihan': ['TANG', 'TENG', 'RANG', 'RENG', 'RING'],
      'jawaban': ['TANG', 'RENG'],
    },
    {
      'level': 15,
      'emoji': '🥩',
      'bloks': ['DA', '___', '-', 'MEN', '___'],
      'pilihan': ['GANG', 'GING', 'TAH', 'TIH', 'TUH'],
      'jawaban': ['GING', 'TAH'],
    },
    {
      'level': 15,
      'emoji': '🍊',
      'bloks': ['JE', '___', '-', 'MA', '___'],
      'pilihan': ['RAK', 'RUK', 'NAS', 'NIS', 'NUS'],
      'jawaban': ['RUK', 'NIS'],
    },
    {
      'level': 15,
      'emoji': '🌊',
      'bloks': ['OM', '___', '-', 'LA', '___'],
      'pilihan': ['BAK', 'BUK', 'AT', 'IT', 'UT'],
      'jawaban': ['BAK', 'UT'],
    },

    // --- LEVEL 16 ---
    {
      'level': 16,
      'pathGambar': 'assets/images/kuis/mie.png',
      'bloks': ['MIE', '-', 'PANG', '___'],
      'pilihan': ['PANG', 'PENG', 'PING', 'SAT', 'SIT', 'SUT'],
      'jawaban': ['SIT'],
    },
    {
      'level': 16,
      'emoji': '🌈',
      'bloks': ['PE', 'LA', '___', '-', 'IN', '___'],
      'pilihan': ['NGA', 'NGI', 'NGU', 'DAH', 'DIH', 'DUH'],
      'jawaban': ['NGI', 'DAH'],
    },
    {
      'level': 16,
      'emoji': '🌻',
      'bloks': ['BU', '___', '-', 'MA', 'TA', 'HA', '___'],
      'pilihan': ['NGA', 'NGI', 'RA', 'RI', 'RU', 'RE'],
      'jawaban': ['NGA', 'RI'],
    },
    {
      'level': 16,
      'emoji': '🌳',
      'bloks': ['PO', '___', '-', 'BE', '___'],
      'pilihan': ['HAN', 'HON', 'HUN', 'SAR', 'SIR', 'SUR'],
      'jawaban': ['HON', 'SAR'],
    },
    {
      'level': 16,
      'emoji': '🏛️',
      'bloks': ['GE', '___', '-', 'PU', '___'],
      'pilihan': ['DANG', 'DUNG', 'TAH', 'TIH', 'TUH', 'TEH'],
      'jawaban': ['DUNG', 'TIH'],
    },

    // --- LEVEL 17 ---
    {
      'level': 17,
      'pathGambar': 'assets/images/kuis/mobil.png',
      'bloks': ['MO', '___', '-', 'BA', '___'],
      'pilihan': ['BAL', 'BIL', 'BUL', 'LAP', 'LIP', 'LUP'],
      'jawaban': ['BIL', 'LAP'],
    },
    {
      'level': 17,
      'pathGambar': 'assets/images/kuis/kereta.png',
      'bloks': ['KE', 'RE', '___', '-', 'BA', '___'],
      'pilihan': ['TA', 'TI', 'TU', 'LAP', 'LIP', 'LUP'],
      'jawaban': ['TA', 'LAP'],
    },
    {
      'level': 17,
      'emoji': '🏃',
      'bloks': ['LA', '___', '-', 'PA', '___'],
      'pilihan': ['RA', 'RI', 'RU', 'GA', 'GI', 'GU'],
      'jawaban': ['RI', 'GI'],
    },
    {
      'level': 17,
      'emoji': '🎁',
      'bloks': ['KO', '___', '-', 'KA', '___'],
      'pilihan': ['TAK', 'TIK', 'TUK', 'DA', 'DI', 'DO'],
      'jawaban': ['TAK', 'DO'],
    },
    {
      'level': 17,
      'emoji': '🐒',
      'bloks': ['MO', '___', '-', 'LU', '___'],
      'pilihan': ['NYAT', 'NYET', 'NYOT', 'CA', 'CI', 'CU'],
      'jawaban': ['NYET', 'CU'],
    },

    // --- LEVEL 18 ---
    {
      'level': 18,
      'emoji': '🌊',
      'bloks': ['OM', '___', '-', 'LA', '___'],
      'pilihan': ['BAK', 'BIK', 'BUK', 'AT', 'IT', 'UT'],
      'jawaban': ['BAK', 'UT'],
    },
    {
      'level': 18,
      'emoji': '🐜',
      'bloks': ['SE', '___', '-', 'HI', '___'],
      'pilihan': ['MAT', 'MUT', 'TAM', 'TIM', 'TUM', 'TEM'],
      'jawaban': ['MUT', 'TAM'],
    },
    {
      'level': 18,
      'emoji': '📓',
      'bloks': ['BU', '___', '-', 'TU', '___'],
      'pilihan': ['KA', 'KI', 'KU', 'LAS', 'LIS', 'LUS'],
      'jawaban': ['KU', 'LIS'],
    },
    {
      'level': 18,
      'emoji': '🌙',
      'bloks': ['BU', '___', '-', 'SA', '___'],
      'pilihan': ['LAN', 'LIN', 'LUN', 'BAT', 'BIT', 'BUT'],
      'jawaban': ['LAN', 'BIT'],
    },
    {
      'level': 18,
      'emoji': '🏀',
      'bloks': ['BO', '___', '-', 'BAS', '___'],
      'pilihan': ['LA', 'LI', 'LU', 'KAT', 'KET', 'KUT'],
      'jawaban': ['LA', 'KET'],
    },

    // --- LEVEL 19 ---
    {
      'level': 19,
      'emoji': '🚲',
      'bloks': ['SE', 'PE', '___', '-', 'KA', '___'],
      'pilihan': ['DA', 'DI', 'DU', 'YAH', 'YIH', 'YUH'],
      'jawaban': ['DA', 'YUH'],
    },
    {
      'level': 19,
      'emoji': '🍗',
      'bloks': ['A', '___', '-', 'GO', '___'],
      'pilihan': ['YAM', 'YIM', 'YUM', 'RANG', 'RENG', 'RING'],
      'jawaban': ['YAM', 'RENG'],
    },
    {
      'level': 19,
      'emoji': '🏥',
      'bloks': ['RU', '___', '-', 'SA', '___'],
      'pilihan': ['MAH', 'MIH', 'MUH', 'KAT', 'KIT', 'KUT'],
      'jawaban': ['MAH', 'KIT'],
    },
    {
      'level': 19,
      'emoji': '🪂',
      'bloks': ['TER', '___', '-', 'PA', '___'],
      'pilihan': ['JAN', 'JUN', 'YANG', 'YING', 'YUNG', 'YONG'],
      'jawaban': ['JUN', 'YUNG'],
    },
    {
      'level': 19,
      'emoji': '🕰️',
      'bloks': ['JAM', '-', 'DIN', '___'],
      'pilihan': ['JAM', 'JIM', 'JUM', 'DANG', 'DING', 'DUNG'],
      'jawaban': ['DING'],
    },

    // --- LEVEL 20 ---
    {
      'level': 20,
      'emoji': '🚂',
      'bloks': ['KE', 'RE', '___', '-', 'A', '___'],
      'pilihan': ['TA', 'TI', 'TU', 'PA', 'PI', 'PU'],
      'jawaban': ['TA', 'PI'],
    },
    {
      'level': 20,
      'emoji': '🚓',
      'bloks': ['MO', '___', '-', 'PO', 'LI', '___'],
      'pilihan': ['BAL', 'BIL', 'BUL', 'SA', 'SI', 'SU'],
      'jawaban': ['BIL', 'SI'],
    },
    {
      'level': 20,
      'emoji': '♿',
      'bloks': ['KUR', '___', '-', 'RO', '___'],
      'pilihan': ['SA', 'SI', 'SU', 'DA', 'DI', 'DU'],
      'jawaban': ['SI', 'DA'],
    },
    {
      'level': 20,
      'emoji': '✈️',
      'bloks': ['PE', 'SA', '___', '-', 'TER', '___'],
      'pilihan': ['WAT', 'WIT', 'WUT', 'BANG', 'BING', 'BUNG'],
      'jawaban': ['WAT', 'BANG'],
    },
    {
      'level': 20,
      'emoji': '🚢',
      'bloks': ['KA', '___', '-', 'LA', '___'],
      'pilihan': ['PAL', 'PIL', 'PUL', 'AT', 'IT', 'UT'],
      'jawaban': ['PAL', 'UT'],
    },
  ];

  late List<Map<String, dynamic>> soalLevelIni;
  int _indeksSoalSekarang = 0;

  int _jumlahSoalBenar = 0;

  List<String> _jawabanTerisi = [];
  bool _isSalah = false;
  String _pilihanTerakhirSalah = '';
  bool _sedangDiproses = false;

  @override
  void initState() {
    super.initState();
    soalLevelIni = masterSoal
        .where((soal) => soal['level'] == widget.levelDimainkan)
        .toList();
  }

  Future<void> _mainkanSuaraSelesai(bool isMenang) async {
    try {
      await sfxPlayer.stop();
      String fileSound = isMenang ? 'hore.mp3' : 'gagal.mp3';
      await sfxPlayer.play(AssetSource('sounds/$fileSound'), volume: 1.0);
    } catch (e) {
      debugPrint("Gagal memutar suara selesai: $e");
    }
  }

  void _lanjutKeSoalBerikutnya() {
    Future.delayed(const Duration(milliseconds: 1500), () {
      if (_indeksSoalSekarang < soalLevelIni.length - 1) {
        if (mounted) {
          setState(() {
            _indeksSoalSekarang++;
            _jawabanTerisi.clear();
            _isSalah = false;
            _pilihanTerakhirSalah = '';
            _sedangDiproses = false;
          });
        }
      } else {
        if (mounted) _tampilkanHasilAkhir();
      }
    });
  }

  void _cekJawaban(String pilihan) async {
    if (_sedangDiproses) return;

    mainkanSuaraKlik();

    final soal = soalLevelIni[_indeksSoalSekarang];
    final targetJawabanList = soal['jawaban'] as List<String>;

    if (pilihan == targetJawabanList[_jawabanTerisi.length]) {
      setState(() {
        _jawabanTerisi.add(pilihan);
      });

      if (_jawabanTerisi.length == targetJawabanList.length) {
        setState(() {
          _sedangDiproses = true;
        });
        _jumlahSoalBenar++;
        _lanjutKeSoalBerikutnya();
      }
    } else {
      setState(() {
        _isSalah = true;
        _pilihanTerakhirSalah = pilihan;
        _sedangDiproses = true;
      });
      _lanjutKeSoalBerikutnya();
    }
  }

  void _tampilkanHasilAkhir() async {
    int skorAkhir = ((_jumlahSoalBenar / soalLevelIni.length) * 100).toInt();

    String teksMotivasi = "";
    String emojiMotivasi = "";
    bool isMenang = skorAkhir >= 60;

    if (isMenang) {
      teksMotivasi = "Yey! Paten kali kau!\nMantap!";
      emojiMotivasi = "🏆";
    } else {
      teksMotivasi = "Alamak, sikit lagi nih.\nAyo coba lagi, semangat!";
      emojiMotivasi = "😢";
    }

    await _mainkanSuaraSelesai(isMenang);

    if (!mounted) return;
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Text(
          'Level ${widget.levelDimainkan} Selesai!',
          textAlign: TextAlign.center,
          style: const TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: Color(0xFF2A9D8F),
          ),
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(emojiMotivasi, style: const TextStyle(fontSize: 80)),
            const SizedBox(height: 10),
            Text(
              'Nilai Kamu: $skorAkhir',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: isMenang ? Colors.green : Colors.redAccent,
              ),
            ),
            const SizedBox(height: 10),
            Text(
              teksMotivasi,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 18,
                color: Colors.grey,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
        actions: [
          Center(
            child: ElevatedButton(
              onPressed: () {
                Navigator.pop(context);
                Navigator.pop(context);
              },
              child: const Text('Kembali'),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    if (soalLevelIni.isEmpty) {
      return Scaffold(
        appBar: AppBar(
          title: Text('Level ${widget.levelDimainkan}'),
          backgroundColor: const Color(0xFFF4A261),
          foregroundColor: Colors.white,
        ),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text('🚧', style: TextStyle(fontSize: 80)),
              const SizedBox(height: 20),
              const Text(
                'Sabar ya, Teman!',
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 10),
              Text(
                'Soal untuk Level ${widget.levelDimainkan} sedang disiapkan.',
                style: const TextStyle(fontSize: 16, color: Colors.grey),
              ),
              const SizedBox(height: 30),
              ElevatedButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('Kembali'),
              ),
            ],
          ),
        ),
      );
    }

    final soal = soalLevelIni[_indeksSoalSekarang];
    final bloks = soal['bloks'] as List<String>;

    List<Widget> kataAtas = [];
    List<Widget> kataBawah = [];
    bool isKataKedua = false;

    for (int i = 0; i < bloks.length; i++) {
      if (bloks[i] == '-') {
        isKataKedua = true;
        continue;
      }
      Widget kotak = _buatKotakBlok(bloks[i], i, bloks);
      if (isKataKedua) {
        kataBawah.add(kotak);
      } else {
        kataAtas.add(kotak);
      }
    }

    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Level ${widget.levelDimainkan} - Mengeja',
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: const Color(0xFFF4A261),
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Soal: ${_indeksSoalSekarang + 1} / ${soalLevelIni.length}',
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.grey,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),

            if (widget.levelDimainkan <= 2 && soal.containsKey('kataAsli'))
              Container(
                margin: const EdgeInsets.only(bottom: 15),
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 10,
                ),
                decoration: BoxDecoration(
                  color: Colors.blue[50],
                  borderRadius: BorderRadius.circular(15),
                  border: Border.all(color: Colors.blueAccent, width: 2),
                ),
                child: Text(
                  'Kunci Jawaban: ${soal['kataAsli']}',
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.blueAccent,
                  ),
                ),
              ),

            Container(
              height: 150,
              width: double.infinity,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.withOpacity(0.3),
                    blurRadius: 10,
                    offset: const Offset(0, 5),
                  ),
                ],
              ),
              padding: const EdgeInsets.all(10),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(15),
                child: () {
                  if (soal.containsKey('pathGambar')) {
                    return Image.asset(
                      soal['pathGambar'],
                      fit: BoxFit.contain,
                      errorBuilder: (context, error, stackTrace) =>
                          const Center(
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(
                                  Icons.broken_image,
                                  size: 50,
                                  color: Colors.red,
                                ),
                                Text(
                                  'Gambar Hilang',
                                  style: TextStyle(color: Colors.red),
                                ),
                              ],
                            ),
                          ),
                    );
                  } else if (soal.containsKey('emoji')) {
                    return Center(
                      child: Text(
                        soal['emoji'],
                        style: const TextStyle(fontSize: 80),
                      ),
                    );
                  } else {
                    return const Center(child: Text('Konten Tidak Tersedia'));
                  }
                }(),
              ),
            ),
            const SizedBox(height: 30),

            Column(
              children: [
                Wrap(
                  spacing: 8,
                  runSpacing: 10,
                  alignment: WrapAlignment.center,
                  children: kataAtas,
                ),
                if (kataBawah.isNotEmpty) ...[
                  const SizedBox(height: 15),
                  Wrap(
                    spacing: 8,
                    runSpacing: 10,
                    alignment: WrapAlignment.center,
                    children: kataBawah,
                  ),
                ],
              ],
            ),

            const Spacer(),
            const Text(
              'Pilih suku kata yang hilang:',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.grey,
              ),
            ),
            const SizedBox(height: 15),

            Wrap(
              spacing: 15,
              runSpacing: 15,
              alignment: WrapAlignment.center,
              children: (soal['pilihan'] as List<String>).map((pilihan) {
                Color warnaTombol = Colors.white;
                Color warnaTeks = const Color(0xFF2A9D8F);

                if (_jawabanTerisi.contains(pilihan)) {
                  warnaTombol = Colors.green;
                  warnaTeks = Colors.white;
                } else if (_isSalah && _pilihanTerakhirSalah == pilihan) {
                  warnaTombol = Colors.red;
                  warnaTeks = Colors.white;
                }

                return GestureDetector(
                  onTap: () => _cekJawaban(pilihan),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 300),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 20,
                      vertical: 15,
                    ),
                    decoration: BoxDecoration(
                      color: warnaTombol,
                      borderRadius: BorderRadius.circular(15),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.grey.withOpacity(0.3),
                          blurRadius: 5,
                          offset: const Offset(0, 3),
                        ),
                      ],
                      border: Border.all(
                        color: const Color(0xFFF4A261),
                        width: 3,
                      ),
                    ),
                    child: Text(
                      pilihan,
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: warnaTeks,
                      ),
                    ),
                  ),
                );
              }).toList(),
            ),
            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }

  Widget _buatKotakBlok(
    String isiAsli,
    int indexSekarang,
    List<String> semuaBlok,
  ) {
    bool isKosong = isiAsli == '___';
    String teksTampil = isiAsli;

    if (isKosong) {
      int urutanKosong = 0;
      for (int i = 0; i < indexSekarang; i++) {
        if (semuaBlok[i] == '___') urutanKosong++;
      }

      if (_jawabanTerisi.length > urutanKosong) {
        teksTampil = _jawabanTerisi[urutanKosong];
        isKosong = false;
      }
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
      decoration: BoxDecoration(
        color: isKosong ? Colors.grey[300] : const Color(0xFF2A9D8F),
        borderRadius: BorderRadius.circular(15),
        border: Border.all(
          color: isKosong ? Colors.grey : const Color(0xFF2A9D8F),
          width: 2,
        ),
      ),
      child: Text(
        teksTampil,
        style: TextStyle(
          fontSize: 24,
          fontWeight: FontWeight.bold,
          color: isKosong ? Colors.black54 : Colors.white,
        ),
      ),
    );
  }
}
