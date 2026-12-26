# 2MP3 Dark for foobar2000 mobile

A black playback screen for foobar2000 on [iOS and iPadOS](https://www.foobar2000.org/ios) and [Android](https://www.foobar2000.org/android).

[Download 2MP3 Dark v1.2](https://github.com/givebest/2MP3-Dark-foobar2000-mobile-skin/releases/download/v1.2/2MP3.Dark.v1.2.fbskin) · [Previous version (v1.1)](build/2MP3.Dark.v1.1.fbskin)

<p>
  <img src="screenshots/portrait.png" width="31%" alt="2MP3 Dark player in portrait">
  <img src="screenshots/browse.png" width="31%" alt="Library with Internet Radio and Media Servers icons">
  <img src="screenshots/menu.png" width="31%" alt="Playback menu opened from the ellipsis button">
</p>

![2MP3 Dark player in landscape](screenshots/landscape.png)

Captured with foobar2000 2.26.5 on an Android 17 emulator. The test tracks use sample metadata and the default artwork.

## What's new in v1.2

- Genre and instrument, period and style, and file type and playlist now have distinct icons. Library and tool icons use rounded strokes that match the navigation bar.
- The seek bar has a thinner track and a solid round thumb. The touch area stays the same.
- Repeat and shuffle turn green when enabled. Pressing a playback button shows a lighter green.
- Artist names and audio details are easier to read on black. Both time labels use the same gray as the audio details.

## What's new in v1.1

- Four additional layouts keep playback controls closer to their original proportions on tall phones and wide screens.
- The **…** button in the upper right opens the playback menu. Available commands depend on the app and platform.
- The portrait seek bar leaves more room for system gestures along the screen edges.
- Matching icons cover Internet Radio, network locations, tools and navigation.

## Features

- Pure black background (`#000000`)
- Bold white track title, off-white album name and gray secondary text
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

1. Save the downloaded `2MP3.Dark.v1.2.fbskin` file to Downloads. Keep the `.fbskin` extension.
2. Open **Tools → Choose Skin → Browse for skin file…** in foobar2000 and select the file.
3. Under **User Skins**, tap **2MP3.Dark.v1.2**. If you import the same file again, choose the new entry with a suffix such as **(1)**.

### iOS and iPadOS

1. Share the downloaded `.fbskin` file with foobar2000 from Files, or copy it to foobar2000 using Finder or iTunes File Sharing.
2. Open **Choose Skin** in foobar2000 and select the imported 2MP3 Dark skin.

## Build from source

Run `python3 scripts/build_skin.py` from the repository root. It reads `skin/skindef.txt` and packages the declared layouts and referenced images into `build/` using only the Python standard library.

## Customize the skin

The [mobile skin format guide](https://wiki.hydrogenaudio.org/index.php?title=Foobar2000_Mobile%3ASkin_file_format) describes the layout and color settings. The 46 `icon*` and `header-*` entries match the two skins bundled with [foobar2000 for Android](https://www.foobar2000.org/android) 2.26.5. The app decides which screens share an icon.

| Change | Where to edit |
| --- | --- |
| Library, toolbar and playback graphics | Edit the SVG shapes and colors in `scripts/render_icons.sh`. Run `sh scripts/render_icons.sh` with `rsvg-convert` installed to regenerate the included PNGs. |
| Default artwork | Replace `skin/noart.png` or update `defaultart` in `skin/skindef.txt`. |
| Background, text and iOS navigation | In `skin/skindef.txt`, `match-system-theme: none` keeps the skin colors, `highlightcol` sets the iOS navigation tint, and the font entries control text color and emphasis. |
| Playback layout and metadata | Edit the portrait and landscape text files in `skin/`. Each button has a normal and a pressed image for each of its two states. |

Keep the skin text files in UTF-16 LE with a BOM. Rebuild the package after making changes.

## License

For personal use. Not affiliated with foobar2000 or Nullsoft.
