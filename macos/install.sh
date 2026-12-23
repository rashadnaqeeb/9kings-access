#!/bin/sh
# Installs 9 Kings Access beside 9Kings.app. Run it from the unzipped release folder, in Terminal:
#
#   sh install.sh
#
# or, if the game is not in Steam's default library, pass the game folder (the one that contains
# 9Kings.app):
#
#   sh install.sh "/path/to/9 Kings"
#
# It copies the loader, the mod and the launcher into the game folder, clears the quarantine flag
# macOS puts on downloaded files, and puts the launch option to paste into Steam on the clipboard,
# printing it too. Running it again over an existing install updates the mod. Your settings are
# kept: they live with the game's saves, not in the game folder.
set -eu

here=$(cd "$(dirname "$0")" && pwd)
game_dir="${1:-$HOME/Library/Application Support/Steam/steamapps/common/9 Kings}"

if [ ! -d "$here/game/BepInEx" ]; then
    echo "Run this from the unzipped release folder: the game folder beside it is missing." >&2
    exit 1
fi
if [ ! -d "$game_dir/9Kings.app" ]; then
    echo "9 Kings was not found at: $game_dir" >&2
    echo "Pass the game folder (the one containing 9Kings.app) as the argument:" >&2
    echo "  sh install.sh \"/path/to/9 Kings\"" >&2
    exit 1
fi
game_dir=$(cd "$game_dir" && pwd -P)
if pgrep -f "$game_dir/9Kings.app/Contents/MacOS/" >/dev/null 2>&1; then
    echo "9 Kings is running. Quit the game, then run this again." >&2
    exit 1
fi

echo "Installing into: $game_dir"
# The loader and the mod are replaced whole so nothing of an older version lingers.
rm -rf "$game_dir/BepInEx/core" "$game_dir/BepInEx/plugins/NineKingsAccess" "$game_dir/NineKingsAccess.app"
cp -R "$here/game/." "$game_dir/"
chmod 755 "$game_dir/run-modded.sh" "$game_dir/NineKingsAccess.app/Contents/MacOS/run-modded"

# A file that arrived in a browser download carries the quarantine flag, and cp keeps it. Cleared
# so the game may load the libraries. Harmless where nothing is flagged.
xattr -dr com.apple.quarantine "$game_dir/BepInEx" "$game_dir/libdoorstop.dylib" \
    "$game_dir/run-modded.sh" "$game_dir/NineKingsAccess.app" 2>/dev/null || true

launch_option="\"$game_dir/NineKingsAccess.app\" %command%"
copied=""
if printf '%s' "$launch_option" | pbcopy 2>/dev/null; then
    copied=" It is on the clipboard."
fi

echo ""
echo "Installed. One step remains, in Steam:"
echo "open 9 Kings' Properties, then General, then Launch Options, and paste this line"
echo "(including the quotes).$copied"
echo ""
echo "$launch_option"
echo ""
echo "Then start the game from Steam. The mod says \"9 Kings Access loaded\" as the game starts."
