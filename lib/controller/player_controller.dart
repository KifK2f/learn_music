import 'package:flutter/material.dart';
import 'package:learn_music/views/player_view.dart';

import '../model/raw_model/song.dart';

class MyPlayerController extends StatefulWidget {
  final Song songToPlay;
  final List<Song> playlist;

  const MyPlayerController({required this.songToPlay, required this.playlist});

  @override
  State<StatefulWidget> createState() {
    return MyPlayerControllerState();
  }

}

class MyPlayerControllerState extends State<MyPlayerController>{
  late Song song;
  Duration position = const Duration(seconds: 0);
  Duration maxDuration = const Duration(seconds: 0);

  @override
  void initState() {
    super.initState();
    song = widget.songToPlay;
  }

  @override
  void dispose() {
  // On va devoir supprimer des choses étant donné qu'on a un initstate
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => PlayerView(
      song: song,
    onRepeatPressed: onRepeatPressed,
    onShufflePressed: onShufflePressed,
    onForwardPressed: onForwardPressed,
    onRewindPressed: onRewindPressed,
    onPlayPausePressed: onPlayPausePressed,
    onPositionChanged: onPositionChanged,
    maxDuration: position,
    position: maxDuration,
  );

  onForwardPressed(){

  }

  onRewindPressed(){

  }

  onRepeatPressed(){

  }

  onPlayPausePressed(){

  }

  onShufflePressed(){

  }

  onPositionChanged(double newPosition){

  }

}