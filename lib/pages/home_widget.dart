import 'package:flutter/material.dart';

import '../widgets/youtube_player_widget.dart';

class HomeWidget extends StatefulWidget {
  static const routePath = '/home';

  const HomeWidget({super.key});

  @override
  State<HomeWidget> createState() => _HomeWidgetState();
}

class _HomeWidgetState extends State<HomeWidget> {

  final videos = const [
    {
      "title": "Tears of Steel",
      "url": "http://localhost:8080/vod/iron_man/master.m3u8",
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,

      appBar: AppBar(
        backgroundColor: Colors.black,
        title: const Text(
          "Social Discovery",
          style: TextStyle(color: Colors.white),
        ),
      ),

      body: ListView.builder(
        itemCount: videos.length,
        itemBuilder: (context, index) {
          final video = videos[index];

          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              /// VIDEO PLAYER
              YoutubePlayerWidget(
                url: video["url"]!,
              ),

              /// TITLE
              Padding(
                padding: const EdgeInsets.all(12),
                child: Text(
                  video["title"]!,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),

              const Divider(
                color: Colors.grey,
                height: 1,
              ),
            ],
          );
        },
      ),
    );
  }
}
