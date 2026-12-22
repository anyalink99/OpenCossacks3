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
