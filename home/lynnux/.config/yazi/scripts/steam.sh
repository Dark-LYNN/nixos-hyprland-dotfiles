#!/usr/bin/env bash
GAME_EXE_PATH="$(realpath "$1")"
GAME_DIR="$(dirname "$GAME_EXE_PATH")"
PROTON_DIR="/mnt/shared/Steam/steamapps/common/Proton - Experimental"
COMPAT_DATA_PATH="$HOME/.steam/steamapps/compatdata/123456"

export STEAM_COMPAT_CLIENT_INSTALL_PATH="$HOME/.steam/root"
export STEAM_COMPAT_DATA_PATH="$COMPAT_DATA_PATH"
export UNITY_DISABLE_DXVA=1

mkdir -p "$COMPAT_DATA_PATH"

# Point directly to the actual Wine prefix subdirectory inside compatdata
export WINEPREFIX="$COMPAT_DATA_PATH/pfx"

# Create 64-bit prefix properly under /pfx if it doesn't exist
if [ ! -d "$WINEPREFIX" ]; then
    WINEARCH=win64 WINEPREFIX="$WINEPREFIX" wineboot -u
fi

cd "$PROTON_DIR" || exit 1

# Install Visual C++ 2015-2022 and Media Foundation codecs into target prefix
# Passing WINEPREFIX directly ensures winetricks hits the exact folder
winetricks -q vcrun2022 mf mfplat wmv9codecs quartz allcodecs mfreadwrite

# Convert Unity MP4 videos to VP8/WebM
find "$GAME_DIR" -type f -name "*.mp4" | while read -r VIDEO; do
    WEBM="${VIDEO%.mp4}.webm"
    if [ ! -f "$WEBM" ]; then
        echo "Converting $VIDEO -> $WEBM"
        ffmpeg -y -i "$VIDEO" -c:v libvpx -crf 10 -b:v 1M -c:a libvorbis "$WEBM"
    fi
done

# Launch the game EXE with Proton
steam-run "$PROTON_DIR/proton" run "$GAME_EXE_PATH"