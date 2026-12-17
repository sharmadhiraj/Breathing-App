import 'package:audioplayers/audioplayers.dart';
import 'package:breathing_app/core/constants/app_assets.dart';
import 'package:breathing_app/features/session/domain/repositories/chime_player.dart';

class AudioChimePlayer implements ChimePlayer {
  final AudioPlayer _player = AudioPlayer();

  @override
  Future<void> play() async {
    try {
      await _player.stop();
      await _player.play(AssetSource(AppAssets.chime));
    } on Object {
      return;
    }
  }

  @override
  Future<void> dispose() => _player.dispose();
}
