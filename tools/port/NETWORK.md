# The network of the game and its test stand

What the multiplayer of Cossacks 3 does, as seen on the original game (`cossacks_gog.exe`), and how
`tools/port/net.py` runs several copies of it against a lanserver on this computer. The port is tested the same
way later (stage 6 and the desynchronisation goal in `port/ROADMAP.md`).

## The stand

- A lanserver on this computer. For the tests it must have no outside dependencies: it listens on the loopback
  address only, serves the game copies and connects to no other host. A nickname must be at least 4 characters long.
- `data/resources/servers.dat` of the game folder names only that server, by its loopback address; `net.py` takes
  the address from there and refuses to start if it is not on this computer.
- **One full folder, light copies.** `.local/port/net/base` is the full game folder of the stand (about 2 GB; its
  `materials`, `maps`, `sounds` and `hud` are junctions to the game folder). Each copy runs in
  `.local/port/net/c<i>` (6 MB with the original): its exe, ini, DLLs, `log` and `mods` are its own, `data` and
  `dlcs` are junctions to `base`. `net.py` keeps `base` up to date with the game folder. See "Light copies".
- Each copy is `OC3Net<i>.exe` (the exe under test with shared reading, see "Light copies") with
  `OC3Net<i>.ini` and the save folder `Documents/oc3net<i>`: a window of 800 x 600, the lowest
  graphics, vertical sync, no sound, on the hidden
  desktop of the quiet runs. The game reads the ini named after its exe, so the copies do not share settings.
- The copies are driven through `bot.script` as in `bench.py`: script code on the game's main thread every 20
  GUI ticks, an answer file per command. No game code of ours is involved; the original runs as it is
  but for the two bytes named in "Light copies".

```
python tools/port/net.py run 1 --ai 2 --seconds 60     # one host against two computer players
python tools/port/net.py run 2 --seconds 60            # a host and a client
python tools/port/net.py run 3 --ai 2 --seconds 120    # a host, two clients, two computer players
python tools/port/net.py check                         # the host pauses; the paused copies compared
python tools/port/net.py objects                       # the same, every object by its unique id
python tools/port/net.py stop
```

The steps of `run`: start the copies one after another (main menu); each logs in under its own name; copy 0
makes a room, the others join it and say they are ready; copy 0 starts the game (all Polish, no teams, the
smallest map, a fixed map key, 15 minutes of peace, computer players of normal difficulty in free places); the
fingerprints of the simulation are written and compared.

After the start `net.py` compares the generated maps: the number of environment objects, the last unique id they
have and the next one. If they differ it says so, and the comparison of that game means nothing.

A fingerprint: the game time and, for every player, the number of game objects and the sums of their x and z.

## Light copies

What one copy of the original opens (every `CreateFileA` of a start and one game, seen with a debugger):

- It never writes into `data` or `dlcs`; it writes its log and its save folder.
- At the start it reads nearly every folder of `data`, 5,144 opens in `data/objects` alone. The copies start one
  after the other, so this does no harm.
- At the map generation, which all copies do at the same time, it opens about 2,400 files again: `materials` (845
  files, 3 GB), `pattern` (681), `actors` (556), `terrain` (138), `gui` (137) and a few more, 308 MB without
  `materials`. In the 40 seconds of play after that it opened nothing in `data`.
- Most opens are exclusive: mode 0 means no sharing in Delphi 7, and the test of a file's existence (0x4A1708)
  opens the file that way too. A file that one copy is reading does not exist for another one at that moment, and
  the game goes on without it.

So junctions alone are not enough. With own files only for `pattern`, `gen`, `gui`, `scripts` and other small
folders (256 MB per copy) three copies still lost `tiles.mat`, `env.mat` and two actors to each other. Generating in
turn, with the clients suspended, does not work either: the host waits for them.

The stand therefore changes the exe of its copies: `SysUtils.FileOpen` takes the share mode from a table, and the
entry of mode 0 becomes `FILE_SHARE_READ`. That is one byte in each of the two tables of the original (0x8F2878,
0x8FB988) and one in the port. Nothing else of the game is touched, and `net.py` refuses an exe without the table.
The copies are hard links to that one exe. After every start of a game `net.py` looks in the logs for files that a
copy reported as missing although they exist, and compares the maps.

## What the game does

- **Start-up mutex.** The original lets a second copy start only with `-restart` as its first parameter
  (`port/KNOWLEDGE.md`); the stand starts every copy with it, the first
  one too, because a game of another test may be running.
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
  `RecordCustomBegin('Read...')`, writes the fields and the package is stamped with the game time (a `Single`). The
  stamp is for the replay only: nothing is executed at a certain time.
  The units write a package for each event: new, death, move, order, construct, produce, gate, trade, upgrade
  and more (`data/scripts/units/global.inc/write*.inc`, read by `read*.inc`). The progress writes the economy and
  the squads of every player (`WriteLanSyncData`), the resources as differences to the last value, and the hit
  points of buildings, not of units (`WriteSyncUnitsParams`). `WriteSync`, which would carry whole objects, is never
  started. A client executes all packages it has in one tick, in the order they came (0x732078); the host executes
  the packages of the clients (their orders) at the start of its next tick. So a client follows the host's events;
  between them it moves the objects itself. More in `port/DESYNC.md`.
- **Unique ids.** A package names an object by its unique id, and an id is only the next number of a counter that
  every copy keeps for itself (`GameObjectMakeUniqId`). `ReadNew` compares the host's id with the one the client
  made and only logs a difference (`created invalid uid`). So the maps must be generated alike: one environment
  object more or less shifts all later ids. A shot takes an id too, and ids are never used again. The network errors
  of the scripts are in `log/cos_*.log` (`NET ERROR`; `_net_EnableDefLog` adds a line for every package).
- **Repair by request.** When the host names an id the client does not know, at the start or later in the game, the
  client gets `leInvalidSynch`, sends its next id and its number of environment objects (`_misc_WriteSyncClient`),
  and the host answers with the objects the client lacks and the environment objects to remove
  (`_misc_WriteSyncServer`, `_misc_ReadSyncClient`). By the scripts it can remove trees that the client has too
  many, and create units and buildings that the client lacks. It cannot create trees and stones: the host marks
  every object that is not a unit or a building as not existing, and the client creates an object only when its own
  next id is the wanted one. So a client without trees stays at its low id, answers `nextuid<>syncuid` for every
  unit, and both sides repeat this through the whole game.
- **Game time.** The host sends its game time and speed every 5 seconds (`gc_LAN_GAME_SYNC_GAMETIME`). A client
  takes the time over once, at the first such message, and later only changes its speed, by at most 12.5 %.
- **Pause.** `WritePause` on the host pauses it at once and sends a package; a client pauses when the package
  reaches it.
- **A replay** is the same package stream with its time stamps (`XRecordManager`: parser metadata, the game time,
  the format version, the packed float range, the packages).

## Results (2026-12-22)

Every object of the players compared by its unique id while the host pauses the game (`net.py objects`), each
copy in a full game folder of its own. All of it within the peace time: no fighting yet.

| Host | Clients | Computer players | Games | Compared at | Objects | Game times apart | Largest distance of one object |
|---|---|---|---|---|---|---|---|
| original | 2 original | 2 | 1 | 60, 120, 240, 400 s | 101, 122, 197, 303 | 20 ms | 1.4 |
| original | original | 1 | 1 | 60, 180 s | 60, 90 | 19 ms | 1.4 |
| port | port | 1 | 2 | 60, 180 s | 60, 85; 60, 93 | 20-38 ms | 3.2 |
| port | original | 1 | 2 | 60, 180 s | 61, 89; 58, 85 | 17-20 ms | 2.1 |
| original | port | 1 | 2 | 60, 180 s | 60, 88; 60, 89 | 29-38 ms | 1.6 |
| port | 2 port | 2 | 1 | 60, 180 s | 102, 159 | 16-38 ms | 2.9 |
| port | 2 original | 2 | 1 | 60, 180 s | 102, 163 | 16-19 ms | 2.5 |

Three more games with light copies, three copies and two computer players each, also had the same maps, no lost file
and the same objects: three originals (94 objects at 15 s), the port as host with an original and a port client (96
at 36 s, 147 at 163 s), the original as host with two port clients (96 at 35 s, 151 at 162 s).

In every comparison all copies had the same unique ids with the same types and owners, and no copy logged a
network error or a failed synchronisation. What differs with the original as well: the positions of moving units
(a client moves them itself between the host's events), the state bits of some of them, and the hit points of a
few buildings under construction.

## The missing objects of the first runs

The first runs had all copies in one game folder. In 7 of 10 network games, with the original and with the port,
the clients then lacked objects of the computer players (103 of 105, 112 of 114, 22 of 24) or stood far off. The
cause was the stand, not the network:

- `data/pattern/pattern.lib` holds the patterns of the map generator (forests, stones). It is read twice at the
  start, by the engine's generation and by the scripts' (`DoGenerate`), and opened exclusively. All copies
  generate at the same time. A copy whose second reading met the file open in another copy went on without
  patterns: `FileStreamExists: .\data\pattern\pattern.lib` in its log, and a map without trees and stones.
- The next unique id of such a copy after the generation was 991 instead of 7131 (628 instead of 6863 with three
  players), so host and client had no unit id in common, and the events of the host named objects the client did
  not find. In six of the seven games the map of the client was the broken one (of both clients in the game with
  103 of 105 and 112 of 114), in one the map of the host (the port, 22 of 24). The buildings that
  the client could not place were the missing objects: at 43 s one mill of each computer player, at 85 s also
  their stores and barracks. (That the different map or the unknown builders stop the placing is an inference.)
- Proof: one copy alone with the file free gives the ids up to 6863; with the file held open by another program,
  628 and no environment object. Three copies with the file held only for the host again give clients that
  lack two objects (991 against 7131, 94 of 96); with a folder for each copy the difference is gone. The case of
  the first runs, the client's map broken, was not made on purpose; it is read from their logs.

Players on computers of their own cannot run into this. Two unchanged copies of the game in one folder can.

A game with different maps writes errors without end: the logs of the original grew to 2.5-10 GB in one game.

## Battles: `desync.py`

`tools/port/desync.py game 3` starts a network game of three originals without peace time; `watch` and `show` compare
all units by their unique id while the game runs. It reads the memory of the copies and does not pause them, so it can
be used in a battle; `net.py objects` pauses the game and also works with the port.

Two battles of 11 minutes with 2300 to 3700 units: no lost id, no request for a repair. The positions do differ all the
time: 10 to 14 % of the units are more than 4 tiles away from the place on the host, most of them for less than 10 s.
In 6 battles with orders given as the interface gives them one package of a client was unreadable for the host. Of
18,507 move orders of the clients none was lost. Pauses of a copy up to 15 s, a client that loads the map late,
marches with slow frames, a palisade and a gate were tested as well. Results: `port/DESYNC.md`, section 11.

If the screen is asleep, vertical sync does not hold the frames (2 ms). `SetCadencerSleepLength(11)` by a script command
gives 15 to 17 ms; write the frame time down with each result. An army made by a script has no food and starves after
some minutes: give the player resources first.

## Open questions

1. In one early game with three copies the paused clients were 1.9 s ahead of the host. It did not come back in any
   later game, also not with the map broken on purpose (20 ms at 206 and 385 s). That host was writing a log of 10 GB
   at the time. A host that stands still gives the same picture (`port/DESYNC.md`, 11.8). Probable cause: the game
   drops the time of a frame above 1 s (0x710606), and a client slows down by 12.5 % at most. Not tested.
2. Fighting is measured for three originals, also with slow frames and with a copy that stands still. More players and a
   slow or interrupted connection are not measured yet.
3. Where a client can leave the host's state for good and what a port host can do about it: `port/DESYNC.md`, with
   a list of tests for this stand.
