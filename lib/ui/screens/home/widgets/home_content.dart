import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:w7_small_homework/model/songs/song.dart';
import 'package:w7_small_homework/ui/screens/home/view_model/home_view_model.dart';
import 'package:w7_small_homework/ui/states/settings_state.dart';
import 'package:w7_small_homework/ui/theme/theme.dart';

class HomeContent extends StatelessWidget {
  const HomeContent({super.key});

  @override
  Widget build(BuildContext context) {
    HomeViewModel homeViewModel = context.watch<HomeViewModel>();
    AppSettingsState settingsState = context.read<AppSettingsState>();

    return Container(
      color: settingsState.theme.backgroundColor,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          const SizedBox(height: 16),
          Text("Home", style: AppTextStyles.heading),

          const SizedBox(height: 20),

          Text("Your Recent Songs", style: AppTextStyles.body),
          const SizedBox(height: 10,),
          Column(
            children: homeViewModel.recentSongs.map((song) {
              return Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: SongTile(
                  song: song, 
                  isPlaying: homeViewModel.currentSong == song, 
                  onTap: ()=> homeViewModel.playSong(song)
                ),
              );
            }).toList(),
          ),

          const SizedBox(height: 30),

          Text("Your might also like", style: AppTextStyles.body),
          const SizedBox(height: 10),
          Column(
            children: homeViewModel.recommendedSongs.map((song) {
              return Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: SongTile(
                  song: song,
                  isPlaying: false,
                  onTap: () => homeViewModel.playSong(song),
                ),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }
}

class SongTile extends StatelessWidget {
  const SongTile({
    super.key,
    required this.song,
    required this.isPlaying,
    required this.onTap,
  });

  final Song song;
  final bool isPlaying;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      onTap: onTap,
      title: Text(song.title),
      trailing: Text(
        isPlaying ? "Playing" : "",
        style: TextStyle(color: Colors.amber),
      ),
    );
  }
}
