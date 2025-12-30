import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/material.dart';
import 'package:mp3_palyer_app/models/number.dart';

class Item extends StatefulWidget {
  const Item({super.key, required this.number});
  final Number number;

  @override
  State<Item> createState() => _ItemState();
}

class _ItemState extends State<Item> {
  late AudioPlayer player;
  bool isPlaying = false;

  @override
  void initState() {
    super.initState();
    player = AudioPlayer();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 70,
      color: Colors.white,
      child: Row(
        children: [
          SizedBox(
            height: 90,
            width: 80,
            child: Image.asset(
              widget.number.image ?? 'assets/images/music12.jpg',
            ),
          ),
          Padding(
            padding: EdgeInsets.only(left: 15),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [Text(widget.number.name ?? 'Unknown')],
            ),
          ),
          Spacer(flex: 1),
          IconButton(
            onPressed: () async {
              if (isPlaying) {
                await player.pause();
              } else {
                await player.play(AssetSource(widget.number.sound));
              }

              setState(() {
                isPlaying = !isPlaying;
              });
            },

            icon: Icon(isPlaying ? Icons.pause : Icons.play_arrow, size: 30),
          ),
        ],
      ),
    );
  }
}
