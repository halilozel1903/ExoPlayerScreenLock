# ExoPlayer Screen Lock

[![CI](https://github.com/halilozel1903/ExoPlayerScreenLock/actions/workflows/ci.yml/badge.svg)](https://github.com/halilozel1903/ExoPlayerScreenLock/actions/workflows/ci.yml)

![ExoPlayer](https://miro.medium.com/max/1400/1*4u9gHCST9NfXnr-xlUO9tg.png)

A video player for Android with two features of the big streaming apps: full screen, and a lock that keeps a stray touch from stopping the video. Built with [Media3 ExoPlayer](https://developer.android.com/media/media3/exoplayer) and a custom controller in XML.

## Screenshots

| Portrait | Controls locked | Full screen |
| :---: | :---: | :---: |
| <img src="docs/screenshots/portrait.png" width="220" alt="Portrait"> | <img src="docs/screenshots/locked.png" width="220" alt="Controls locked"> | <img src="docs/screenshots/fullscreen.png" width="220" alt="Full screen"> |

## Custom controller

`PlayerView` takes its controls from the layout in `app:controller_layout_id`. Views with a known id, such as `@id/exo_pause` and `@id/exo_progress`, work without any code. The layout is [`custom_controller.xml`](app/src/main/res/layout/custom_controller.xml), and it adds two buttons of its own, for the lock and for full screen. They are wired up in [`MainActivity`](app/src/main/java/com/halil/ozel/exoplayerscreenlock/MainActivity.kt).

## Full screen

The button turns the video to landscape and hides the system bars. The activity handles the rotation itself (`android:configChanges`), so the video plays on without a break. Back leaves full screen first and then the app.

## Screen lock

The lock hides all controls but itself, and the back gesture does nothing. Tap the video and then the lock to get the controls back.

## Playback in the background

The player is created in `onStart` and released in `onStop`. The position and the play state are kept, so the video goes on where it stopped.

The video is [Tears of Steel](https://mango.blender.org/), an open movie by the Blender Foundation (CC BY 3.0), hosted by the [Shaka Player](https://github.com/shaka-project/shaka-player) project.

## Run it

Open the project in a current Android Studio and run the `app` configuration, or build it from the command line with JDK 21:

```bash
git clone https://github.com/halilozel1903/ExoPlayerScreenLock.git
cd ExoPlayerScreenLock
./gradlew installDebug
```

## Support

If this project helped you, you can [buy me a coffee](https://www.buymeacoffee.com/halilozel1903).

## License

MIT, see [LICENSE](LICENSE).
