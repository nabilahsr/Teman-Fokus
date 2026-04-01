import 'package:audioplayers/audioplayers.dart';

final AudioPlayer bgmPlayer = AudioPlayer();
final AudioPlayer sfxPlayer = AudioPlayer();

Future<void> playBgm() async {
  if (bgmPlayer.state != PlayerState.playing) {
    bgmPlayer.setReleaseMode(ReleaseMode.loop);
    await bgmPlayer.play(AssetSource('sounds/bgm.mp3'), volume: 0.15);
  }
}

Future<void> pauseBgm() async {
  if (bgmPlayer.state == PlayerState.playing) {
    await bgmPlayer.pause();
  }
}

Future<void> stopBgm() async {
  await bgmPlayer.stop();
}

Future<void> mainkanSuaraKlik() async {
  await sfxPlayer.stop();
  await sfxPlayer.play(AssetSource('sounds/pop.mp3'), volume: 1.0);
}
