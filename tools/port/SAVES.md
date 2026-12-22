# Saves and replays

Saves (`.map`) and replays (`.rep`) of the original game and of the port are interchangeable, in both directions.
This document describes the files, the stand that checks them (`tools/port/saves.py`) and the results.

## In short

- **Saves:** both programs load the same file, stop before the first step of the game and save again. The two files
  have the same length, and every differing byte comes from a short list of values that also change between two runs
  of the original (or are left unset by it). No game data differs.
- **Replays:** the same, with two values that change at every start.
- **Archives:** the port's zlib packs the content of an archive of the original into the same bytes.
- Two archives of the same moment can never be the same file, because their contents differ in those few bytes.

## The files

### Building blocks

| Element | Bytes |
|---|---|
| String | length as Integer (4 bytes), then the characters, no zero at the end |
| Section marker | a string such as `GameMapBegin`; a reader either tests for it at its position or searches forward for it |
| Parser tree | per node: name, value, number of children, children. An empty value is stored as one character #0 |
| State machine | Integer (count of states in the low word, two flag bytes: parser and arguments present), per state its name and a flag byte, then the parser and the arguments |
| Numbers | Integer, Single and Double as in memory |

There are no checksums inside the streams.

### Save

| Part | Content |
|---|---|
| Header | `OSWMap13.Map.Ver[0.0]Build.Ver[2.0.0.1199]Core.Ver[1]`, the number 32, 32 bytes map identity |
| `GameMapSnapShotBegin` | 0 or 1, then a BMP of 256 x 192, 24 bits |
| `GameMapRecordBegin` | map type, then the record: parser with the settings, game time, version, the recorded packages |
| `GameMapBegin` | running time of the program (Double), scripts, project, map name and description, the global variables of the scripts (about 30 MB), the resources |
| `TerrainMapBegin` | terrain, `MergeCameraBegin`/`End`, `MergeModulesBegin`/`End`, water and other parts of the map |
| `EnvironmentBegin` | weather, light |
| `PlayersBegin` | per player: state machines, every object with its actor, track, collision data, script data and children, then the groups and armies |
| walls | tag `EXT.0`, a version, the cells of the walls |
| script data, `GameMapEnd` | |

The header holds the version of the program. Mission maps of the game data were written by a later build
(`2.0.0.2843`); the readers do not refuse a file because of it.

### Replay

The same header, picture and record, and then only the parameters of the map generator: the map is generated again
when the replay is loaded. The record is the list of packages (time stamp, 14 bytes of header, data). A replay is
always a bare stream.

### Compression

With `SetUseZLib(True)` a save is a zip archive with one deflated file. The game data turn this off at the start
(`scripts/lib/init.script`), so saves are bare streams unless a script turns it on. The readers accept both forms.
The archive holds the time of writing in the DOS format of zip (steps of 2 seconds).

## Bytes that differ between two saves of one moment

`saves.py` knows these places and names them. A differing byte anywhere else is a failure.

| Place | Why |
|---|---|
| `GameMapBegin` +16, 8 bytes | how long the program has been running |
| `MergeCameraEnd`, the rest of a 256 byte string buffer | the original writes its stack; the port writes zeros. The reader stops at the end of the string |
| global variable `gScanGrid`, the length in front of the data | a script adds up the length in a result variable which the original does not set to 0 first; the port writes the right length, 0x32000. Both programs read either |
| one byte per group of units | the original writes an unset byte of its stack; the reader drops it |
| the time since the last movement of a group, last bit | a Single that is made from the running time of the program, at the load and again at the save |
| replay header +61, 32 bytes | the identity of the map: `UID` and the time stamp counter of the processor |

### Six random numbers per unit

`_serial_ObjPost` in the game data (`scripts/lib/serial.script`) runs for every unit while a save loads and draws these
fields anew: `lasttimecheckcapture`, `lasttimeidlegrid`, `lasttimescangrid`, `lasttimetopology`,
`lasttimebestposition`, `lastsearchenemy`. They spread the periodic work of the units over time.

They are different after every load in the original too: loading a map calls `Randomize` (for the terrain, the clouds
and the air), which takes the seed from the performance counter. The stand switches that off in both programs and
starts the load with the same seed. Then all of these numbers are the same, which also shows that both programs draw
the same number of random values, in the same order, during a load.

### A save changes by being loaded

A save that is loaded and saved again is not the first file, in the original either: it is about 230 KB longer, the
scripts reset some timers of the players, and the load ends with one step of the game (0.00001 s) in which touching
objects are pushed apart. So the stand compares the file saved again by the original with the one saved again by the
port, not with the first file.

## The stand

`tools/port/saves.py` (its head lists the commands). One copy of a game at a time, on the hidden desktop, 800x600,
lowest graphics, no sound, a save folder of its own; it waits while the processor is busier than 50%.

**The acceptance check** is one command. A new zlib has to pass it, with `--zip`:

    python tools/port/saves.py play original A --seconds 240 --replay --zip --key 12345,678
    python tools/port/saves.py play port B --seconds 240 --replay --zip --key 4242,7
    python tools/port/saves.py check A B --zip

`check` loads every save and replay of these games in both programs and saves them again. It ends with `PASS` and exit
code 0 if every differing byte is one of the known places above, no object is without a position, the archives have the
same form, and the port packs the content of the original's archives into the same bytes.

How both programs stand still at the same point:

- **Port:** `Diagnostics.PauseAfterLoad = true` in the ini of the copy (off by default, not for players). It starts the
  load with a fixed seed, keeps `Randomize` from changing it, and pauses when the load has ended.
- **Original:** a debugger does the same at the start and the end of its load routine (0x714940, 0x715DFA).
- **Replays:** a script pauses both, because a replay makes its map only after the load routine.

Things that went wrong on the way, so that nobody repeats them:

- A save from `bot.script` hangs the original if the interface runs on its own thread: the script waits for the main
  thread, and the save makes that wait for the script. The stand sets `UseMultithreadedMode = False`.
- The game opens its files exclusively. A file that the stand reads at the wrong moment stops the game, and a data file
  that another copy has open is "missing". The stand reads the log of every run and rejects the run if an existing data
  file was reported missing; its copies of the exe let others read the files they have open.
- The stand uses the command channel of `net.py`, but not its folders, and it never logs in to a server.

## Results

Five games and two mission files:

- A: 241 s, 167 objects, 2 computer players, recorded by the original.
- B: 602 s, 626 objects, 3 computer players, recorded by the original, another map.
- C and D: 242 s, 175 and 163 objects, 2 computer players, recorded by the port.
- E: an early save, 30 s, 60 objects, 3 computer players, recorded by the original.
- `engmis1`: a mission map of the game data. `rusmis4`: an older save of a mission.

### Loaded and saved again at once

| File | Runs original + port | Size of both resaves | Differing bytes | Unknown cause |
|---|---|---|---|---|
| A save | 3 + 3 | 41,512,216 | 174 to 187 | 0 |
| A archive | 1 + 1 | 41,512,216 | 185 | 0 |
| B save, bare and archive | 3 + 3 each | 43,413,219 | 184 to 199 | 0 |
| C save, bare and archive | 2 + 2 each | 41,151,802 | 187 to 189 | 0 |
| D save, bare and archive | 2 + 2 each | 41,226,268 | 175 to 177 | 0 |
| E save, bare and archive | 1 + 1 each | 40,521,402 | 187 to 188 | 0 |
| `engmis1` | 4 + 4 | 61,572,493 | about 300 | 0, with a control |
| `rusmis4` | 4 + 3 | 49,907,833 | about 6,900 | 0, with a control |
| A replay | 3 + 3 | 590,264 | 15 to 18 | 0 |
| B replay | 3 + 3 | 1,478,811 | 13 to 19 | 0 |
| C replay | 2 + 2 | 601,209 | 18 to 20 | 0 |
| D replay | 2 + 2 | 574,956 | 15 to 17 | 0 |
| E replay | 1 + 1 | 297,488 | 18 | 0 |

After the last merge (script memory, freed objects, interface classes) A, B, D, E and the two mission files were loaded
once more by each program: no unknown cause. The games played on and the replays below ran before that merge.

The sizes are those of the unpacked content. Game C was played before the NaN fault of the port was fixed
(`port/KNOWLEDGE.md`): two of its units have no position. Both programs load and save them like that, and `check`
rejects the game for it.

The two mission files were written by another build with an older layout of the script data. Three more things differ
there, and they differ between two runs of the original as well:

- the time of the last search for enemies of every player, and the times and the tick counter of the players without
  a game. The scripts do not read them from such a file, so they keep what they had in the menu. Checked by letting
  the port wait 4 seconds longer there: the value went from 1.02 to 5.08;
- one byte behind the end of the map identity, the rest of the longer identity of the menu's map;
- the picture. For `engmis1` 17 of its 147,538 bytes differ, by one step of 255. In `rusmis4` the water moves with the
  running time of the program, and the original leaves the menu about 2 seconds later than the port. Outside the water
  no byte differs by more than one step. With the same running time in both (4.656 s) the largest step in the water is
  5 and the mean over the whole picture 0.006; two runs of the original, 0.02 to 0.05 s apart, had 0.05 to 0.08.

`check` then loads such a file again with the original, up to three times, because a counter of the menu can be the
same in two runs by chance. It accepts only values that differ there too, and in the picture at most one step outside
the box in which the two runs of the original differ, and a mean of 8 steps inside it.

### zlib

- The contents of the archives the original wrote were packed again by the port: the same packed bytes, and the same
  whole file (the test copies the time stamp).
- A save of 43 MB: the port unpacks it in 0.14 s and packs it in 0.42 s. The original needs 13.1 s to save it as an
  archive and 0.6 s as a bare stream.
- Each program loads the archives of the other. The archive the original writes from the port's archive has the same
  content as the one the port writes from it, apart from the known places.

### Loaded and played on for 3 minutes

An archive of each program, played on without an order of the human player, twice by the original and twice by the port;
all objects noted every 5 seconds. Real random numbers here, so no two runs are alike, in the original either: the
question is whether the port is further from the original than the original is from itself.

| At the end | original / original | original / port (4 pairs) | port / port |
|---|---|---|---|
| Archive of the original (B, 626 objects at the load), different number of objects | 2 | 1 to 4 | 1 |
| the same, ids that only one run has | 148 of 826 | 117 to 163 | 161 |
| Archive of the port (D, 163 objects at the load), different number of objects | 0 | 2 to 3 | 1 |
| the same, ids that only one run has | 36 of 290 | 12 to 71 | 73 |

Right after the load no object is missing, of another type or owner in any run. The first other id comes after 30 to 95
seconds, after 33 and 38 seconds between two runs of the original. In B the number of squads and armies of all computer
players is the same in all four runs at the end. No unit was without a position. Two runs per program show no
difference; they are too few to exclude a small one.

The two mission files were played on too, twice by each program, with a count every 5 seconds:

- `engmis1`, 2,930 objects, 4 minutes: ids, owners, types, orders, squads and armies are the same in all runs. At the
  end 23 to 27 units stand more than 1 apart, between two runs of the original 23. The food of one computer player,
  whose farmers bring it in lumps, falls by 4,381 and 4,293 in the original and by 4,560 and 4,516 in the port. The
  four curves cross several times, so no trend is visible; the median of the largest resource difference is 48 to 87
  between the programs, 45 between two runs of the original, 48 between two of the port. Two runs each cannot exclude
  a small effect.
- `rusmis4`, 542 objects, 1 minute: no difference except food by 1 to 3, where one program was counted 0.2 seconds
  later. No unit moves in that minute, so this one shows the economy only.

### Replays played to their end

| Replay | Runs original + port | Samples | Other type | Median distance to the recording at the end | Largest distance at any time |
|---|---|---|---|---|---|
| A, recorded by the original, 241 s | 2 + 2 | 49 | 0 | original 0.06 to 0.07, port 0.04 to 0.05 | 6.8 / 4.7 |
| B, recorded by the original, 602 s | 2 + 2 | 121 | 0 | original 0.07 to 0.09, port 0.07 to 0.12 | 6.0 / 6.5 |
| D, recorded by the port, 242 s | 2 + 2 | 49 | 0 | original 0.05 to 0.07, port 0.03 | 6.6 / 6.2 |

Ids, owners and resources are those of the recording. Single samples differ by one or a few objects, or by the price of
one, where the note was taken just before or just after something was made; this happens as often between two runs of
the original. Positions drift a little because every program walks its units with its own frame times
(`port/DESYNC.md`). A replay does not stop at its end: the game goes on after the last package, in both programs.

## Not proven

- The pictures inside the saves of the games A to E are black in both programs on the hidden desktop. Only the two
  mission files have a real picture to compare.
- Orders of a human player: in all games the units of the human player only stood there. The format holds packages for
  such orders, but no replay with many of them was compared.
- Saves of network games, and maps bigger than the smallest.
- Whether the picture and the record of a very long game (an hour) stay the same.
- Small differences in the economy after a load: two runs per program cannot exclude them (`engmis1` above).
- No test covers the NaN branches in `XGroup` and those at 0x82C014, 0x82C2BF, 0x82C479, 0x82CDF2, 0x82D0D4, 0x82D2A5
  and 0x7D628D. The order of the sum at 0x82C320 follows the original; an effect of the order was not shown.
- 333 places where the compiler may round an 80-bit value to a Single across a call were listed, not examined.
