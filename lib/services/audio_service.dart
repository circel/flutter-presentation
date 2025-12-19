import 'package:audioplayers/audioplayers.dart';
class AudioService {
  static final AudioPlayer _player = AudioPlayer();
  static Future<void> play(String url) async {
    if (url.isEmpty) return;
    await _player.stop();
    await _player.play(UrlSource(url));
  }
}