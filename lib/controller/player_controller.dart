import 'dart:math';

import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/material.dart';
import 'package:learn_music/model/enums/media_type.dart';
import 'package:learn_music/views/player_view.dart';

import '../model/raw_model/song.dart';

class MyPlayerController extends StatefulWidget {
  final Song songToPlay;
  final List<Song> playlist;
  final Color backgroundColor;

  const MyPlayerController({required this.songToPlay, required this.playlist, required this.backgroundColor});

  @override
  State<StatefulWidget> createState() {
    return MyPlayerControllerState();
  }

}

class MyPlayerControllerState extends State<MyPlayerController>{
  late Song song;
  late AudioPlayer audioPlayer;
  AudioCache? audioCache;
  Duration position = const Duration(seconds: 0);
  Duration maxDuration = const Duration(seconds: 0);
  bool playShuffle = false;
  bool repeat = false;
  IconData iconData = Icons.play_circle;

  @override
  void initState() {
    super.initState();
    song = widget.songToPlay;
    setupPlayer();
  }

  @override
  void dispose() {   // On va devoir supprimer des choses étant donné qu'on a un initstate
    clearPlayer();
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
    maxDuration: maxDuration,
    // position: position,
    position: position > maxDuration ? maxDuration : position,
    repeat: repeat,
    shuffle: playShuffle,
    playPauseIcon: iconData,
    backgroundColor: widget.backgroundColor,
  );

  onForwardPressed(){
    final newSong = (playShuffle) ? randomSong() : nextSong();
    song = newSong;
    clearPlayer();
    setState(() {
      position = const Duration(seconds: 0);
      maxDuration = const Duration(seconds: 0);
    });
    setupPlayer();
  }

  onRewindPressed(){
    final newSong = (playShuffle) ? randomSong() : previousSong();
    song = newSong;
    clearPlayer();
    setState(() {
      position = const Duration(seconds: 0);
      maxDuration = const Duration(seconds: 0);
    });
    setupPlayer();
  }

  onRepeatPressed(){
    setState(() {
      repeat = !repeat;
    });
  }

  onPlayPausePressed() async{
    // print("playing");
    final state = audioPlayer.state;
    switch (state) {
      case PlayerState.completed : //Quand la musique est fini d'etre jouer et aller à la suivante
        (repeat) ? audioPlayer.seek(const Duration(seconds: 0)) : onForwardPressed(); //Si on se retrouve en repeat quand la chanson sera finie on reviendra au début
        break;
      case PlayerState.disposed:
      case PlayerState.stopped :
        setupPlayer();
        break;
      case PlayerState.playing :
        await audioPlayer.pause();
        break;
      case PlayerState.paused :
        await audioPlayer.resume();
        break;
    }
  }

  onShufflePressed(){
    setState(() {
      playShuffle = !playShuffle;
    });
  }

  onPositionChanged(double newPosition){
    final newDuration = Duration(seconds: newPosition.toInt());
    audioPlayer.seek(newDuration);
  }

  Future<String> pathForInApp() async {
    String string = "";
    audioCache = AudioCache();
    if (audioCache != null ) {
      final uri = await audioCache!.load(song.path);
      string = uri.toString();
      return string;
    } else {
      return string;
    }
  }

  // setupPlayer() async {
  //   audioPlayer = AudioPlayer();
  //   final url = (song.mediaType == MediaType.internet) ?  song.path : await pathForInApp(); //Si c'est une chanson d'internet ou de mon App
  //   await audioPlayer.play(UrlSource(url));
  // }

  onStateChange(PlayerState state){
    setState(() {
      switch (state) {
        case PlayerState.playing :
          iconData = Icons.pause_circle;
          break;
        case PlayerState.paused :
          iconData =  Icons.play_circle;
          break;
        case PlayerState.stopped :
        case PlayerState.disposed :
          iconData = Icons.play_circle;
        case PlayerState.completed :
          break;
      }
    });
  }

  onDurationChange(Duration duration){
    setState(() {
      maxDuration = duration;
    });
  }

  onAudioPositionChanged(Duration newPosition){
    setState(() {
      position = newPosition;
    });
  }

  setupPlayer() async {
    audioPlayer = AudioPlayer();
    audioPlayer.onPlayerStateChanged.listen(onStateChange);
    audioPlayer.onDurationChanged.listen(onDurationChange);
    audioPlayer.onPositionChanged.listen(onAudioPositionChanged);
    final Source source = (song.mediaType == MediaType.internet)
        ? UrlSource(song.path)
        : AssetSource(song.path);
    await audioPlayer.play(source);
  }

  clearPlayer(){
    audioPlayer.stop();
    audioPlayer.dispose();
    if (audioCache != null) audioCache?.clearAll();
    audioCache = null;
  }

  Song previousSong(){
    final index = widget.playlist.indexWhere((song) => song.title == this.song.title);
    final int newIndex = (index ==0)
        ? widget.playlist.length - 1 : index - 1;
    return widget.playlist[newIndex];
  }

  Song nextSong(){
    final index = widget.playlist.indexWhere((song) => song.title == this.song.title);
    final int newIndex = (index < widget.playlist.length - 1) //-1  car on veux cvérifier si c'est la dernière cahnason et car l'index commence à 0
        ? index + 1 : 0;
    return widget.playlist[newIndex];
  }

  Song randomSong(){
    final int index = Random().nextInt(widget.playlist.length);
    final newSong = widget.playlist[index];
    return newSong;
  }

}