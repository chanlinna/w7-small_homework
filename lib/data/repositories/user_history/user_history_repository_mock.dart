import 'package:w7_small_homework/data/repositories/user_history/user_history_repository.dart';
import 'package:w7_small_homework/model/songs/song.dart';

class UserHistoryRepositoryMock implements UserHistoryRepository {
  final List<Song> _recentSongs = [];

  @override
  List<Song> getRecentSongs() {
    return _recentSongs;
  }

  @override
  void addSong(Song song) {
    _recentSongs.add(song);

    if (_recentSongs.length > 3) {
      _recentSongs.removeAt(0);
    }
  }
}
