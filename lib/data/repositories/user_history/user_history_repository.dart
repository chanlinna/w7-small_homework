import 'package:w7_small_homework/model/songs/song.dart';

abstract class UserHistoryRepository {
  List<Song> getRecentSongs();

  void addSong(Song song);
}
