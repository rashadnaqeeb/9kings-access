# Releasing

A release is a GitHub release of github.com/rashadnaqeeb/9kings-access, tagged `vX.Y.Z`, with three files:

- `NineKingsAccess-vX.Y.Z-Windows.zip`: the mod for Windows, to extract into the game folder.
- `NineKingsAccess-vX.Y.Z-macOS.zip`: the mod for the Mac, with `install.sh` and `game/`, what goes beside `9Kings.app`.
- `loadstone-release.json`, which the Loadstone mod manager reads. Without it, Loadstone cannot install the release.

Everything runs on the Mac. The Windows zip is built there too, against `refs/windows`.

## The version

`Main.Version` in `src/Host/Plugin.cs` is the only place it is written. Always three numbers: `1.0.0`, not `1.0`. The tag is `v` plus that version.

## What you need

- The .NET SDK, Python 3, and `gh`, logged in.
- The rig's game, where `Paths.props` looks for it, and `refs/windows` (see CLAUDE.md).
- Loadstone's source beside this repo (`../loadstone`, from github.com/bradjrenshaw/loadstone), or where `LOADSTONE_DIR` points, and `cargo` to build it.

## Steps

1. Be on `main`, with nothing uncommitted and nothing left to pull. The new version must be higher than the newest tag.
2. Set `Main.Version` in `src/Host/Plugin.cs`.
3. In `changes.md`, rename the top section from `## Changes since vPREVIOUS` to `## vX.Y.Z` and remove its empty subsections. Add a new, empty `## Changes since vX.Y.Z` above it. Loadstone shows the `## vX.Y.Z` section as the release notes.
4. Run `./package-release.sh`. It checks the strings, runs the tests, builds Release for both platforms, makes both zips in `release/`, and writes `release/loadstone-release.json`.
5. Install each zip in a copy of the game and hear it speak: the Mac zip with its `install.sh` (or `loadstone install`), the Windows zip in the VM.
6. Commit `src/Host/Plugin.cs` and `changes.md` as "Release vX.Y.Z". Then `git tag vX.Y.Z` and `git push origin main vX.Y.Z`.
7. Write the GitHub notes in a file outside the repo: the version's section of `changes.md`, then how to install, from the README.
8. Publish: `gh release create vX.Y.Z release/NineKingsAccess-vX.Y.Z-Windows.zip release/NineKingsAccess-vX.Y.Z-macOS.zip release/loadstone-release.json --title "vX.Y.Z" --notes-file NOTES`
9. Check: `gh release view vX.Y.Z --json tagName,assets` lists the three files, and `curl -sL https://github.com/rashadnaqeeb/9kings-access/releases/latest/download/loadstone-release.json` has the new version and both zips' sha256.
10. Delete the `release/` folder and the notes file.

If you rebuild a zip, run `package-release.sh` again: the manifest holds each zip's hash, and Loadstone refuses any other file. For the same reason, never replace a published zip. Release a new version instead.

## The first release only

The registry that Rashad's Access Mods reads, github.com/rashadnaqeeb/loadstone-registry, needs a link to this repo: `loadstone-packages/nine-kings-access.json` there, naming the packages `nine-kings-access` and `nine-kings`, and a line in its README. Push it once the first release is published, so the mod never shows in Loadstone without a release to install.

## What is in the zips

Both have the loader at the top, unchanged from `vendor/bepinex`, and the mod in `BepInEx/plugins/NineKingsAccess`:

- `NineKingsAccess.dll`: the host.
- `module/NineKingsAccess.Module.dll`: the module.
- `Native/`: Loadstar and Prism (`libloadstar.dylib` and `libprism.dylib` on the Mac, `loadstar.dll` and `prism.dll` on Windows).
- `assets/`: the strings and picture descriptions of all 30 languages.
- `licenses/`: the mod's license, `THIRD-PARTY-NOTICES.md`, and every license in `licenses/`.

The Windows zip adds BepInEx 6's `dotnet` runtime, `winhttp.dll`, `doorstop_config.ini` and `.doorstop_version`. The Mac zip's `game/` adds `libdoorstop.dylib`, `.doorstop_version`, `run-modded.sh` and `NineKingsAccess.app`.

No dev files: no `Mono.CSharp.dll`, no Roslyn, no `dev-` markers, no symbols. The script stops if the build contains the dev server or a path from this computer.

## Loadstone

`loadstone-packages/nine-kings-access.json` says where each file goes, and `nine-kings.json` describes the game. If you move a file in a zip, change the manifest too, and check it with `loadstone validate loadstone-packages`.

- On the Mac, the mod needs Steam's launch option. Install puts it on the clipboard, and Launch starts the game through `run-modded.sh` until it is set.
- `userData` is the mod's settings folder, which Loadstone offers to delete on uninstall.

## Updating a library

- BepInEx: replace the zip in `vendor/bepinex`, and its name in `package-release.sh`, the install scripts and `THIRD-PARTY-NOTICES.md`.
- Prism and Loadstar: rebuild them as CLAUDE.md says, and update the versions in `THIRD-PARTY-NOTICES.md` and the texts in `licenses/` if they changed.
