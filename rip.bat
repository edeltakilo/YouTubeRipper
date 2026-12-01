@echo off
setlocal
set "YTDLP=%~dp0yt-dlp.exe"
set "FFMPEG=%~dp0ffmpeg.exe"
set "URL="

echo Paste the YouTube playlist URL:
set /p URL=

"%YTDLP%" --ffmpeg-location "%FFMPEG%" --extract-audio --audio-format mp3 --audio-quality 0 --yes-playlist --output "%~dp0%%(title)s.%%(ext)s" %URL%

echo Done.
pause
