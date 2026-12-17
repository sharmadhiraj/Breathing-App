import 'package:breathing_app/features/session/domain/repositories/chime_player.dart';

class PlayChime {
  const PlayChime(this._player);

  final ChimePlayer _player;

  Future<void> call() => _player.play();
}
