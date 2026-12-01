@echo off
setlocal
cd /d "%~dp0"

if not exist "yt-dlp.exe" (
    echo Downloading yt-dlp...
    powershell -NoProfile -ExecutionPolicy Bypass -Command "$ProgressPreference='SilentlyContinue'; Invoke-WebRequest -Uri 'https://github.com/yt-dlp/yt-dlp/releases/latest/download/yt-dlp.exe' -OutFile 'yt-dlp.exe'"
) else (
    echo yt-dlp.exe already present, skipping.
)

if not exist "ffmpeg.exe" (
    echo Downloading ffmpeg - this is about 100 MB, please wait...
    powershell -NoProfile -ExecutionPolicy Bypass -Command "$ProgressPreference='SilentlyContinue'; Invoke-WebRequest -Uri 'https://github.com/BtbN/FFmpeg-Builds/releases/download/latest/ffmpeg-master-latest-win64-gpl.zip' -OutFile 'ffmpeg.zip'; Expand-Archive -Path 'ffmpeg.zip' -DestinationPath 'ffmpeg_tmp' -Force; Get-ChildItem -Path 'ffmpeg_tmp' -Recurse -Filter 'ffmpeg.exe' | Select-Object -First 1 | Copy-Item -Destination '.'; Remove-Item 'ffmpeg.zip' -Force; Remove-Item 'ffmpeg_tmp' -Recurse -Force"
) else (
    echo ffmpeg.exe already present, skipping.
)

echo.
if exist "yt-dlp.exe" if exist "ffmpeg.exe" (
    echo Setup complete. Run rip.bat to start.
) else (
    echo Something went wrong - one or both files are missing. See README.md for manual download links.
)
pause
