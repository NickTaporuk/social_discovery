import 'package:flutter/material.dart';
import 'package:media_kit/media_kit.dart';
import 'package:media_kit_video/media_kit_video.dart';

class YoutubePlayerWidget extends StatefulWidget {
  final String url;

  const YoutubePlayerWidget({
    super.key,
    required this.url,
  });

  @override
  State<YoutubePlayerWidget> createState() => _YoutubePlayerWidgetState();
}

class _YoutubePlayerWidgetState extends State<YoutubePlayerWidget> {
  late final Player player;
  late final VideoController controller;

  bool initialized = false;
  bool playing = false;

  @override
  void initState() {
    super.initState();

    player = Player(
      configuration: const PlayerConfiguration(
      logLevel: MPVLogLevel.debug,
    ),);
    controller = VideoController(player);

    _init();
  }

  Future<void> _init() async {
    await player.open(
      Media(widget.url),
      play: false,
    );

    setState(() {
      initialized = true;
      playing = false;
    });
  }

  void togglePlay() {
    if (playing) {
      player.pause();
    } else {
      player.play();
    }

    setState(() {
      playing = !playing;
    });
  }

  @override
  void dispose() {
    player.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (!initialized) {
      return const Center(
        child: CircularProgressIndicator(),
      );
    }

    return GestureDetector(
      onTap: togglePlay,
      child: Stack(
        alignment: Alignment.center,
        children: [

          /// VIDEO
          AspectRatio(
            aspectRatio: 16 / 9,
            child: Video(
              controller: controller,
            ),
          ),

          /// CENTER PLAY BUTTON
          if (!playing)
            Container(
              decoration: BoxDecoration(
                color: Colors.black.withOpacity(0.4),
                shape: BoxShape.circle,
              ),
              padding: const EdgeInsets.all(20),
              child: const Icon(
                Icons.play_arrow,
                color: Colors.white,
                size: 64,
              ),
            ),

          /// PAUSE BUTTON (optional overlay)
          if (playing)
            Positioned(
              bottom: 16,
              left: 16,
              child: IconButton(
                icon: const Icon(
                  Icons.pause,
                  color: Colors.white,
                ),
                onPressed: togglePlay,
              ),
            ),
        ],
      ),
    );
  }
}
