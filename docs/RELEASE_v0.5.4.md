## What's New in v0.5.4

### Steam Profiles, Workshop Mods, and DLCs Fixed on Steamworks SDK 1.65
Since v0.5.0, `OpenCossacks3Updater.exe` installs `win64\steam_api64.dll` from Steamworks SDK 1.65, which bumped several Steam interface versions (`ISteamFriends` v018, `ISteamUGC` v021, `ISteamApps` v009, `ISteamUtils` v011, `ISteamClient` 023). The engine's 64-bit Steam bridge only queried up to the earlier interface versions, leaving those interfaces unresolved.

This hotfix fixes all of them:
- **Player profiles restored:** the game now reads your real Steam persona name again, so it loads your existing profile, settings, saves, and replays from `Documents\cossacks\profiles\` instead of falling back to an empty default profile.
- **Steam Workshop mods restored:** subscribed Workshop mods now show up properly in **Settings -> Mods** and are no longer removed from `mods\mods.ini` if Steam UGC is unavailable. The **Mods** tab also scans `steamapps\workshop\content\333420\` directly so downloaded Workshop mods remain visible even offline (newly discovered mods start disabled until you check them).
- **Steam Overlay, DLCs, and language:** `ISteamUtils`, `ISteamApps`, and `ISteamClient` now resolve cleanly on Steamworks SDK 1.65.
- **INI fallback:** if `OpenCossacks3.ini` is missing when running `OpenCossacks3.exe`, the engine now falls back to reading `cossacks.ini` for `GameSaveDirectoryPath`.
