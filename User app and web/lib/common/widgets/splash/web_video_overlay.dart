// Web implementation: uses `dart:html` to create a full-screen video element overlayed above the Flutter canvas.
import 'dart:html' as html;

/// Create a full-screen video element overlay that plays the given asset.
/// `assetRelativePath` should be the asset path relative to the web app root,
/// e.g. 'assets/splashscreen/Splash_screen_2.mp4'. This function resolves it
/// against `document.baseURI` so it works when the app is hosted under a
/// subdirectory (common after deploy).
void createVideoOverlay(String assetRelativePath) {
  try {
    // Remove any existing element first
    removeVideoOverlay();

    // Resolve relative path against the base URI so deployments under a
    // subpath still find the asset. document.baseUri usually ends with '/'.
    final base = html.document.baseUri ?? (html.window.location.origin + '/');
    final resolved = Uri.parse(base).resolve(assetRelativePath).toString();

    // To maximize the chance the video actually plays on deployed sites we
    // autoplay it muted (most browsers allow muted autoplay). This guarantees
    // visuals; audio can be optionally unmuted later after user interaction.
    final poster = Uri.parse(base).resolve('assets/image/thg-logo.png').toString();

    final video = html.VideoElement()
      ..src = resolved
      ..autoplay = true
      ..controls = false
      ..loop = false
      // `playsInline` property isn't defined on `dart:html`'s VideoElement in
      // all SDK versions; set the attribute explicitly for cross-browser support.
      ..setAttribute('playsinline', '')
      // Start muted so autoplay is allowed on most platforms. This shows the
      // visual splash reliably on deployed sites; audio can be unmuted later.
      ..muted = true
      ..setAttribute('poster', poster)
      ..style.position = 'fixed'
      ..style.top = '0'
      ..style.left = '0'
      ..style.width = '100%'
      ..style.height = '100%'
      ..style.objectFit = 'cover'
      ..style.zIndex = '2147483647' // very high
      ..style.backgroundColor = 'black';

    // Try to play; browsers may block autoplay with sound. We autoplay muted
    // which is allowed in most browsers. Log play state to console to aid
    // debugging on deployed sites.
    video.onCanPlay.listen((_) {
      try {
        video.play();
        html.window.console.log('splash: video can play, attempted play (muted)');
      } catch (e) {
        html.window.console.warn('splash: video play failed: ' + e.toString());
      }
    });

    // If there is an error (404s or server path issues), try a fallback absolute
    // '/assets/...' path which some hosting setups expect.
    video.onError.listen((ev) {
      try {
        html.window.console.warn('splash: video error, trying absolute assets path');
        video.src = Uri.parse(base).resolve('/assets/splashscreen/Splash_screen_2.mp4').toString();
        video.load();
        video.play();
      } catch (_) {}
    });

    html.document.body?.append(video);
  } catch (e) {
    // ignore errors
  }
}

/// Remove the overlay video element if present.
void removeVideoOverlay() {
  try {
    final existing = html.document.querySelectorAll('video');
    for (final el in existing) {
      // Only remove if it looks like our overlay (we can't easily tag it across reloads)
      // We'll stop and remove all full-screen videos to be safe.
      try {
        (el as html.VideoElement).pause();
      } catch (_) {}
      el.remove();
    }
  } catch (e) {
    // ignore
  }
}
