# Known differences between the port and the original game

The goal is that a player cannot tell the port from `cossacks.exe` (see `README.md`, compatibility
requirements). This file lists every place where the port knowingly does something different, why, and what
is planned. In the source such places carry a `PORT:` note; notes that only mark unfinished work are not listed
here.

## Policy: undefined values of the original (kept as 0 / False / nil)

In about 65 places the original returns or uses a value it never set: a register or stack slot left over from
earlier code. This happens on error paths: a script handle that is not an object, a missing track, army or
environment part, an empty bitmap, a lookup that finds nothing.

Decision: the port returns `0`, `False` or `nil` there. Reasons:

- The leftover value depends on whatever ran before, so it cannot be reproduced reliably.
- In these paths the callers ignore the result, or the script only sees it after its own error.

Quirks of the original that ARE deterministic are kept exactly as they are, for example:

- `XDScriptCamera` returns the bits of a pointer as a Float.
- The copy in `XFOWRender` leaves a register pointing into the object, and the code after it relies on that.
- The exchange sort in `XDScriptStateMachine` compares signed and sorts in the original order.
- The result offsets in `OSWVectorLists`.

## A NaN target of a walking unit (deliberate)

- `0x7D09E4` (one step of a unit, `TXTrackPoint.Sub_007D09E4`): with a NaN target the original takes the branch "the
  target is nearer than the step" (`jae` at `0x7D0A59` is not taken for NaN) and copies the target into the position:
  the unit has no place on the map any more. The port moves the unit along its direction for that step, and the test
  behind it (`0x7D3664`) ends the detour. A NaN target gets this far only if no contact check has ended the detour
  before.
- `0x7D340A`, `0x7D3415`, `0x7D60F4`, `0x7D60FF`: with a NaN target the original turns the unit round at once. The port
  does not; it belongs to the case above.
- `0x82CF93`, `0x82CFC7` (count of the frames a unit is stuck), `0x82C9E7`, `0x7D3611`, `0x7D362F` and `0x7D5E86`: the
  original takes the branch for NaN, the port does not. They matter only for a unit that has already lost its position
  (`0x7D5E86`: for a standing unit with a NaN target), so they are left.
- `0x8ECCB1` (benchmark timer of the settings window): with NaN the loop of the original would never end; the port's does.
- All other comparisons that differ for NaN or cannot be decided are in `tools/port/nancmp.txt` with the reason;
  `tools/port/nancmp.py --check` compares it with the program (`KNOWLEDGE.md`, `TestNaN`).

## The port's own name and settings

- The executable is `OpenCossacks3.exe`. Its settings are in `OpenCossacks3.ini` next to it (the game reads the ini
  named after its exe). The original reads `cossacks.ini` for the log switches and `HideHelloScreen`, and the ini of
  its exe for the save folder; the port reads only its own ini and never `cossacks.ini`. A missing
  `OpenCossacks3.ini` is written with the defaults: the save folder `cossacks` (the original's own default, so the
  profile is the one of the original), the log switches, `HideHelloScreen` and the `Diagnostics.*` block.
- The start-up mutex is the original's (`UnicornStartup`), so the port and the original block each other as two
  copies of the original do. The original lets a second copy start with `-restart` as the first parameter (meant
  for its own restart); the port also starts one with `-secondcopy` anywhere on the command line or with
  `AllowSecondCopy = true` in `OpenCossacks3.ini` (network tests on one computer).
- The configuration dialog started alone starts the port's exe (the original starts `cossacks.exe`).

## Differences caused by Free Pascal / LCL

| Where | Difference | Effect |
|---|---|---|
| `OSWZipFile`, `port/compat/ZLib.pas` | Compression is the original's own zlib 1.0.4, translated from the machine code of the exe (`D7ZDeflate`, `D7ZInflate`, 2026-12-22), not FPC's `paszlib` (1.1.2), which ended its blocks elsewhere: 71 of 885 test streams differed at the game's level 6. | None for the bytes written: equal to the original's at every level (`build.py --diff`, `ZLib write`). Reading gives the same data, the same short count for cut off data and the same exception for damaged data (`OSWZipFile.GetUncompressed`), except where the original leaves its memory: about 1% of damaged streams end there in an access violation, and rarely (1 of 40,000 test entries) it takes a symbol from old stack contents and fails at the CRC check. The port raises `ECompressionError` in both cases. With bytes left behind the end of the stream and a size in the header that is too large, the original never returns; the port fails at the CRC check. |
| `OSWFileObj` (`.obj` export) and the other `%g` texts | Numbers are written with `D7FloatStr.D7FormatG`, the Delphi 7 conversion (2026-12-21, checked against the original's machine code by the differential harness `build.py --diff`). | None. The fixed, number and exponent formats (`%.nf`, `%n`, `%e`) of the original's texts go through `D7FloatStr.D7Format` (2026-12-22; the native `Format` against it in `build.py --diff`, ties such as -82.45 with `%.1f` included). The port's own diagnostic texts use FPC's `Format`. |
| `XDScriptBehaviour` | The project's height routine (`var Height; X, Z`) is assigned to the ray-cast event (`X; var Y; Z`) through a raw `TMethod`, as the machine code does. FPC refuses the direct assignment that Delphi accepted. | None, as long as FPC's `register` convention places the parameters as Delphi does: the pointer in EDX, the two floats on the stack in the same order. To be covered by a test. |
| `XDMScript` | The original checks a VMT through Delphi's VMT self-pointer. FPC VMTs have none, so the check is done another way. | None expected. |
| `OSWPersistentClasses` | `TMemoryStream` instead of `TStringStream`. | None: it keeps the bytes as they are, because FPC's `TStringStream` would convert code pages. |
| `OSWPersistentClasses` | The value type is read into one byte. | None: FPC's `TValueType` may be wider. |
| `FileLWO` | Explicit `TList.Create`. | None: FPC's `TList` needs it, Delphi 7's does not. |
| `frmAIXEditor` (4 notes) | LCL SynEdit instead of the Delphi editor component. | Developer editor window only; small differences in look and behaviour. |
| `OSWGraphicsFormats` | `wmf` / `emf` are not registered: LCL has no metafile graphic class. | Only if the game ever loads a metafile; none is known in the game data. |
| `XDateTimeManager` | FPC `DateUtils`. | None for dates after 1899-12-30: the arithmetic is the same. |
| `OSWGeometry` | The 3DNow! detection is not ported (`vSIMD` stays 0). | Identical to the original on every CPU without 3DNow! (all Intel, AMD since Bulldozer/Bobcat, all Zen). Differs only on old AMD K8/K10 (Athlon 64 ... Phenom II, Athlon II), where the original takes 3DNow! paths (see below). |
| win64 notes (`OSWPersistentClasses`, `OSWUtils`, ...) | On win64 `Extended` is `Double` and there is no x87 path. | win64 is a compile check only; the product target is win32. |

## Bugs of the original that its heap hid (guarded in the port)

The original reads or writes past the end of some arrays and reads some freed objects. Its memory manager
(FastMM4) left those bytes alone, so nothing showed; FPC's heap lays blocks out and reuses them differently, and the
same accesses corrupted memory or read garbage. The port keeps the original's results where the access is inside and
skips or neutralises it outside (`PORT:` comments name the address). Visible differences:

| Where | The original | The port |
|---|---|---|
| `XHighlight` 0x5D9A2C (selection highlight) | Objects are added while rendered and drawn at the next render: an object destroyed in between is drawn once more, from freed memory, at its old place. | Destroyed scene objects leave the lists (`OSWScene.PortSceneObjectDestroyed`): that one frame of highlight is not drawn. Without it the access violation between glBegin and glEnd broke the OpenGL context for good. |
| `XGroupDataViewer` 0x5D85C0, `XBehaviours` 0x61DD68, `OSWThorFX` 0x87E704, `XCamera` 0x7A6E28 | A group removed by a script stays in the viewer's lists and is drawn; a destroyed target of a rotation behaviour, a lightning effect or the elastic camera is still read. | Destroyed groups and scene objects are forgotten (`XGroup.PortGroupDestroyed`, `OSWScene.PortAddSceneObjectDestroyedHook`): the group is no longer drawn, the target becomes nil. |
| `XBehaviours` 0x6223E4 / 0x6250A4 (TLF animation), `XObjectEffect` 0x6CD560 (life colour), `XTrackPoint` +78 (turn target) | A destroyed TLF object or added object of a TLF animation behaviour, a destroyed reached object of a life colour effect and a destroyed turn target of a track point are still read (actor, matrix, states, position). | They are forgotten (`OSWScene.PortAddSceneObjectDestroyedHook`): the TLF object and the targets become nil (the effect then sets the states of its owner), an added object leaves the list with its matrix. |
| Script memory: `GetMem`, `ReallocMem`, `FreeMem` of the scripts (0x6C450C, 0x6C4548, 0x6C4584) | A freed block keeps its contents until it is used again; the scripts of the computer player read freed armies. A block of more than 2,604 bytes normally loses its first 8 bytes. | The same (`OC3ScriptMem`), but large blocks keep their first 8 bytes too, and freed memory is given out again in another order. |
| Script handles of game objects (0x706090) | A handle of a destroyed object passes the class check until its memory is used again: the script gets a dead object, `IsGameObjectByHandle` says True. | It gives nil, the scripts get 0 or False. When the memory holds a new game object, both programs take that one, but not the same one, because the memory is used again in another order. |
| `XWorld`, `XPath`, `XCollisionMask`, `XGameObjectsGrid`, `XMapGenerator`, `XProperty`, `XTerrainData`, `OSWVectorFileObjects`, `OSWTexture` | Reads and writes past the end of grids, masks and buffers (world sizes that are not a multiple of 16, the extra row of the path grid, non-square worlds, short index lists, option sets wider than a byte). | Accesses inside are the same; outside they are skipped or read as neutral values. Results differ only where the original used bytes that were not its own. |

## The 3DNow! paths of the original (why `vSIMD` stays 0)

The original sets `vSIMD` when CPUID 0x80000001 reports 3DNow! (EDX bit 31), at 0x4A8784. About 28 vector routines
in OSWGeometry then use 3DNow! instead of x87:

- add, subtract and scale give the same results except for denormals, overflow and NaN/Inf;
- combine, lerp, matrix multiply, transform and clamp round to single precision after every operation, so their
  results differ in the last bits;
- normalize and RSqrt use the hardware approximation `PFRSQRT` with one refinement step: differences in the last
  1-2 bits, and a zero vector becomes (0,0,0) instead of NaN.

These routines are called by game simulation: unit movement and turning, collision, formations, pathing, scripts
and random map generation. So the original itself can desync between a 3DNow! machine and any other in multiplayer
or replays. The port always takes the x87 path, which is what the original does on every current CPU. Reproducing
the 3DNow! results bit-exactly would need a model of the CPU's `PFRSQRT` table, which is not in the binary and may
differ between CPU families. Not planned. Analysis: `.local/port/handoff/3dnow.md` (local).

## Why the `Format('%g')` output can differ

The general format `%g` turns a binary floating-point number into decimal text: about 15 significant digits,
plain or scientific notation, whichever is shorter. Delphi 7 and FPC both do this, with different code.

- **Different conversion algorithm.** Delphi 7 does the conversion on the x87 with 80-bit arithmetic: it scales
  by powers of ten from a table and rounds. Each scaling step can carry a rounding error in the last bit. FPC
  uses its own conversion, which computes the digits in a different way. When a value lies very close to the
  halfway point between two 15-digit decimals, one may round up and the other down, and the last digit of the
  text differs. This is the same kind of difference as with `Val` in the other direction, which is why the port
  already has `D7Val`.
- **Precision of the input.** In the original the value reaches `Format` as an 80-bit `Extended`. If any step on
  the way is done in `Double` in the port, the input itself differs in the last bits, and so can the text.
- **Notation details.** Exactly where the switch to scientific notation happens, how many digits the exponent
  gets and whether trailing zeros are dropped are decided separately in each library. They usually match, but
  this is not guaranteed for every value.
- **Special values.** The text for NaN and infinity, and the sign of negative zero, are spelled by each library
  in its own way.

The decimal separator does not differ: `SaveToStream` sets it explicitly, as the original does.

Fix: write the `%g` conversion the way the original does it, from the disassembly of the Delphi 7 routine in the
exe, like `D7Val`. Then test it on a large set of values against the original's results.

## Planned fixes (after the first complete real build)

1. **Compression.** Done: `paszlib` did not give the original's bytes, so the deflate and the inflate of the exe
   are ported (`port/compat/D7ZDeflate.pas`, `D7ZInflate.pas`) and used by `ZLib.pas`, the only path that
   packs or unpacks archives.
2. **Float formatting.** Done: `%g` (`D7FormatG`), `%.nf` / `%n` / `%e` (`D7Format`), in every place where
   the original writes floats with `Format`.
