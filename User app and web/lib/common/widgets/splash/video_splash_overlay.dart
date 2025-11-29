import 'dart:async';

import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';
// Conditional import: use a real DOM overlay on web and a no-op stub otherwise.
import 'web_video_overlay_stub.dart'
  if (dart.library.html) 'web_video_overlay.dart';
import 'package:flutter/foundation.dart' show kIsWeb;

/// Simple splash overlay that plays an asset video (with audio) for 4 seconds
/// and then hides itself. It's safe to place on top of the app's widget tree.
class VideoSplashOverlay extends StatefulWidget {
  const VideoSplashOverlay({super.key});

  /// A single-app-wide flag so we only show the splash once per session.
  static bool _shown = false;

  static bool get hasShown => _shown;

  @override
  State<VideoSplashOverlay> createState() => _VideoSplashOverlayState();
}

class _VideoSplashOverlayState extends State<VideoSplashOverlay> {
  VideoPlayerController? _controller;
  bool _visible = true;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    // If already shown, hide immediately.
    if (VideoSplashOverlay._shown) {
      _visible = false;
      return;
    }

    // Web: the video_player's platform view can be occluded by the CanvasKit
    // renderer. Create a DOM video overlay for web to guarantee visibility.
    if (kIsWeb) {
      try {
        // Pass a relative asset path (resolved by the web helper). Avoid a
        // leading '/' so resolving against document.baseUri works for apps
        // hosted under a subpath.
        createVideoOverlay('assets/splashscreen/Splash_screen_2.mp4');
      } catch (_) {}
      _timer = Timer(const Duration(seconds: 4), () {
        if (mounted) {
          setState(() {
            _visible = false;
            VideoSplashOverlay._shown = true;
          });
        }
        try {
          removeVideoOverlay();
        } catch (_) {}
      });
      return;
    }

  // Non-web: use the Flutter video_player widget.
  // On mobile/desktop the asset key includes the `assets/` prefix as
  // declared in pubspec.yaml, so pass that full path. For web we use the
  // DOM overlay above which expects the served URL '/assets/...'.
  _controller = VideoPlayerController.asset('assets/splashscreen/Splash_screen_2.mp4');

    _controller!.initialize().then((_) async {
      // Try to play with sound if allowed.
      try {
        if (_controller != null) {
          await _controller!.setVolume(1.0);
          await _controller!.play();
        }
      } catch (_) {}

      _timer = Timer(const Duration(seconds: 4), () {
        if (mounted) {
          setState(() {
            _visible = false;
            VideoSplashOverlay._shown = true;
          });
        }
      });
    }).catchError((_) {
      _timer = Timer(const Duration(seconds: 4), () {
        if (mounted) {
          setState(() {
            _visible = false;
            VideoSplashOverlay._shown = true;
          });
        }
      });
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    _controller?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (!_visible) return const SizedBox.shrink();

    return Positioned.fill(
      child: Container(
        color: Colors.black,
        alignment: Alignment.center,
        child: _controller != null && _controller!.value.isInitialized
            ? FittedBox(
                fit: BoxFit.cover,
                child: SizedBox(
                  width: _controller!.value.size.width,
                  height: _controller!.value.size.height,
                  child: VideoPlayer(_controller!),
                ),
              )
            : const SizedBox.shrink(),
      ),
    );
  }
}
