# Anticheat

The `d3d9.dll` proxy includes the starting-roster intruder defense.
It records up to 32 positive, unique LanIDs from the match-start roster.
Once the complete roster has been captured, it disconnects unknown joiners
and unknown senders of gameplay packets. Control/service commands
below `0x3E9` remain allowed, except `0x66`. Known players can reconnect.
An absent or invalid roster leaves enforcement waiting, so a late DLL load
does not guess who is allowed.

```ini
[Anticheat]
Enabled=1
LogKills=1
LogRoster=1
LogAllow=0
LogSystem=1
```

`Enabled` defaults to `1` if the INI or key is absent. Set it to `0` and
restart the game to disable the module. The four log switches only control
Anticheat event categories. `[Logging] Anticheat=Info` controls which levels
are written to `cossacks_patch.log`; `Off` suppresses them all.

The five hooks are installed only in a supported x86 executable loaded at
`0x00400000`, after all expected instruction bytes and helper signatures pass.
Conflicting or unknown builds are refused. The DLL must be loaded before the
match-start roster packet to arm protection. This is an intruder defense for
the starting roster, not a general cheat detector. A live multiplayer match
is still needed to verify the game-specific addresses and network behavior.
