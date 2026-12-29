<h1 align="center">tunes</h1>
<p align="center">a music player for your terminal, for people who still keep their music in folders.</p>

![tunes playing a song, with its cover, lyrics and the queue](docs/playing.png)

point it at your music and it sorts everything by artist and album. pick something, press enter, get on with your day. the colours come from the cover of whatever you are looking at, so every album looks a little different.

tunes was a c program first. this is the same player written again in [blood](https://github.com/anomalyco/blood), a very young systems language. everything tunes does itself is blood. ffmpeg, pulseaudio and sqlite do the heavy lifting underneath, as the normal c libraries you already have.

## what it does

- plays flac, mp3, opus, ogg, m4a, wav, wavpack, ape, dsf and a few more, with no gap between tracks
- keeps the loudness even. it uses the replaygain tags in your files, and measures the ones that have none
- shows what happens to the sound on its way out, like `flac 16/44.1 → 32f/44.1`, and says so when something resamples it
- draws covers in any terminal, and sharp ones if you have ueberzugpp
- shows lyrics in time with the song, or bars that move with the music when there are none
- notices when you add or remove files, so you don't have to tell it
- opens a menu from anywhere with `tunes --m`, so a key in your window manager can pick the next song. it uses dmenu, and anything that works like it is fine too

![browsing artists and albums in tunes](docs/browse.png)

## install

you need linux, and:

- blood. their [readme](https://github.com/anomalyco/blood) has the install command. tunes is written for version 0.0.26, and blood offers to download that one if yours is newer
- clang, a c compiler, make and pkg-config
- the development files of ffmpeg, libpulse and sqlite

then:

```sh
git clone https://github.com/zygerria/tunes
cd tunes
make
make install
tunes ~/music
```

`make install` puts a link into `~/.local/bin`, so keep the folder where it is. your library is saved there too, in `library.db`. tunes remembers your music folders, next time `tunes` is enough.

blood warns that clang 23.1.6 gets some loops wrong. the makefile takes clang 22 if it finds it in `/usr/lib/llvm/22`. if yours is somewhere else, use `make BLOOD_CC=/path/to/clang`.

after a big ffmpeg update tunes may refuse to start and ask to be built again. `make clean && make` does that.

optional: ueberzugpp for sharp covers, dmenu for the menu, curl for lyrics, pactl to see what the sound card gets.

## keys

| key | what |
|---|---|
| `1` `2` `3` | artists, albums, playing |
| `j` `k` `h` `l` or arrows | move around |
| `enter` | play it |
| `a` | add it to the queue |
| `space` | pause |
| `n` `p` | next, previous |
| `,` `.` | back or forward 10 seconds |
| `-` `+` | volume |
| `/` | search |
| `L` | lyrics on or off |
| `f` | music folders |
| `q` | quit |

`?` shows all of them.

## good to know

- lyrics are off until you press `L`. then the artist, title, album and length of the song you are watching go to [lrclib.net](https://lrclib.net), which also sees your ip address. `tunes --help` says how to send that through tor. nothing else in tunes uses the internet.
- `D` deletes an album or a track from your disk, not only from the list. it asks first.
- blood is new and changes a lot. so far tunes was only built and used on one computer, with x11 and pulseaudio. if it breaks on yours, i'd like to hear about it.

## thanks

to [anomaly](https://github.com/anomalyco) for blood, to the people behind [ffmpeg](https://ffmpeg.org), [pulseaudio](https://www.freedesktop.org/wiki/Software/PulseAudio/) and [sqlite](https://sqlite.org), to [ueberzugpp](https://github.com/jstkdng/ueberzugpp) for the covers, and to everybody who types lyrics into [lrclib](https://lrclib.net).

the songs in the pictures don't exist. sorry.

## contact

zygerria@cock.lu

## license

gpl-3.0-or-later. the full text is in [LICENSE](LICENSE).
