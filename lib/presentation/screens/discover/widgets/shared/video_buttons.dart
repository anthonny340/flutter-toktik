import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import 'package:toktik/config/helpers/human_formats.dart';
import 'package:toktik/domain/entities/video_post.dart';

class VideoButtons extends StatelessWidget {
  final VideoPost video;

  const VideoButtons({super.key, required this.video});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        _CustomIconButton(
            value: video.likes,
            iconData: Icons.favorite_sharp,
            iconColor: Colors.red),
        const SizedBox(height: 10),
        _CustomIconButton(
            value: video.views, iconData: Icons.remove_red_eye_outlined
            // iconColor: Colors.red,
            ),
        const SizedBox(height: 10),
        SpinPerfect(
          infinite: true,
          duration: const Duration(seconds: 5),
          child: const _CustomIconButton(
              value: 0, iconData: Icons.play_circle_outline_outlined
              // iconColor: Colors.red,
              ),
        )
      ],
    );
  }
}

class _CustomIconButton extends StatelessWidget {
  final int value;
  final IconData iconData;
  final Color? color;

  const _CustomIconButton(
      {required this.value, required this.iconData, iconColor
      // Si iconColor se pasó como argumento, úsalo.
      //Si no, usa el valor por defecto: Colors.white.
      })
      : color = iconColor ?? Colors.white;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        IconButton(
            icon: Icon(
              iconData,
              color: color ?? Colors.white,
              size: 30,
            ),
            onPressed: () {}),
        if (value > 0) Text(HumanFormats.humanReadbleNumber(value.toDouble()))
      ],
    );
  }
}
