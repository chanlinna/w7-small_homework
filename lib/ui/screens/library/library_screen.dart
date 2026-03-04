import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:w7_small_homework/data/repositories/songs/song_repository.dart';
import 'package:w7_small_homework/ui/screens/library/view_model/library_view_model.dart';
import 'package:w7_small_homework/ui/screens/library/widgets/library_content.dart';
import 'package:w7_small_homework/ui/states/player_state.dart';

class LibraryScreen extends StatelessWidget {
  const LibraryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    SongRepository songRepository = context.read<SongRepository>();
    PlayerState playerState = context.watch<PlayerState>();

    return ChangeNotifierProvider<LibraryViewModel>(
      create: (_) {
        final viewModel = LibraryViewModel(
          songRepository: songRepository,
          playerState: playerState,
        );
        viewModel.init();
        return viewModel;
      },
      child: const LibraryContent(),
    );
  }
}
