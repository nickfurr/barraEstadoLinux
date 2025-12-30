import 'dart:async';
import 'dart:io';

import 'package:flutter/material.dart';

class SpotiHandler {
  static final SpotiHandler instance = SpotiHandler._internal();
  SpotiHandler._internal();

  final _imagenPiper = StreamController<String>();
  final _pausePiper = StreamController<bool>();
  final _nameSongPiper = StreamController<String>();

  Stream<String> get getStreamImage => _imagenPiper.stream;
  Stream<bool> get getStreamPause => _pausePiper.stream;
  Stream<String> get getStreamSong => _nameSongPiper.stream;

  void setImagePlayer(String source){
    source.trim();
    _imagenPiper.add(source);  
  }

  void setPausePlayer(bool state){
    _pausePiper.add(state);
  }

  void setNameSong(String name){
    _nameSongPiper.add(name);
  }
}