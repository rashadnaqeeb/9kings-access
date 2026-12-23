#!/bin/sh
# Builds a release on the Mac: both zips and the Loadstone release manifest, in release/.
#
#   release/NineKingsAccess-vX.Y.Z-macOS.zip    install.sh, and game/: what goes beside 9Kings.app
#   release/NineKingsAccess-vX.Y.Z-Windows.zip  what goes in the game folder, at the top
#   release/loadstone-release.json              what the Loadstone mod manager reads
#
# It checks the translated strings, runs the tests, builds Release for both platforms (the Windows
# build needs refs/windows, see CLAUDE.md), stages the loader from vendor/bepinex, the mod and its
# licenses, refuses a build with dev files or a path from this computer, zips both, and runs
# Loadstone's `package` on loadstone-packages/nine-kings-access.json with each zip tagged with its
# platform. The release notes are the version's "## vX.Y.Z" section of changes.md.
#
# Usage: ./package-release.sh [X.Y.Z]   The version, if given, must equal Main.Version in
# src/Host/Plugin.cs. Loadstone is a checkout beside this repo (../loadstone, from
# github.com/bradjrenshaw/loadstone), or wherever LOADSTONE_DIR points; cargo builds its CLI.
set -eu

repo="$(cd "$(dirname "$0")" && pwd)"
loadstone="${LOADSTONE_DIR:-$(dirname "$repo")/loadstone}"
die() { echo "package-release: $*" >&2; exit 1; }

version="$(sed -n 's/.*const string Version = "\(.*\)".*/\1/p' "$repo/src/Host/Plugin.cs" | head -1)"
[ -n "$version" ] || die "could not read Main.Version from src/Host/Plugin.cs"
echo "$version" | grep -Eq '^[0-9]+\.[0-9]+\.[0-9]+$' || die "Main.Version must be X.Y.Z, got: $version"
if [ $# -gt 0 ] && [ "${1#v}" != "$version" ]; then
    die "asked to package ${1#v}, but Main.Version is $version"
fi
[ -f "$loadstone/Cargo.toml" ] ||
    die "Loadstone checkout not found: $loadstone (clone github.com/bradjrenshaw/loadstone beside this repo or set LOADSTONE_DIR)"
[ -d "$repo/refs/windows/interop" ] || die "refs/windows is missing: run tools/windows-refs.ps1 in the VM"

out="$repo/release"
mac_zip="$out/NineKingsAccess-v$version-macOS.zip"
win_zip="$out/NineKingsAccess-v$version-Windows.zip"
manifest="$out/loadstone-release.json"
mkdir -p "$out"
rm -f "$mac_zip" "$win_zip" "$manifest"

work="$(mktemp -d "${TMPDIR:-/tmp}/ninekings-release.XXXXXX")"
trap 'rm -rf "$work"' EXIT

# The release notes, checked before anything is built: the lines between "## vX.Y.Z" and the next
# "## " heading.
awk -v heading="## v$version" '
    $0 == heading { found = 1; next }
    found && /^##[ \t]/ { exit }
    found { print }
' "$repo/changes.md" > "$work/notes.md"
grep -q '[^[:space:]]' "$work/notes.md" || die "changes.md has no non-empty '## v$version' section"

echo "== Checking strings"
python3 "$repo/tools/check-locale.py" > "$work/locale.txt" 2>&1 || { cat "$work/locale.txt"; die "string check failed"; }

echo "== Running tests"
dotnet test "$repo/tests/NineKingsAccess.Tests.csproj" -nologo -v q

echo "== Building Release"
# Fresh output, so nothing stale ships. PathMap keeps this computer's paths out of the DLLs.
rm -rf "$repo/build/Release" "$repo/build/windows/Release"
dotnet build "$repo" -c Release -nologo -v q "-p:PathMap=$repo=/_/"
for f in build/Release/NineKingsAccess.dll build/Release/module/NineKingsAccess.Module.dll \
    build/windows/Release/NineKingsAccess.dll build/windows/Release/module/NineKingsAccess.Module.dll; do
    [ -f "$repo/$f" ] || die "the build did not produce $f"
done

# The plugin folder, the same on both platforms but for the build and the native libraries.
stage_plugin() { # build dir, native dir, plugin dir
    mkdir -p "$3/module" "$3/Native" "$3/licenses"
    cp "$1/NineKingsAccess.dll" "$3/"
    cp "$1/module/NineKingsAccess.Module.dll" "$3/module/"
    cp "$2"/* "$3/Native/"
    cp -R "$repo/assets" "$3/assets"
    cp "$repo/LICENSE" "$3/licenses/LICENSE.txt"
    cp "$repo/THIRD-PARTY-NOTICES.md" "$3/licenses/"
    cp -R "$repo/licenses/." "$3/licenses/"
}

echo "== Staging macOS"
mac="$work/mac"
game="$mac/game"
mkdir -p "$game"
unzip -q "$repo/vendor/bepinex/BepInEx_macos_universal_5.4.23.6.zip" -d "$work/bepinex-mac"
mkdir -p "$game/BepInEx"
cp -R "$work/bepinex-mac/BepInEx/core" "$game/BepInEx/core"
cp "$work/bepinex-mac/libdoorstop.dylib" "$work/bepinex-mac/.doorstop_version" "$game/"
stage_plugin "$repo/build/Release" "$repo/vendor/macos" "$game/BepInEx/plugins/NineKingsAccess"
install -m 755 "$repo/macos/run-modded.sh" "$game/run-modded.sh"
cp -R "$repo/macos/NineKingsAccess.app" "$game/NineKingsAccess.app"
chmod 755 "$game/NineKingsAccess.app/Contents/MacOS/run-modded"
install -m 755 "$repo/macos/install.sh" "$mac/install.sh"

echo "== Staging Windows"
win="$work/win"
mkdir -p "$win"
unzip -q "$repo/vendor/bepinex/BepInEx-Unity.IL2CPP-win-x64-6.0.0-be.793.zip" -d "$work/bepinex-win"
mkdir -p "$win/BepInEx"
cp -R "$work/bepinex-win/BepInEx/core" "$win/BepInEx/core"
cp -R "$work/bepinex-win/dotnet" "$win/dotnet"
cp "$work/bepinex-win/winhttp.dll" "$work/bepinex-win/doorstop_config.ini" "$work/bepinex-win/.doorstop_version" "$win/"
stage_plugin "$repo/build/windows/Release" "$repo/vendor/windows" "$win/BepInEx/plugins/NineKingsAccess"

echo "== Checking the staged files"
for staged in "$mac" "$win"; do
    bad="$(find "$staged" \( -name 'dev-*' -o -name 'Mono.CSharp.dll' -o -name 'Microsoft.CodeAnalysis*' \
        -o -name '*.pdb' -o -name '.DS_Store' -o -path '*/NineKingsAccess/dev' \) -print)"
    [ -z "$bad" ] || die "dev files in the release: $bad"
done
for dll in "$game/BepInEx/plugins/NineKingsAccess/NineKingsAccess.dll" \
    "$game/BepInEx/plugins/NineKingsAccess/module/NineKingsAccess.Module.dll" \
    "$win/BepInEx/plugins/NineKingsAccess/NineKingsAccess.dll" \
    "$win/BepInEx/plugins/NineKingsAccess/module/NineKingsAccess.Module.dll"; do
    if strings -a "$dll" | grep -q -e "$HOME" -e 'DevServer'; then
        die "$dll holds a path from this computer or the dev server: not a clean Release build"
    fi
done

echo "== Zipping"
(cd "$mac" && zip -qry "$mac_zip" .)
(cd "$win" && zip -qry "$win_zip" .)

echo "== Writing the Loadstone manifest"
# The committed manifest plus a packaging block naming this version's zips: the CLI's --artifact
# flag cannot attach the platform condition each zip needs.
python3 -I - "$repo/loadstone-packages/nine-kings-access.json" "$work/nine-kings-access.json" \
    "$win_zip" "$mac_zip" <<'PY'
import json, sys
source, dest, win_zip, mac_zip = sys.argv[1:]
with open(source, encoding="utf-8") as f:
    manifest = json.load(f)
manifest["packaging"] = {"artifacts": [
    {"file": win_zip, "when": {"platform": "windows"}},
    {"file": mac_zip, "when": {"platform": "macos"}},
]}
with open(dest, "w", encoding="utf-8") as f:
    json.dump(manifest, f, indent=2, ensure_ascii=False)
PY
(cd "$loadstone" && cargo build -q --release -p loadstone-cli)
cli="$loadstone/target/release/loadstone"
"$cli" package --manifest "$work/nine-kings-access.json" --scope "$repo/loadstone-packages" \
    --version "v$version" --notes-file "$work/notes.md" --out "$manifest"
"$cli" validate --scope "$repo/loadstone-packages" "$manifest"

echo ""
echo "Release v$version:"
ls -l "$mac_zip" "$win_zip" "$manifest"
