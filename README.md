<div align="center">

# PlasMusic Toolbar


PlasMusic Toolbar is a KDE Plasma widget that shows current playback information and provides playback controls. This fork contains additional Full View media and synced-lyrics features maintained independently from upstream.

Based on [jojo-chaechae's fork](https://github.com/jojo-chaechae/plasmusic-toolbar) of the original [PlasMusic Toolbar](https://github.com/ccatterina/plasmusic-toolbar) by ccatterina.

</div>

## 🔧 Changes in this version

Compared with jojo-chaechae's fork:

- Progress and volume sliders use the KDE highlight color. Album cover colors are optional.
- Album covers of any shape fit in a fixed square area, and only the lyrics use the extra width of a wider Full View.
- Long mini-lyrics lines wrap in the Full View, and their space is kept while lyrics load.
- Korean lyrics are romanized again, and inflected Japanese words no longer keep their kanji.
- Panel items can be reordered, and the panel can expand to fit the song info (from upstream pull requests by RodrigoTR04).
- Players reporting a position past the end of the track are handled (from an upstream pull request by Damglador).

## 🧩 Compatibility

- Compatible with KDE Plasma 6.0.4 and newer.
- Last compatible release for older Plasma 6 versions: [**v3.7.0**](https://github.com/ccatterina/plasmusic-toolbar/tree/v3.7.0)
- Plasma 5: a Plasma 5 version of the widget is available in the `plasma5` branch: https://github.com/ccatterina/plasmusic-toolbar/tree/plasma5


## ✨ Features

- **🎵 Now Playing** — Title, artist and album art shown right in the KDE panel.
- **⏯️ Playback Controls** — Play, pause, skip and go back without leaving the panel.
- **📸 Full View** — Popup with album art, full playback controls (shuffle, repeat included), volume and seek bar.
- **🎼 Synced Mini-Lyrics** — Optional LRCLIB-backed lyrics with clickable timestamp seeking, line wrapping or horizontal scrolling, configurable intermission markers, and experimental glow animation.
- **🔤 Lyrics Romanization** — Korean, Japanese and Chinese lyrics transliterated to the latin alphabet, in place of the original line.
- **🖼️ Combined Media View** — Configure album art and mini-lyrics together, including their order, position above or below playback controls, spacing, padding, and album-art visibility.
- **🔀 Preferred Source** — Choose which media player the widget should follow.
- **🖥️ Flexible Layout** — Works in horizontal and vertical panels, and as a desktop widget.
- **🎨 Deep Customization** — Optional album-art-derived slider colors, panel item order, fonts, panel visibility, scrolling behavior, playback-section layout, keep-open behavior, and more.

All media info (title, artist, cover art url, playback state) is read from your media player via **[MPRIS2](https://specifications.freedesktop.org/mpris-spec/latest/)**. The same interface is used to send playback and other commands back to the player.

### Synced lyrics

Mini-lyrics are disabled by default and can be enabled in **Full View → Media → Show mini-lyrics**. When enabled, the widget queries [LRCLIB](https://lrclib.net/) for synced lyrics using the current track metadata.

- Click a lyric line to seek to its timestamp when the player supports seeking.
- Long lyric lines wrap in the Full View, or can scroll horizontally while the active line is displayed.
- Large timing gaps can be shown as a `♪` intermission row. The gap threshold is configurable in seconds and defaults to 8 seconds.
- The experimental animation selector currently provides `None` and `Glow sweep`.
- Lyrics are unavailable when LRCLIB has no matching synced lyrics or network access is unavailable.

### Romanization

CJK lyrics can be transliterated to the latin alphabet, configured separately for the panel (**Panel View → Romanize Korean, Japanese and Chinese**) and the popup (**Full View → Romanize Korean, Japanese and Chinese**). Romanization replaces the original line. Everything runs offline, from tables shipped with the widget.

The script is detected once per song, from all of its lines together, since a single line of Japanese is often indistinguishable from Chinese.

- **Korean** uses Revised Romanization, including the sound changes across syllable boundaries: 독립문 becomes `dongnimmun`, not `doklipmun`.
- **Chinese** uses Hanyu Pinyin with tone marks. Polyphonic characters are resolved through a word list, so 长大 is `zhǎng dà` while 长发 is `cháng fà`. Syllables are separated individually, as word boundaries cannot be recovered from the text.
- **Japanese** uses Hepburn for kana plus offline UniDic/JMdict word readings for common kanji and inflected forms — 君の名は becomes `kimi no na wa`. Unknown kanji are left in place rather than guessed, since readings depend on the surrounding word.


## 📦 Installation

This version uses the same widget ID as jojo-chaechae's fork (`plasmusic-toolbar-fork`), so installing one replaces the other and keeps its settings.

### One-liner

Installs (or upgrades) the widget and optionally restarts PlasmaShell:

Bash or Zsh:

```sh
bash <(curl -s https://raw.githubusercontent.com/Ter0zak/ter0music-toolbar/main/install.sh)
```

Fish (the default shell on CachyOS):

```fish
bash (curl -s https://raw.githubusercontent.com/Ter0zak/ter0music-toolbar/main/install.sh | psub)
```

To install from a specific branch:

Bash or Zsh:

```sh
PLASMUSIC_BRANCH=testing bash <(curl -s https://raw.githubusercontent.com/Ter0zak/ter0music-toolbar/main/install.sh)
```

Fish:

```fish
PLASMUSIC_BRANCH=testing bash (curl -s https://raw.githubusercontent.com/Ter0zak/ter0music-toolbar/main/install.sh | psub)
```

### KDE store

The KDE Store listing is for the upstream project and does not include this fork's additional features:

- https://store.kde.org/p/2128143


### Manual
1. Clone the repository:
    ```sh
    git clone https://github.com/Ter0zak/ter0music-toolbar.git /tmp/ter0music-toolbar
    ```

2. Install the widget:

    ```sh
    kpackagetool6 -i /tmp/ter0music-toolbar/src/ --type Plasma/Applet
    ```

3. Upgrading the widget:

    ```sh
    kpackagetool6 -u /tmp/ter0music-toolbar/src/ --type Plasma/Applet
    ```

4. Restart PlasmaShell after installation or an upgrade:

    ```sh
    systemctl --user restart plasma-plasmashell
    ```

    This can take up to a minute if PlasmaShell is slow to close. If your system does not run PlasmaShell as a systemd service, use `plasmashell --replace` instead.

5. Removing the widget:

    ```sh
    kpackagetool6 -r plasmusic-toolbar-fork --type Plasma/Applet
    ```


## 🌍 Translations

Want to help translate PlasMusic Toolbar into your language? See [TRANSLATIONS.md](TRANSLATIONS.md) for instructions.

## 🖼️ Screenshots

Screenshots for the fork's Full View media and mini-lyrics features are still needed. Tracked in [issue #9](https://github.com/jojo-chaechae/plasmusic-toolbar/issues/9).
