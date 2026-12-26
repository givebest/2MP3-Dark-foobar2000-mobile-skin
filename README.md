# 2MP3 Dark for foobar2000 mobile

A black playback screen for foobar2000 on [iOS and iPadOS](https://www.foobar2000.org/ios) and [Android](https://www.foobar2000.org/android).

[Download 2MP3 Dark v1.1](build/2MP3.Dark.v1.1.fbskin)

<p>
  <img src="screenshots/portrait.png" width="31%" alt="2MP3 Dark player in portrait">
  <img src="screenshots/browse.png" width="31%" alt="Library with Internet Radio and Media Servers icons">
  <img src="screenshots/menu.png" width="31%" alt="Playback menu opened from the ellipsis button">
</p>

![2MP3 Dark player in landscape](screenshots/landscape.png)

Captured with foobar2000 2.26.5 on an Android 17 emulator. The test tracks use sample metadata and the default artwork.

## What's new in v1.1

- Four additional layouts keep playback controls closer to their original proportions on tall phones and wide screens.
- The **…** button in the upper right opens the playback menu. Available commands depend on the app and platform.
- The portrait seek bar leaves more room for system gestures along the screen edges.
- Matching icons cover Internet Radio, network locations, tools and navigation.

## Features

- Pure black background (`#000000`)
- Bold white track title, white album name and gray secondary text
- A separate composer line for classical tracks, or codec and bitrate for other tracks
- Play/pause, previous, next, repeat and shuffle
- Seek bar with elapsed and total time

## Aspect Ratio Support

| Orientation | Layouts |
| ----------- | ------- |
| Portrait    | 1:2 · 9:16 · 10:16 · 2:3 · 3:4 |
| Landscape   | 5:2 · 20:9 · 2:1 · 16:9 · 16:10 · 3:2 · 4:3 |

The long edge of each layout is 4000 px. The player chooses a layout based on the available window, which can be smaller than the full screen.

## Installation

### Android

1. Save the downloaded `2MP3.Dark.v1.1.fbskin` file to Downloads. Keep the `.fbskin` extension.
2. Open **Tools → Choose Skin → Browse for skin file…** in foobar2000 and select the file.
3. Under **User Skins**, tap **2MP3.Dark.v1.1**. If you import the same file again, choose the new entry with a suffix such as **(1)**.

### iOS and iPadOS

1. Share the downloaded `.fbskin` file with foobar2000 from Files, or copy it to foobar2000 using Finder or iTunes File Sharing.
2. Open **Choose Skin** in foobar2000 and select the imported 2MP3 Dark skin.

## Build from source

Run `python3 scripts/build_skin.py` from the repository root. It reads `skin/skindef.txt` and packages the declared layouts and referenced images into `build/` using only the Python standard library.

The new browse and header icons are already included as PNGs. To edit their vector shapes, update `scripts/render_icons.sh` and run `sh scripts/render_icons.sh` with `rsvg-convert` installed, then rebuild the skin.

## License

For personal use. Not affiliated with foobar2000 or Nullsoft.
