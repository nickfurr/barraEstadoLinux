import 'dart:io';

import 'package:flutter/material.dart';
import 'package:marquee/marquee.dart';
import 'package:mierda1/ui/reproductorUI/reproductorHandler.dart';

class PantallaSpoty extends StatefulWidget {
  const PantallaSpoty({super.key});

  @override
  State<PantallaSpoty> createState() => _PantallaSpotifyState();
}

class _PantallaSpotifyState extends State<PantallaSpoty> {
  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.ltr,
      child: Material(
        //type: MaterialType.transparency,
        color: const Color.fromARGB(255, 255, 255, 255),
        child: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              StreamBuilder(
                stream: SpotiHandler.instance.getStreamImage,
                initialData: "",
                builder: (context, pipe) {
                  String url = pipe.data!;

                  if(url.isEmpty){
                    return Icon(Icons.music_note, size: 185, color: Colors.grey);
                  } 
                  
                  ImageProvider imagen;

                  if(url.startsWith("http")){
                    imagen = NetworkImage(url);
                  } else {
                    imagen = FileImage(File(url));
                  }

                  return Image(
                    image: imagen,
                    width: 185,
                    height: 185,
                    fit: BoxFit.cover,
                  );
                },
              ),
              const SizedBox(height: 10),
              Container(
                width: 180,
                height: 30,
                child: StreamBuilder(
                  stream: SpotiHandler.instance.getStreamSong, // meter el singleton del stream
                  initialData: "Nombre de la canción muy larga...",
                  builder: (context, pipe) {
                    return Marquee(
                      text: pipe.data!,
                      style: TextStyle(fontSize: 18, color: Colors.black),
                      // --- MOVIMIENTO ---
                      scrollAxis: Axis.horizontal,
                      blankSpace: 20.0,
                      velocity: 50.0,
                      pauseAfterRound: Duration(seconds: 2),
                      startPadding: 10.0,
                      accelerationDuration: Duration(seconds: 1),
                      accelerationCurve: Curves.linear,
                      decelerationDuration: Duration(milliseconds: 500),
                      decelerationCurve: Curves.easeOut,

                      // --- LO NUEVO: ESTÉTICA PRO ---
                      fadingEdgeStartFraction: 0.1, // Suaviza la entrada
                      fadingEdgeEndFraction: 0.1, // Suaviza la salida
                    );
                  },
                ),
              ),
              const SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  TextButton(
                    onPressed: () {},
                    child: Image.asset(
                      "lib/assets/left-arrow.png",
                      width: 25,
                      height: 25,
                    ),
                  ),
                  StreamBuilder(
                    stream: SpotiHandler.instance.getStreamPause,
                    initialData: false,
                    builder: (context, pipe) {

                      String pause = "lib/assets/play-button.png";
                      String play = "lib/assets/pause.png";

                      String now = "";

                      if(pipe.data!){
                        now = play;
                      } else {
                        now = pause;
                      }

                      return TextButton(
                        onPressed: () {},
                        child: Image.asset(
                          now,
                          width: 25,
                          height: 25,
                        ),
                      );
                    },
                  ),
                  TextButton(
                    onPressed: () {},
                    child: Image.asset(
                      "lib/assets/right-arrow.png",
                      width: 25,
                      height: 25,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
