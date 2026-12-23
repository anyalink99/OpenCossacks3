# Random numbers in Cossacks 3: what differs between the copies of one match

Question for every random number: can two copies of the game in the same match get different results from it, and does
that change the game?

Marks: **read** = read in the scripts, in the source of the port or in the machine code of `cossacks_gog.exe`.
**inferred** = concluded from what was read. **measured** = seen in a running game; all measurements quoted here are
from `port/DETERMINISM.md`. **For this audit no game was run.** Paths of scripts are relative to `data/scripts`.

## 1. Summary

1. **There are several generators, and only some of them can be equal on all copies.** The script function `random` is
   the Delphi generator, seeded from the clock. It is **never** equal on two copies, and no script function can set it.
   `RandomExt` can be set with `SetRandomKey`. It is equal only from a common key to the first draw that only one copy
   makes. (read, machine code)
2. **The map is generated from common keys.** All draws that place land, trees, mines, starting units and nations use
   `RandomExt` after a common key. Only the look differs: turn, size, mesh of trees and tiles. (read)
3. **The damage of a direct hit has one random part: the head shot** (5 %, up to 500 points). It is drawn only on the
   host and never sent. So random numbers alone do not explain that *every* blow differs. The other reasons (two
   formulas for damage, own positions, own number of blows) are in `port/DETERMINISM.md` 2.1. (read)
4. **New: clients also search enemies by chance.** The search is meant for the host. But at the end of a blow
   `_unit_TryAttack` also runs on a client while it carries out a package of the host, and it has no test for clients.
   Then `random` of this client picks the new target. (read; that the state runs there is measured)
5. **The number `uniqrnd` that each unit gets at birth is not protected.** No key is set before it. Every draw that only
   one copy makes shifts it. (read; for 3 of 3 centres measured)
6. **Shots and explosions are well protected**: the key travels in the package. What differs is where and when the
   projectile hits on each copy, not its random numbers. (read)

### Counts

Found and classified are the same number. Counted by a script in the scripts, `.aix` and `.cfg` files; comments removed.

| Class | Meaning | `random` | `RandomExt` | `SetRandomKey` | `GetRandomKey` | `SetRandomExtKey64` | `_misc_RandomInt` | Sum |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| A | changes the game, not equal, not corrected | 14 | 10 | 1 | 0 | 0 | 1 | **26** |
| B | not equal, corrected later | 0 | 4 | 0 | 0 | 0 | 0 | **4** |
| C | equal on all copies | 0 | 140 | 18 | 3 | 4 | 0 | **165** |
| D | only host or sender draws | 58 | 30 | 3 | 1 | 0 | 6 | **98** |
| E | picture and sound only | 47 | 11 | 2 | 1 | 0 | 0 | **61** |
| F | menu, editor, single player, loading | 33 | 18 | 8 | 4 | 0 | 0 | **63** |
| N | never runs | 7 | 3 | 2 | 1 | 0 | 0 | **13** |
| Sum | | 159 | 216 | 34 | 10 | 4 | 7 | **430** |

- `_misc_RandomInt` (lib/misc.script:494) is a wrapper of `random`; the draw in it (line 497) is counted once under
  `random`, its 7 uses in the column of their own.
- A search for the word gives 160 for `random`: one hit is the name of a data section in `game/var/random.cfg`.
- Class N was added to the six classes, for code that nobody calls.
- One line can do two things. It is counted once, in the worst class, and the text says so.

Engine, call sites in the machine code (found by a scan for calls):

| Generator | Sites | A | B | C | D | E | F | N | other |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Delphi `Random` (0x403A0C 45 sites, 0x403A28 120 sites) | **165** | 0 | 2 | 5 | 1 | 144 | 2 | 10 | 1 = the script function `random` itself |
| animation generator (seed 0x9052B4) | **4** | 0 | 0 | 0 | 0 | 4 | 0 | 0 | |

The map generator and the castle generator of the engine have seeds of their own that come from the map key (class C).

### The generators

| Generator | Formula and state | Who sets it | Equal on the copies |
| --- | --- | --- | --- |
| Delphi `Random` = script `random` | RandSeed 0x8F2008 | the clock: `Randomize` at start, again in sky, clouds, lens flare, terrain | **never** |
| script `RandomExt` (0x60F64C) | 64 bit at 0x9048D4, x := (x * $FC0D + $3C6EF35F) mod 2^32 | `SetRandomKey` 0x60F6A4, `SetRandomExtKey64` 0x60F6DC | from a common key to the first one-sided draw or key |
| animation (0x86DF8C, 0x86DFD4, 0x86E024) | 0x9052B4, x := (x * 9301 + 49297) mod 233280 | the engine, before each `OnTagStates` (0x732300): tick seed + unique id | inside `OnTagStates` |
| map generator, castles | FSeed of the map generator | map key | yes |

**Read in the machine code:** apart from the script functions and the start value, nothing touches 0x9048D4. The engine
never draws from `RandomExt` and never sets it.

## 2. Class A: changes the game, not equal, not corrected

"Not corrected" means: the original game never sends the value. All these values become the truth when a client
becomes the host.

| Nr | Place | Draw | Who runs it | What differs, effect | Mark |
| --- | --- | --- | --- | --- | --- |
| A1 | lib/miscext2.script:420, 437 (`_misc_DoDamage`) | `random<0.05`, then + `uniqrnd`*500 | host (`bProcessLogic`) | Head shot of arrows and bullets. The host takes up to 500 points more. A death is sent, the hit points of a survivor are not. | read |
| A2 | lib/unit.script:4796, 4872, 4992, 4993, 5507 and the wrapper lib/misc.script:497; reached from `_unit_TryAttack` 8405, 8424, 8427 | `random` | host always; **clients** through `OnAclAnimationReachedAttackEnd` while a host package is carried out | The client picks another enemy, puts an order into its own list and strikes this man. The blows count for its hit points. | path read; "the state runs on the client": measured, 418 of 5222 ends of blows. How often it then reaches the search: not measured |
| A3 | lib/unit.script:2726 (`_unit_InitObj`) | `uniqrnd := RandomExt` | every copy at each birth, **no key before it** | Used by the host for head shot, range (up to 3 less), beat of searches. On clients: beat of the scan grid (units/unit.inc/nothing.inc:16, 105), debris (A4). | read. Measured: 3 of 3 centres not equal, 29 of 29 units equal |
| A4 | lib/unit.script:11453, 11477, 11482, 11489, 11492, 11503, 11506 (3 draws) (`_unit_DoExplosion`) | key from `uniqrnd`, then `RandomExt` | every copy | Debris of a building or ship. The key is meant to be common, but comes from A3. Other pieces, other places, other damage to men near by. Deaths come from the host. | read. Measured in two tries: the same men died, no man was only hurt |
| A5 | units/unit.inc/initial.inc:322 | `random` | every copy | First time of the scan grid timer. The grid of a client is old by another amount, and explosions look for their victims in it. | read, effect inferred, small |
| A6 | lib/weapon.script:1118 | `RandomExt`*count | every copy, key from the package | Ships: from which gun the ball flies. The number is equal, but `count` depends on how the ship is turned on this copy. Buildings do not turn, so they are equal. After it the following draws shift too (chain 6). | read, effect inferred |
| A7 | lib/unit.script:11972 (`_unit_GetRandomWaterPosition`), from units/building.inc/doprogressorders.inc:40, 203 | `random` | host **and clients** (the state has `LanClientExecute`, line 203 has no test) | A port wants to build, a ship is in the way: every copy gives its own ship a move order to a random place. On a client only the order list changes. It can matter in A2 and at a host change. The other callers are host only. | read |
| A8 | env/env.inc/initial.inc:79, 81, 84, 89 | `random` | every copy at creation | Wood in each tree. Only the host counts it down, and the end of the tree is sent. Matters only at a host change. | read |
| A9 | env/env.inc/nothing.inc:84 | `random` | host (the client branch ends at line 17) | Regrowth of a field. The look is sent as a tag, the number is not. Matters only at a host change. | read |
| A10 | lib/scenario.script:1812 | `Random` | every copy runs the scenario machine online (progress.inc/nothing.inc:103-106) | A trigger that sets a counter by chance gives another count on each copy. Only in matches with a scenario. The battle maps are not in the installed data, so whether one uses it is **not clear**. | read |

Sum of the calls: A1 1, A2 6 (5 in unit.script, 1 in the wrapper), A3 1, A4 9, A5 1, A6 1, A7 1, A8 4, A9 1, A10 1
= 26.

### What can be done, and the smallest test

"Port host" = with original clients and the present protocol. "Port client" = with any host.
The stand is `tools/port/net.py`, `tools/port/desync.py`.

| Nr | Port host | Port client | Smallest test |
| --- | --- | --- | --- |
| A1 | `SendUnitHealth` (exists) | nothing to draw: it cannot know the host's chance | 50 musketeers against 50 men with 4000 hit points, one volley. Compare hit points. Then the host's script with `random<0`: the part of the head shots must vanish. |
| A2 | sending the target again (action 9), or `SendUnitHealth` for the result | `KeepHostTarget` (exists): the state does not run | Count on a client the calls of `_unit_SearchVictim` in a fight of 2 x 50, with and without `KeepHostTarget`. With it the count must be 0. |
| A3 | no way found: `ReadNew` carries no key, `ReadSync` is broken, `ReadDeath` puts the old state back | with a port host only: take `uniqrnd` from the unique id | Read `uniqrnd` of 100 new units on all copies: first quiet, then during fire of cannons, then after opening the settings on one copy. |
| A4 | `SendUnitHealth` | follows from A3 | Destroy a centre among 100 men with 4000 hit points. Compare hit points. Repeat with `uniqrnd` made equal by hand. |
| A5 | `SendUnitHealth` | could renew the grid before an explosion | Same shot into walking men, once with the timer set to 0 on all copies. |
| A6 | none | with a port host: draw before counting, or send the point | One ship fires 20 times while it turns. Compare the start of each ball. |
| A7 | the next real order of the ship replaces the list | skip lines 36-42 on a client | Port with a ship in front, order a ship. Compare the order list of the first ship. |
| A8, A9 | none (only the look is sent) | port to port: send wood and food at a host change | Compare the number of all trees after the start. No play needed. |
| A10 | none | with a port host: a common key | Needs a map with such a trigger. |

## 3. Class B: not equal, corrected later

| Nr | Place | Draw | Who | Corrected when and how | Mark |
| --- | --- | --- | --- | --- | --- |
| B1 | lib/miscext.script:1152 (capture of a building of a computer player) | `RandomExt`*300 | host | The building burns on the host only. The clients learn it from the next package with hit points of buildings (units/building.inc/nothing.inc:483-488). | read |
| B2 | lib/miscext.script:1413 (`_misc_KillPlayerUnits`, a player has lost or left) | `RandomExt`*300 | host | the same | measured: 8 to 18 s late |
| B3 | units/global.inc/readdeath.inc:51, writedeath.inc:57 (demolition by order) | `RandomExt`*300, common key | every copy | Each copy draws only if **its own** hit points are above 1999. If one building differs, all later ones in the list get other numbers. Corrected as B1. | read |
| B4 | engine 0x7E0FD9, 0x7E0FEC (XTopology.pas:2634, 2635) | Delphi `Random` | every copy that plans a path | Only if **no** unit of the planned group has a free target and the usual search finds no free place near it: all targets move to the nearest place of a wider search, plus a random part of one step of the distribution grid. The copies walk to slightly different places. When the unit stops on the host, its place goes out with `sync_stp` (units/unit.inc/settagstates.inc:118-120), and the client walks there if it is far enough off (ontagstates.inc:631-665). | read, not run |

| Nr | Port host | Port client | Smallest test |
| --- | --- | --- | --- |
| B1, B2 | `SendBuildingHealth` (exists) | – | Remove a player with 5 buildings. Time until the client's numbers fall, with and without the switch. |
| B3 | the same | – | Damage one of 5 buildings on a client only, below 1999. Demolish all 5. Buildings 2 to 5 must differ. |
| B4 | send the final target again after planning. Action 9 already carries it, because the change marks the unit | with a port host: no spread on clients, take the target of action 9 | Order 20 men to a place without free ground near it. Compare target positions after 1 s and places after the stop. If the targets of the host are not spread, the branch was not reached and the test says nothing. |

## 4. Chains: a harmless draw that shifts a number that matters

There is **one** state of `RandomExt` for picture, computer players, menus and births. Births (A3) set no key. So
everything below ends at the same victim: `uniqrnd` and `progresstick` of the next units and buildings, and through
`uniqrnd` the debris (A4).

| Nr | What happens on one copy only | Place | Next victim | Mark |
| --- | --- | --- | --- | --- |
| 1 | The test for friendly fire of cannons and mortars sets a key from its own `random`, and nothing is drawn after it. | lib/unit.script:5301, called at 8270 and 8533; host, and clients by the way of A2 | births until the next common key | read |
| 2 | Computer players and the helper draw. | lib/ai.script:2517, 2518; lib/unit.script:3644-3665; units/global.inc/progresseconomicai.inc:78, 3142; progresswarai.inc:1749, 1750, 2681 | births | read |
| 3 | The host draws the height of the aim on a building or ship before each shot. If the shot is then not allowed, no common key follows. | lib/weapon.script:693, 696, 698 | births | read |
| 4 | The host draws the hit points of burning buildings. | lib/miscext.script:1152, 1413 | births | read |
| 5 | **The menu.** Each combo box draws one number for its look (lib/gui.script:1044). The window for trading resources does it in a match without saving the state (gui/menu.inc/showtraderesources.inc). The settings window saves and restores, but see chain 7. | gui/menu.inc/showsettings.inc:594, 595, 1355 | births | read |
| 6 | In a shot, draws between key and use depend on this copy: lib/weapon.script:1118 only if `count`>0 and the shooter exists here, 1136 and 1157 only if the shooter exists here. | lib/weapon.script:1051-1158 | direction and turn of this projectile (838-840, 936, 938, 1151) | read |
| 7 | **"Restoring" does not restore.** `SetRandomKey(floor(Abs(randkey)))` changes the state when it is negative as a 32 bit number, so in about half of all cases. In ReadDeath and WriteDeath the old state also goes through a Single and loses its last bits. | onshortcut.inc:1122, 1135; showsettings.inc:1355; readdeath.inc:34, 61; writedeath.inc:15, 76 | births | read |
| 8 | An explosion sets the common key, but on each copy in another frame and between other births. | misc/projectile.inc/doexplode.inc:12, doexplodecustom.inc:13 | births | inferred |
| 9 | In an explosion the branch depends on this copy: what was hit, is the target dead. Another branch makes other pieces. | doexplode.inc:139-224, doexplodecustom.inc:111-196 | later pieces of the same explosion, their damage | read |
| 10 | Debris with an unequal key leaves an unequal state behind. | lib/unit.script:11453-11506 | births | inferred |

Not a chain: draws with `random` (sound, smoke, falling men) disturb nothing, because `random` is not equal anyway.
Animations do not disturb `RandomExt`, because they have their own generator.

**Remedy for all births at once (port to port):** do not draw `uniqrnd`, calculate it from the unique id. A port on one
side only can stop its own part: save and restore the 64 bit state around chains 1, 2, 3 and 5. With original copies in
the match this makes the numbers equal more often, never for certain.

**Test:** read the state at 0x9048D4 on all copies once per frame in a quiet game: it must stay equal. Then do one thing
of the table on one copy, and read it again.

## 5. Special points

| Subject | Result | Mark |
| --- | --- | --- |
| Damage of a blow or shot | one random part, A1. All other parts are fixed numbers. | read |
| Birth | kind, place and id come from the host. `uniqrnd`, `progresstick`, six timers and the wood of trees do not. | read |
| `OnTagStates` with the seed of action 9 | the seed reaches only the animation generator. The scripts in `OnTagStates` draw `random` for the picture and start A4. | read |
| Spread of shots | drawn on the host, the target point is sent. | read |
| Key of a shot | equal: `RandomExt` gives a Single, a script `Float` has 4 bytes, and the package carries a Single. | read |
| Map | equal keys, set again at each part (dogenerate.inc:1538, 1616, 1772, 1909, 1927). One condition: generatemap.inc:190 picks a mask from the **list of files** on the disk, so all copies need the same files. | read |
| Starting positions | equal numbers (dogenerate.inc:87, 89, 1262, 1263 after 1909). | read |
| Trees and stones | turn, size, mesh and material by Delphi `Random`. The box and the radius for collisions are fixed numbers of the property file and are set without the size, so walking should not differ. | read; the last part inferred |
| Flight of a projectile | no draw in flight. | read |
| Formations | the spread of the points is drawn by the sender before sending (writemove.inc:112, 114). | read |
| "Best position", capture, hunger, revolt, fishing, gathering | drawn on the host, the result is sent as order, tag or change of owner. | read |
| Computer players | host. The helper of a client also runs on this client for its advice (gui/menu.inc/doprogress.inc), but gives no orders there. | read |
| Market | no random number. Prices still differ, by time (DETERMINISM.md 2.4). | read |
| Time as chance | the clock seeds Delphi `Random`. Frame time and real time serve the beat, the pings and the menu. No use of the clock or of an address as a random number was found in game rules. The order of lists was not checked again here. | read |

## 6. The other classes in short

Numbers are lines. `x3` = three draws in one line.

### C: equal on all copies (165)

| Files | Lines | Why |
| --- | --- | --- |
| gui/menu.inc/donewgame.inc | 33, 37 | sets the map key |
| common.inc/dogenerate.inc (81) | all but 185, 187, 2006, 2018 | after `randkey1` |
| common.inc/generatemap.inc | 190, 216, 513, 774 | after the map key; 190 needs the same files |
| common.inc/initmapgen.inc | 99, 106, 114, 118, 124, 128, 146 | nations; the list of nations comes from the settings of the host |
| common.inc/loadenvironmentfrombitmap.inc, smoothforestborders.inc, smoothtiles.inc | 41, 62; 100-146 (9); 67 | after the map key |
| common.inc/texturemap.inc (13) | 266-316, 627, 633 | after the map key |
| lib/misc.script | 3639, 3714, 3715, 3906, 3907 | patterns of the map |
| lib/miscext2.script | 644, 670, 685, 714, 718 | delayed parts of an explosion. Equal numbers, but added to the place and time of this copy |
| lib/weapon.script | 838-840, 936, 938, 1051, 1136, 1151x6, 1157 | key from the package; see chain 6 |
| misc/projectile.inc/doexplode.inc, doexplodecustom.inc | 12, 139, 143, 165, 176, 180, 206, 224; 13, 111, 115, 137, 148, 152, 178, 196 | key from the projectile; see chain 9 |
| units/global.inc/readdeath.inc, writedeath.inc | 34, 35, 61; 15, 16, 76 | the key is common; the restoring is chain 7 |

Not clear: during generation the game processes window messages. If a click then drew a combo box, `RandomExt` would
shift on this copy until the next key. Nothing was found that does this.

### D: only host or sender draws (98)

| Files | Lines | What for |
| --- | --- | --- |
| gui/menu.inc/eventcustomgame.inc, eventhistoricalbattle.inc | 339, 342, 350, 358; 264, 267, 275, 283, 352, 361 | season, places; host in the room |
| gui/menu.inc/onshortcut.inc | 1122, 1135 | key of a demolition, sent; chain 7 |
| lib/map.script | 297, 298, 306 | nations of a quick game, host |
| lib/miscext.script | 219, 224, 225, 230, 238, 245; 1082, 1147, 1164-1167 | best position; capture |
| lib/misc.script | 1718, 1719 | point on a line, only if both ends are equal. In theory also by the way of A2 |
| lib/player.script | 3452 | how many waiting births per round |
| lib/unit.script | 3644, 3655, 3658, 3665; 4055, 4114, 4120, 9790, 9822; 4398, 12039, 12090; 4623, 4647, 4674; 5301x2; 7289; 11528x2, 11554 | computer players; gathering; fishing; capture; friendly fire (chain 1); search; key of a shot |
| lib/weapon.script | 635, 636, 693, 696, 698 | spread and aim (chain 3) |
| lib/ai.script; units/global.inc/progresseconomicai.inc; progresswarai.inc | 2517, 2518; 78, 742, 898, 911, 3142, 3309, 3396, 3397, 3786-3802 (5); 1749, 1750, 2681, 3840, 3841 | computer players |
| units/global.inc/writemove.inc | 112, 114 | sender, before sending |
| units/unit.inc/nothing.inc | 482x3, 492x3 | hunger, revolt |
| units/unit.inc/initial.inc; units/building.inc/initial.inc | 320, 321, 323, 324, 325; 390 | timers. Every copy draws, only the host uses them |
| units/building.inc/nothing.inc | 248, 255, 256, 265, 270, 271, 282, 283 | place at the rally point |

### E: picture and sound (61)

gui/menu.inc/docreate.inc 151; doprogress.inc 224 (the shipped file has 7 lines less before it); showsettings.inc 301,
594, 595, 1355 (chain 5); lib/gui.script 1044 (chain 5), 2752, 2966; common.inc/dogenerate.inc 2006, 2018;
generatemap.inc 986, 997; texturemap.inc 393, 404; env/env.inc/ontagstates.inc 52, 71; lib/miscext2.script 1891-1898,
1904, 1905 (first times of global timers for statistics and sound; the use of each one was not followed to its end);
lib/pfx.script 45, 203; lib/sound.script 396, 446, 501; lib/unit.script 2707 (on clients only smoke), 10824, 11103;
lib/weapon.script 1011, 1204, 1208; misc/ballon.inc/onaclanimationfloat.inc 7-11, 24-26 (would be a chain, but nothing
was found that creates a balloon in a match); progress/progress.inc/soundcontrol.inc 37, soundcontrolcounters.inc 18;
units/building.inc/nothing.inc 62, 85, 367, 390; units/global.inc/readnewp.inc 43, writenewp.inc 25;
units/unit.inc/deathstage1.inc 72, deathstage2.inc 75, deathstage3.inc 72, initial.inc 191,
onaclanimationreachedattack.inc 65, ontagstates.inc 193, 599.

### F: menu, editor, single player, loading (63)

gui/menu.inc/donewgame.inc 101, 104, 112, 120 (the host has chosen the season before); doprogressquickplay1x1.inc 616,
643, 706; doprogressquickplay2x2.inc 647, 798, 1052; showcustomgame.inc 511, 512, 1300; showhistoricalbattle.inc 24, 25,
765; showinternetshell.inc 463; shownews.inc 279; showscenariohelper.inc 370, 371, 808; showscenariotriggereditor.inc
128, 129, 950; common.inc/postprocess.inc 133-342 (12, only maps that are not random); lib/map.script 45, 46, 87, 88, 95;
lib/misc.script 601, 627, 628, 656x2, 5305; lib/miscext2.script 2757-2762; lib/miscext3.script 30; lib/movie.script 799,
1179; lib/serial.script 842, 870-875.

### N: never runs (13)

common.inc/dogenerate.inc 185, 187; gui/menu.inc/showeditorinfo.inc 366, 370, 373, 375, 603 (debug switch that no script
sets); lib/gui.script 1268; lib/misc.script 2790, 2801, 3845, 3860; lib/weapon.script 1048 (only if the key is exactly 0).

### Engine, Delphi `Random` (165)

| Class | Sites | Addresses |
| --- | --- | --- |
| B | 2 | 0x7E0FD9, 0x7E0FEC: B4 |
| C | 5 | 0x710A1F, 0x715FE1, 0x716252, 0x71D343, 0x71A322: first values of map keys, replaced by the key of the match (replacement inferred) |
| D | 1 | 0x6AC24C: `GenerateMapRandKey`, the host draws the map key |
| E, objects | 12 | 0x7C53EB, 0x7C5544, 0x7C55FC, 0x7C569E, 0x7C5700, 0x7C5762, 0x7C581B, 0x7C5849, 0x7C5A11, 0x7C5AB9, 0x7C5B68, 0x7C5CF1: mesh, material, size, turn, children, decal. Set to random only in files of trees, stones and effects, never in those of units and buildings |
| E, ground | 5 | 0x82F2BA, 0x830D30, 0x830E40, 0x831A8C, 0x832727: variant of a tile |
| E, effects | 127 | noise 5, sound 1, lens flare 7, stars 8, clouds 12, textures 3, sediment and water 10, sprites 4, background 6, progress bar 3, decals 2, light 1, fountain 11, lightning 2, tracers 15, fire 20, particles 17 |
| F | 2 | 0x73EBF5, 0x73EC38: placing objects in the editor |
| N | 10 | 0x7563FD (random height of a pattern: switched off in all 680 patterns); 0x830157, 0x8301B1, 0x731A49, 0x731CAC (script functions that no script calls); 0x72D2FF (only without a project); 0x7D4A8E (flag is never set in the source of the port); 0x7E5962, 0x7E597C (offset of way nodes is 0, no script sets it); 0x78E634 (seed of a player, for a group offset that no script switches on) |
| – | 1 | 0x60E47D: the script function `random` |

Animation generator: 0x86F3A7 (only sails and paddles), 0x86E691 (idle horses), 0x7C8076 and 0x7C80BC (first frame of
walking and standing). Attacks are started without a random frame, so no effect on blows was found (read).

## 7. Not settled

- How often a client reaches the random search of A2 in a real battle.
- Whether a battle map uses the random counter of A10: these maps are not in the installed data. The scenario machine
  was not read to the end.
- Whether a random size or turn of a tree changes a ray or a collision anywhere else in the engine. The box and the
  radius do not use them.
- How large the spread of B4 is: its step depends on a setting of the map that was not looked up.
- Whether window messages during map generation can ever draw from `RandomExt`.
- Classes were found by reading. Apart from the measurements quoted, no entry was switched on and off, so by the rule of
  this project no *effect* here counts as proven.
