# The network of the game and its test stand

What the multiplayer of Cossacks 3 does, as seen on the original game (`cossacks_gog.exe`), and how
`tools/port/net.py` runs several copies of it against a lanserver on this computer. The port is tested the same
way later (stage 6 and the desynchronisation goal in `port/ROADMAP.md`).

## The stand

- A lanserver on this computer. For the tests it must have no outside dependencies: it listens on the loopback
  address only, serves the game copies and connects to no other host. A nickname must be at least 4 characters long.
- `data/resources/servers.dat` of the game folder names only that server, by its loopback address; `net.py` takes
  the address from there and refuses to start if it is not on this computer.
- Each copy is `OC3Net<i>.exe` (a copy of the exe under test) with `OC3Net<i>.ini` and the save folder
  `Documents/oc3net<i>`: a window of 800 x 600, the lowest graphics, vertical sync, no sound, on the hidden
  desktop of the quiet runs. The game reads the ini named after its exe, so the copies do not share settings.
- The copies are driven through `bot.script` as in `bench.py`: script code on the game's main thread every 20
  GUI ticks, an answer file per command. No game code of ours is involved, so the original runs as it is.

```
python tools/port/net.py run 1 --ai 2 --seconds 60     # one host against two computer players
python tools/port/net.py run 2 --seconds 60            # a host and a client
python tools/port/net.py run 3 --ai 2 --seconds 120    # a host, two clients, two computer players
python tools/port/net.py check                         # the host pauses; the paused copies compared
python tools/port/net.py stop
```

The steps of `run`: start the copies one after another (main menu); each logs in under its own name; copy 0
makes a room, the others join it and say they are ready; copy 0 starts the game (all Polish, no teams, the
smallest map, a fixed map key, 15 minutes of peace, computer players of normal difficulty in free places); the
fingerprints of the simulation are written and compared.

A fingerprint: the game time and, for every player, the number of game objects and the sums of their x and z.

## What the game does

- **Start-up mutex.** The original lets a second copy start only with `-restart` as its first parameter
  (`port/KNOWLEDGE.md`); the stand starts every copy after the first with it.
- **Login.** The menu sends e-mail, password and game key (`LanSetMyEmail`, `LanSetMyPassword`,
  `LanSetMyCDKey`, then `LanPublicServerEnter(host, port)`); on `leShellGetAuth` the game logs in when
  `gint_gui_connectserverstate = 2` (`gui/menu.inc/onlanevent.inc`).
- **News.** At the start the original opens an HTTP connection to the news site (port 80); nothing else leaves
  the computer with this `servers.dat`.
- **Rooms.** The room text is `"<name>"<tab>"<password>"<tab><kind><checksum>`, the kind `0` (custom game),
  `r` (rated) or `h` (historical battle) and the checksum of the game data (`gstring_checksum`, `EDED` for this
  data). `GetLanMode`: 0 none, 1 client, 2 host in the room, 3 host in the game.
- **Not lockstep: the host decides.** The game time of every copy advances by its own frame time times the game
  speed (`TXRecordManager` 0x732040). The host and the recording of a replay write *packages*: the script calls
  `RecordCustomBegin('Read...')`, writes the fields and the package is stamped with the game time (a `Single`).
  The units write a package for each event: new, death, move, order, construct, produce, gate, trade, upgrade
  and more (`data/scripts/units/global.inc/write*.inc`, read by `read*.inc`); the progress writes the economy and
  the squads of every player (`WriteLanSyncData`), and `WriteSync` / `WriteSyncUnitsParams` carry whole objects
  (position, direction, state, target, hit points, building progress) or their parameters. A client executes the
  packages one per tick in the order they came (0x732078); the host executes the packages of the clients (their
  orders) at once. So a client follows the host's events; between them it moves the objects itself.
- **Pause.** `WritePause` on the host pauses it at once and sends a package; a client pauses when the package
  reaches it.
- **A replay** is the same package stream with its time stamps (`XRecordManager`: parser metadata, the game time,
  the format version, the packed float range, the packages).

## Results on the original (2026-12-22)

| Configuration | Result |
|---|---|
| 1 host, 2 computer players | the game starts; the computer players build (18 -> 22 / 24 objects in 60 s) |
| 1 host, 2 clients | login, room, join, ready, start: all three in the game |
| 1 host, 1 client, 1 computer player | in the game; paused: the same counts, the game times 5 ms apart, the position sums 83 apart (the client moves the objects itself between the host's events) |
| 1 host, 2 clients, 2 computer players | all five in the game. Paused and compared twice, 40 s apart: the two clients show the same (game time within 4 ms, the same counts, the same largest position difference from the host); the host's game time is 1.9 s behind theirs, and the clients have two objects fewer of one computer player (103 / 105, then 112 / 114) |

## The port in the stand (2026-12-22)

Two copies and one computer player, paused by the host about 55 s into the game (`net.py check`):

| Host | Client | Object counts | Game times | Position sums apart |
|---|---|---|---|---|
| port | original | the same | 3 ms | 0.00 |
| original | port | the same | 7 ms | 1.80 |
| port | port | the same (twice); once 22 / 24 at 60 s | 6-8 ms | 2.5, 13.4 (302 at 60 s) |
| original | original | the same (twice) | 5 ms | 31.6, 206.4 |

The port and the original play together in both roles: login, room, joining, the start, the map and the
packages of the game.

A difference of two objects of a computer player (the client has fewer) is not explained yet:

- the original, three copies, two computer players: in all three checks of one game (97 / 99, 103 / 105,
  112 / 114; the first one without a pause), so it did not go away while the game was watched;
- the port, two copies: in the only check of one game (22 / 24); that game was not checked again. The two later
  games of the port had the same counts.

The position sums run apart with the original too (a client moves the
objects itself between the host's events), so they are no measure of a desynchronisation by themselves.
Few runs so far: longer games and repeated measurements are still to come.

Open questions for the port and the desynchronisation goal:

1. What the two objects are that the host has and the clients do not (objects that never get a package?), and
   whether the difference stays at two.
2. Why the clients' game time is ahead of the host's by about two seconds with three copies (5 ms with two):
   perhaps the host, with the most work and the fewest frames, loses game time when a frame is longer than
   the step the game allows.
3. Where a client can leave the host's state for good (an event lost or applied to an object that is not
   there), and whether `WriteSync` brings it back. The goal: the port as the host keeps clients (the port or
   the original) in step with packages the original already reads.
