import 'package:flutter/widgets.dart';
import 'package:w7_small_homework/data/repositories/user_history/user_history_repository.dart';

import '../../model/songs/song.dart';

class PlayerState extends ChangeNotifier {
  final UserHistoryRepository userHistoryRepository;

  PlayerState({required this.userHistoryRepository});

  Song? _currentSong;

  Song? get currentSong => _currentSong;

  void start(Song song) {
    _currentSong = song;
    userHistoryRepository.addSong(song);
    notifyListeners();
  }

  void stop() {
    _currentSong = null;

    notifyListeners();
  }
}
