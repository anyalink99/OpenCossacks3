# anticheat

Native x86 plugin that disconnects intruders who join an already-started
multiplayer match and filters out their gameplay packets. For full
effectiveness, all players in the room should run the plugin. As a baseline
minimum, running it on the host prevents an intruder's packets from mutating
game state (requires further verification).

## Building and enabling

Run from the `runtime-patches` directory in PowerShell:

```powershell
.\plugins\anticheat\build.bat
Copy-Item .\plugins\anticheat\anticheat.dll .\dist\plugins\anticheat.dll
```

`build_all.bat` also discovers, builds, and copies this plugin into `dist/`.
Building requires MSVC 2022 Community with x86 build tools and the Windows SDK.

In the INI templates and distribution config, `plugins/anticheat.dll` is
already listed under `[loader] plugins=`. When installing into another bundle,
append this path (comma-separated) to the existing list. After adding a new
plugin, restart the game and host. The **Re-scan plugin list** button in the
GUI only refreshes the displayed settings list.

Launch Cossacks normally, then launch `dist/c3patch_gui.exe`. Before starting
a multiplayer match, enable **anticheat -> Intruder protection** or set in INI:

```ini
[anticheat]
enabled = 0
; Log dropped packets (KILL) and rejected connections (JOIN KILL).
log_kills = 1
; Log whitelist additions, roster capture, and roster errors.
log_roster = 1
; Log allowed service packets from unknown senders.
log_allow = 0
; Log hook installation/errors, protection state changes, and shutdown.
log_system = 1
```

Protection is **disabled** by default.
With default logging settings, `[ANTICHEAT] hooks installed`, `WL add`, and
`roster captured` appear in the Log tab or `dist/c3patch.log`.
Installing hooks does not mean the player roster has been captured yet. When
attached late, the plugin waits for the next full roster from packet `0x1A3`
rather than inferring participants from subsequent joins or packets.

The four logging options appear in INI and GUI in this order:

| Setting | Default | Messages logged |
| --- | --- | --- |
| `log_kills` | `1` | `KILL` (sender and command) and `JOIN KILL` |
| `log_roster` | `1` | `WL add`, roster capture, invalid or incomplete roster |
| `log_allow` | `0` | All `ALLOW` events: permitted service/control packets from unknown senders (`cmd < 0x3E9`, excluding `0x66`) |
| `log_system` | `1` | Hook install, install failure/retries, protection enable/disable, match end and roster clear, shutdown, and log queue overflow |

`log_allow` replaces the older `log_service_packets` setting. Setting all four
to `0` silences plugin logs while continuing to drop packets and disconnect
intruders; host messages remain. Disabled categories do not fill the event
queue, and turning a category off also skips messages of that category already
queued. Logs are written to `c3patch.log` next to the launcher and INI and
are visible in the Log tab. Permitted traffic from starting roster players is
not logged.

## Behavior

| Event | Action when protection is enabled and a full roster is captured |
| --- | --- |
| Known positive LanID, including reconnects | Allow |
| Unknown positive LanID after returning from `leShellSessionJoin` | Call `LanKillClient(lan, id)` |
| Unknown sender, unsigned command `< 0x3E9` (1001 decimal), excluding `0x66` | Allow service/control packet |
| Unknown sender, command `0x66` or `>= 0x3E9` | Disconnect client and exit receive handler before packet dispatch |
| Missing sender or non-positive LanID | Allow, matching the original script |
| Full roster not yet captured, protection disabled, or different `TXLan` instance | Allow |

The five hook sites match the original script exactly:

| Address | Purpose |
| --- | --- |
| `005B77E4` | Entry of incoming packet handler; normal continuation at `005B77E9` |
| `005B896C` | Jump after session join; continuation at `005B9E56` |
| `005B89C0` | Read player roster size and reset previous roster |
| `005B89CF` | Read and record the next roster participant |
| `005B8A34` | Finalize roster capture, then call the original event handler |

Original packet-reading functions and the event handler are invoked once each.
General-purpose registers, flags (including the direction flag), and x87/SSE
state are preserved around plugin helper calls. When dropping a packet, the
three registers saved on the stack by the original prologue are restored
before returning directly to the caller.

## Differences from the Cheat Engine script

- Before patching, all five original byte sequences and helper function
  signatures are verified. Installation is rejected on unsupported game builds
  or if hooks are already present. Requires fixed image base `0x00400000`.
  Signatures were verified against a local Cossacks executable; compatibility
  across all releases is not guaranteed.
- The whitelist holds up to 32 unique positive IDs, is bound to a specific
  `TXLan` instance, and requires receiving all declared participants. An empty,
  oversized, or incomplete roster leaves protection in standby so legitimate
  players are never disconnected by mistake. A new roster replaces the old
  one; exiting a match clears it.
- Logging uses a 128-entry event queue drained by the host worker thread.
  Hooks never perform file I/O directly. Each category has its own toggle;
  queue overflow suppresses log entries without affecting protection.
- During installation, all other existing threads are suspended. If any
  thread's instruction pointer falls inside a patched range, installation is
  deferred to the next attempt. All target byte ranges are re-verified right
  before writing.
- **Once installed, the hooks and plugin DLL stay loaded until the game exits.**
  The DLL pins itself in memory so an active network handler can never return
  into unloaded code. Disabling protection stops blocking while continuing to
  track the roster, so re-enabling can reuse an already-captured roster.
  Plugin shutdown disables protection and clears the roster. The host `_reload`
  command re-initializes the pinned DLL and waits for a new roster; replacing
  the DLL binary on disk requires restarting the game. Reading the settings
  schema from the GUI neither installs hooks nor pins the DLL.

The plugin does not authenticate participants, prevent LanID spoofing, or
validate arbitrary packet formats. It does not protect clients that are not
running it. No extra host-vs-client restrictions exist beyond the original
five hook points; roster capture for the desired role should be confirmed in a
live multiplayer match.

## Testing

```powershell
.\plugins\anticheat\tests\build.bat
```

The test harness builds a synthetic relocated game image inside its own
process and executes the plugin's real x86 hooks. It verifies rejection on
signature mismatch, suspended thread inside a patch site, memory page
protection restoration, roster limits, command threshold, reconnects, packet
drops, preservation of registers/flags/floating-point state, log queue bounds,
match transitions, disable, shutdown, and re-initialization. All 16
combinations of logging flags are exercised through real hook paths, including
blocking with logging disabled and suppressing already-queued events after a
toggle. The test never opens or injects into the game process.

Live multiplayer verification is still needed: load the plugin before match
start in the target host or client role, confirm full roster capture,
reconnect one of the starting players, and verify that an intruder joining
after start is disconnected. Verify that normal service traffic passes and
that disabling protection restores unrestricted packet delivery.
