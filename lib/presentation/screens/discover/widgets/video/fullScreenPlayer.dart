import 'package:flutter/material.dart';
import 'package:toktik/presentation/screens/discover/widgets/video/video_background.dart';
import 'package:video_player/video_player.dart';

class Fullscreenplayer extends StatefulWidget {
  final String videoUrl;
  final String caption;
  const Fullscreenplayer({
    super.key,
    required this.videoUrl,
    required this.caption,
  });

  @override
  State<Fullscreenplayer> createState() => _FullscreenplayerState();
}

class _FullscreenplayerState extends State<Fullscreenplayer> {
  late VideoPlayerController controller;

  @override
  void initState() {
    super.initState();

    controller = VideoPlayerController.asset(widget.videoUrl)
      ..setVolume(0)
      ..setLooping(true)
      ..play()
      ..initialize().then((_) {
        // Ensure the first frame is shown after the video is initialized, even before the play button has been pressed.
        setState(() {});
      });
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder(
      future: controller.initialize(),
      builder: (context, snapshot) {
        //snapshot es el estado del Future
        //Estamos evaluando si no esta listo el video, si no esta listo
        //se muestra una animacion circular que significa "cargando"
        if (snapshot.connectionState != ConnectionState.done) {
          return const Center(
            child: CircularProgressIndicator(
              strokeWidth: 2,
            ),
          );
        }
        return GestureDetector(
          onTap: () {
            if (controller.value.isPlaying) {
              controller.pause();
              return;
            }
            controller.play();
          },
          child: AspectRatio(
            aspectRatio: controller.value.aspectRatio,
            child: Stack(
              children: [
                VideoPlayer(controller),
                // Gradiente
                VideoBackground(
                  stops: const [0.95, 1.0],
                ),

                // Texto
                Positioned(
                  bottom: 50,
                  left: 20,
                  child: _VideoCaption(
                    caption: widget.caption,
                  ),
                )
              ],
            ),
          ),
        );
      },
    );
  }
}

class _VideoCaption extends StatelessWidget {
  final String caption;

  const _VideoCaption({required this.caption});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final titleStyle = Theme.of(context).textTheme.titleLarge;
    return SizedBox(
      width: size.width * 0.6,
      child: Text(
        caption,
        maxLines: 2,
        style: titleStyle,
      ),
    );
  }
}
