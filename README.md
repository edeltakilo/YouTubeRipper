# YouTubeRipper

A tiny Windows tool that downloads the audio of a YouTube video or playlist as MP3 files.

## Setup (first time only)

This repo doesn't include the two helper programs it relies on. Double-click **`setup.bat`** to download them automatically:

- [`yt-dlp.exe`](https://github.com/yt-dlp/yt-dlp/releases/latest) - does the downloading
- [`ffmpeg.exe`](https://github.com/BtbN/FFmpeg-Builds/releases) - converts the audio to MP3

If the script fails, download both manually and put them in the same folder as `rip.bat`.

## Usage

1. Double-click **`rip.bat`**.
2. Paste a YouTube video URL or playlist URL and press Enter.
3. When it finishes it will say "Done" and ask you to press any key.

MP3s are saved in the same folder as `rip.bat`, named after the video title.

## Notes

- Keeping `yt-dlp.exe` up to date matters; YouTube changes often and old versions break. Delete `yt-dlp.exe` and run `setup.bat` again to refresh it.
- Only download content you have the right to download.
