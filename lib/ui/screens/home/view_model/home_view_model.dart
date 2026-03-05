import 'package:flutter/material.dart';
import 'package:w7_small_homework/data/repositories/songs/song_repository.dart';
import 'package:w7_small_homework/data/repositories/user_history/user_history_repository.dart';
import 'package:w7_small_homework/model/songs/song.dart';
import 'package:w7_small_homework/ui/states/player_state.dart';

class HomeViewModel extends ChangeNotifier {
  final SongRepository songRepository;
  final UserHistoryRepository userHistoryRepository;
  final PlayerState playerState;

  HomeViewModel({
    required this.songRepository,
    required this.userHistoryRepository,
    required this.playerState
  }) {
    playerState.addListener(notifyListeners);
  }

  List<Song> get recentSongs => userHistoryRepository.getRecentSongs();

  List<Song> get recommendedSongs {
    List<Song> songs = songRepository.fetchSongs();

    return songs.take(3).toList();
  }

  Song? get currentSong => playerState.currentSong;

  void playSong(Song song) {
    playerState.start(song);
  }

  void stopSong() {
    playerState.stop();
  }

}
