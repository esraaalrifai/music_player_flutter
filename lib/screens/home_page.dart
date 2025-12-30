import 'package:flutter/material.dart';
import 'package:mp3_palyer_app/components/item.dart';
import 'package:mp3_palyer_app/models/number.dart';

class HomePage extends StatelessWidget {
  HomePage({super.key});
  final List<Number> numbers = [
    Number(
      sound:
          'sounds/legacy-of-bizet-habanera-hip-hop-background-music-for-video-33-sec-453304 (1).mp3',
    ),
    Number(
      sound:
          'sounds/legacy-of-bizet-habanera-hip-hop-background-music-for-video-33-sec-453304 (1).mp3',
    ),
    Number(
      sound:
          'sounds/legacy-of-bizet-habanera-hip-hop-background-music-for-video-33-sec-453304 (1).mp3',
    ),
    Number(
      sound:
          'sounds/legacy-of-bizet-habanera-hip-hop-background-music-for-video-33-sec-453304 (1).mp3',
    ),
    Number(
      sound:
          'sounds/legacy-of-bizet-habanera-hip-hop-background-music-for-video-33-sec-453304 (1).mp3',
    ),
    Number(
      sound:
          'sounds/legacy-of-bizet-habanera-hip-hop-background-music-for-video-33-sec-453304 (1).mp3',
    ),
    Number(
      sound:
          'sounds/legacy-of-bizet-habanera-hip-hop-background-music-for-video-33-sec-453304 (1).mp3',
    ),
    Number(
      sound:
          'sounds/legacy-of-bizet-habanera-hip-hop-background-music-for-video-33-sec-453304 (1).mp3',
    ),
    Number(
      sound:
          'sounds/legacy-of-bizet-habanera-hip-hop-background-music-for-video-33-sec-453304 (1).mp3',
    ),
    Number(
      sound:
          'sounds/legacy-of-bizet-habanera-hip-hop-background-music-for-video-33-sec-453304 (1).mp3',
    ),
    Number(
      sound:
          'sounds/legacy-of-bizet-habanera-hip-hop-background-music-for-video-33-sec-453304 (1).mp3',
    ),
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      endDrawer: Drawer(child: Container()),
      backgroundColor: Color(0xFFe6e6e6),
      appBar: AppBar(
        iconTheme: IconThemeData(size: 35),
        centerTitle: true,
        title: Text('Music Player'),
        backgroundColor: Color(0xFFe6e6e6),
      ),
      body: ListView.builder(
        itemCount: numbers.length,
        itemBuilder: (context, index) {
          return Padding(
            padding: EdgeInsets.only(bottom: 10),
            child: Item(number: numbers[index]),
          );
        },
      ),
    );
  }
}
