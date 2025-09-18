import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:toktik/presentation/screens/discover/discover_provider.dart';
import 'package:toktik/presentation/screens/discover/widgets/shared/video_scrollable_view.dart';

class DiscoverScreen extends StatelessWidget {
  const DiscoverScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final discoverProvider = context.watch<DiscoverProvider>(); //Opcion 1
    // final discoverProvider = Provider.of<DiscoverProvider>(context); //Opcion 2

    return Scaffold(
        body: discoverProvider.initialLoading
            ? const Center(
                child: CircularProgressIndicator(strokeWidth: 2),
              )
            : VideoScrollableView(videos: discoverProvider.videos));
  }
}
