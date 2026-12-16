# c3patch — community patches for Cossacks 3

A set of community patches for Cossacks 3. Addresses long-standing bugs left
unfixed by GSC and adds configurable QoL options (starting resources, etc.).

## c3replay — replay timeline

`c3replay` requires only a single file: `c3replay.exe`. Open a replay in
Cossacks 3 and launch it. The app attaches to the game automatically and
provides a timeline, Play/Pause, +/-10/+/-60 second steps, 0.5x-10x playback
speeds, and configurable automatic checkpoints for rewinding. `c3replay` does
not require editing `c3patch.ini` or launching `c3patch.exe` separately.

## c3agent — single-player match control via MCP

`c3agent.exe` is a standalone single-file STDIO MCP server. It attaches to an
already running Cossacks 3 instance on the first tool call and allows an agent
to observe visible state, query available buildings/units, and issue regular
orders. The game is not paused. Multiplayer matches are intentionally blocked.
Detailed setup is in the source `c3ai/c3agent/README.md`.

## Installation

### anticheat

`plugins/anticheat.dll` protects against intruders based on the starting player
roster.
The plugin is already listed in the configuration and disabled by default.
Before starting a multiplayer match, enable **anticheat -> Intruder protection**
in `c3patch_gui.exe` or set `[anticheat] enabled=1` in `c3patch.ini`. Wait for
the `[ANTICHEAT] roster captured` message in the "Log" tab or `c3patch.log`;
when attached late, the plugin waits for the next player roster.
Starting players are allowed to reconnect. Intruders joining after match start
are disconnected; their packets with `cmd == 0x66` or `cmd >= 0x3E9` are dropped
and the sender is disconnected. Other service packets below this threshold pass
through. Disabling protection stops blocking; once hooks are installed, updating
the DLL requires restarting the game.

Logging settings in `[anticheat]` (do not affect protection):

```ini
; Log dropped packets (KILL) and rejected connections (JOIN KILL).
log_kills = 1
; Log whitelist additions, roster capture, and roster errors.
log_roster = 1
; Log allowed service packets from unknown senders.
log_allow = 0
; Log hook installation/errors, protection state changes, and shutdown.
log_system = 1
```

### Core bundle

1. Unpack the ZIP into any folder. You should have:
   ```
   c3patch.exe
   c3patch.ini
   plugins/
     give_resources.dll
   ```
2. Open `c3patch.ini` in Notepad and configure what you need (for example
   `amount=50000` in the `[give_resources]` section).
3. Launch **Cossacks 3** through Steam as usual.
4. Wait for the main menu.
5. Double-click `c3patch.exe`.

A window showing `OK: 1/1 injected.` should appear. Do not close it (it closes
automatically after a few seconds). Start a match — the patches are active.

## Included plugins

| Plugin | Description |
|---|---|
| `give_resources` | Grants a configurable amount of resources to all players at the start of every match. Default `50000`. Change via `amount=` in `c3patch.ini`. Disable via `enabled=0` in its section. |

The list and descriptions will grow as new plugins are added.

## Configuration

Open `c3patch.ini`. Each plugin has its own `[name]` section.
To enable/disable a plugin, set `enabled=1/0` in its section, or comment out
its entry in `[loader] plugins=...`.

## Diagnostics

If something does not work, check `C:\Temp\cossacks_inject.log`.
Plugins log what they did (or why they refused to apply) there.

Common causes of issues:
- **"No cossacks.exe running"** — launch Cossacks 3 through Steam first, then
  run `c3patch.exe`.
- **"LoadLibraryA returned NULL"** — the DLL at the configured path does not
  exist. Verify that the `plugins/` folder is unpacked next to `c3patch.exe`.
- **"unsupported cossacks.exe build"** — your version of Cossacks 3 is newer
  or older than supported by this patch. Wait for a patch update.

## Multiplayer

Patches **only work in single-player and custom games**. In rated mode, the
game architecture is server-authoritative — the server will roll back local
changes. This is a technical limitation, not a patch bug.

For a custom multiplayer game, the host must run the patch (otherwise other
clients will desync from the host). Simple recipe: "one player hosts with the
patch, everyone else connects normally".

## Security

This patch is an open-source community project. No telemetry, no network calls,
no Steam bypass. Source code: [github link will be placed here after publication].

## Support

- Bug report: [github issues link]
- C3 community Discord: [link]

## License

[License — TBD, likely MIT for our code]
