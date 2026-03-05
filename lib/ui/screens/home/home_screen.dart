import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:w7_small_homework/data/repositories/songs/song_repository.dart';
import 'package:w7_small_homework/data/repositories/user_history/user_history_repository.dart';
import 'package:w7_small_homework/ui/screens/home/view_model/home_view_model.dart';
import 'package:w7_small_homework/ui/screens/home/widgets/home_content.dart';
import 'package:w7_small_homework/ui/states/player_state.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    SongRepository songRepository = context.read<SongRepository>();
    PlayerState playerState = context.watch<PlayerState>();
    UserHistoryRepository userHistory = context.read<UserHistoryRepository>();

    return ChangeNotifierProvider<HomeViewModel>(
      create: (_) => HomeViewModel(
        songRepository: songRepository,
        playerState: playerState,
        userHistoryRepository: userHistory,
      ),
      child: const HomeContent(),
    );
  }
}
