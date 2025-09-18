import 'package:flutter/material.dart';
import 'package:toktik/domain/entities/video_post.dart';
import 'package:toktik/domain/repositories/video_posts_repository.dart';
// import 'package:toktik/infrastructure/models/local_video_model.dart';
// import 'package:toktik/shared/data/local_video_post.dart';

class DiscoverProvider extends ChangeNotifier {
  final VideoPostsRepository videoRepository;

  bool initialLoading = true;
  List<VideoPost> videos = [];

  DiscoverProvider({
    required this.videoRepository,
  });

  Future<void> loadNextPage() async {
    //Simular una comunicacion http asincrona

    await Future.delayed(const Duration(seconds: 2));

    // final List<VideoPost> newVideos = videoPosts
    //     .map(
    //       (video) => LocalVideoModel.fromJsonMap(video).toVideoPostEntity(),
    //     )
    //     .toList();
    final newVideos = await videoRepository.getTrendingVideosByPage(1);

    // TODO: cargar videos
    videos.addAll(newVideos);
    initialLoading = false;
    notifyListeners();
  }
}
