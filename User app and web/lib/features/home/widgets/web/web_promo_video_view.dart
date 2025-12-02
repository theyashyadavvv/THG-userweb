import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';
import 'package:sixam_mart/util/dimensions.dart';
import 'package:get/get.dart';

class WebPromoVideoView extends StatefulWidget {
  const WebPromoVideoView({super.key});

  @override
  State<WebPromoVideoView> createState() => _WebPromoVideoViewState();
}

class _WebPromoVideoViewState extends State<WebPromoVideoView> {
  late VideoPlayerController _controller;
  bool _isInitialized = false;

  @override
  void initState() {
    super.initState();
    _controller = VideoPlayerController.asset('assets/video/promo_video.mp4')
      ..initialize().then((_) {
        setState(() {
          _isInitialized = true;
        });
        _controller.setVolume(0.0); // Mute to allow autoplay
        _controller.setLooping(true);
        _controller.play();
      }).catchError((error) {
        debugPrint('Video initialization failed: $error');
      });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: GetPlatform.isDesktop ? 480 : MediaQuery.of(context).size.width * 0.45,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(Dimensions.radiusDefault),
        color: Theme.of(context).cardColor,
        boxShadow: [BoxShadow(color: Colors.grey.withOpacity(0.1), spreadRadius: 1, blurRadius: 5, offset: const Offset(0, 1))],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(Dimensions.radiusDefault),
        child: _isInitialized
            ? SizedBox.expand(
                child: FittedBox(
                  fit: BoxFit.cover,
                  child: SizedBox(
                    width: _controller.value.size.width,
                    height: _controller.value.size.height,
                    child: VideoPlayer(_controller),
                  ),
                ),
              )
            : const Center(child: CircularProgressIndicator()),
      ),
    );
  }
}
