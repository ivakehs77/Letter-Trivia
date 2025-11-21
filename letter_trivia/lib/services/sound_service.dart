import 'package:audioplayers/audioplayers.dart';

class SoundService {
  SoundService._();

  static final SoundService instance = SoundService._();

  final AudioPlayer _spinPlayer = AudioPlayer(playerId: 'spin')
    ..setReleaseMode(ReleaseMode.stop)
    ..setPlayerMode(PlayerMode.lowLatency);
  final AudioPlayer _correctPlayer = AudioPlayer(playerId: 'correct')
    ..setReleaseMode(ReleaseMode.stop)
    ..setPlayerMode(PlayerMode.lowLatency);
  final AudioPlayer _incorrectPlayer = AudioPlayer(playerId: 'incorrect')
    ..setReleaseMode(ReleaseMode.stop)
    ..setPlayerMode(PlayerMode.lowLatency);

  Future<void> playSpin() => _play(_spinPlayer, 'audio/spin.mp3');

  Future<void> playCorrect() => _play(_correctPlayer, 'audio/correct.mp3');

  Future<void> playIncorrect() => _play(_incorrectPlayer, 'audio/incorrect.mp3');

  Future<void> _play(AudioPlayer player, String assetPath) async {
    await player.stop();
    await player.play(AssetSource(assetPath));
  }
}

