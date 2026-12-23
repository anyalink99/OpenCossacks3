# What is not deterministic in Cossacks 3

A list of every place where two copies of the game calculate something on their own and can get different results.
It continues section 4 of [DESYNC.md](DESYNC.md). Line numbers are those of the shipped scripts under `data/scripts`.
Addresses are those of `cossacks_gog.exe`.

**State: second version.** Section 6 lists what is still open.
Not read, or not to the end: scenario machine, ship transport, balloon, computer players in detail, score.

Distances are in units of length of the game, "units" for short where no men are meant. A cell of the passability map is
half a unit wide (0x7D9374). A pikeman walks 1.2 units in a second of game time.

Marks used in all tables:

- **measured**: seen on the stand with original programs, numbers in section 5;
- **read**: follows from the script or the machine code, not tried;
- **inferred**: a conclusion that still needs a test.

## 1. Short answers

1. The game has no common simulation. The host decides, and each client draws its own estimate in between.
2. **Hit points of a building differ between host and clients while it is attacked. This is normal in the original.**
   With equal frame times the difference is small and short. A client with long frames sees the hits late and then
   shows up to 700 points more than the host.
3. **The correction of buildings is much rarer than believed**: every 15 s at 64 frames per second on the host, about
   every 60 s at 15 frames, every 220 s at 5 frames (the last two calculated from a measured counter).
4. A building **cannot be destroyed or captured on one copy only**, as long as packages arrive and ids are equal. Both
   are decided by the host and sent. Section 3.
5. The reason for point 3 is a brake in the engine that slows **all** global scripts: one round of the player machines
   takes about 18 frames. Section 4.
6. **Hit points of units are the largest error and are never corrected.** In a fight 10 to 30 % of the living show other
   points on a client, nearly always too many. Deaths are right. Section 5.6. The main cause in a small fight is
   that clients strike the wrong target or nobody. Section 5.12. A port as client can avoid that. Section 5.13.
   Blow by blow: **the same blow does the same damage on every copy**, only head shots differ. What differs is the
   **number** of blows. Section 5.14.
7. **The same battle on one program ends differently every time.** Who wins is close to chance, how many die is stable.
   Port and original can only be compared by such sums. Section 5.5.
8. **Clients take hit points from buildings that nobody attacks**: a unit ordered at a castle fights a man on its way,
   and on the client its blows hit the castle. Proven by switching. Section 5.12.
9. **A faster beat does not change a battle** in a way that could be measured, and it changes few rules: mainly how
   often a computer player looks at its enemy. Sections 4.1 and 5.7.
10. A slow client is about 2 units behind while units walk. In a large battle this alone put 20 % more of its units
   beyond one unit and 4 % more beyond four. Section 5.8.
11. When the host disappears, the new host goes on with its own values, errors included. Section 5.10.
12. **Units turn differently on each copy, but this changes no damage**: not who is hit, and not when the first blow
   falls. It does change the next walk, by 0.3 to 0.7 units. Section 5.15.
13. **Units stand at other places because of time, not because of the calculation.** With the same step, orders in the same
   step and the same view, original and port stay equal to the last bit (1,500 and 1,900 steps, up to 252 men).
   Section 5.17.
14. **In a large battle the goals are equal 99 % of the time and the units still part.** The largest single cause beyond
   4 units is a mistake in the attack script: a unit that stops is sent with the enemy's place instead of its own, and
   the client's unit runs there. Next: the planner answers a small difference of the start with another way, plans come
   earlier or later, a client moves units in longer steps than the host (0.39 s against 0.16 s on average). With all of
   it switched off 0.9 % of the units are more than 4 away instead of 3.3 %. Section 5.18.

## 2. The catalogue

Columns: *Who*: H = only the host calculates, all = every copy. *Fixed later*: is the host's value ever sent.
*Grows*: can the error grow. *Decides*: does the client's own value decide anything while the host lives.
In all rows marked "all", the client's value **becomes the truth when that client becomes the host** (DESYNC.md 6.2).

### 2.1 Damage and death

| Subject | Who | Depends on | Fixed later | Grows | Decides | Mark, place |
| --- | --- | --- | --- | --- | --- | --- |
| melee and immediate hits: number of hits | all | own animation mark, so frame time; the client needs only the attack tag, the host also order and `attackdelay=0` | units never, buildings yes | yes | no | read, units/unit.inc/onaclanimationreachedattack.inc:9-60 |
| damage of one hit | all, two formulas | client leaves out the attacker's squad bonus and the head shot (5 %, `random`); it does use the target's shield bonus | as above | yes | no | read, lib/miscext2.script:351-439 |
| last hit | H | the client applies a hit only if the target survives it | death is sent by tag | no | no | **measured** (5.2), miscext2.script:382, 504 |
| shots: is there a shot | H | target search of the host | sent (ReadProj) | no | – | read, lib/unit.script:11520 |
| shots: what they hit | all | flight integrated per frame, collision test per frame, positions of the units on this copy | no | no | no | read, misc/projectile.inc/nothing.inc, port/game/XBehaviours.pas (0x624480) |
| explosion: who is in range | all | own positions, order of the cell list, limited number of hits | no | yes | no | read, miscext2.script:547-603. Buildings are left out here: only the direct target is hurt |
| delayed parts of an explosion (0.275 to 0.64 s) | all | own game time, step of the global machine (section 4) | no | no | no | read, `_misc_ProjSimulatePointsProgress` |
| walking target gets 5 less from bullets | all | is the target walking *here* | no | yes | no | read, miscext2.script:300-439 |
| death of a unit | H | – | tag | no | – | read |
| debris of a falling building (300, 900 and 100 damage) | all | `uniqrnd` of the building, which is **not equal** on host and clients | no | yes | hurts units near by differently | value **measured** (5.4), effect inferred, unit.script:11453-11506 |
| death by hunger, desertion | H | chance **per step** of the unit, so frame time and camera of the host | tag | – | – | read, units/unit.inc/nothing.inc:482, 492 |

The line `SetRandomKey(floor(uniqrnd*gc_MaxInt)); // sync multiplayer` shows that the authors wanted equal debris. It
does not work for buildings, because `uniqrnd` itself comes from `RandomExt` (unit.script:2726) at a moment when the
host's generator stands elsewhere. For units made by `WriteNew` it is equal on all copies (measured).

### 2.2 Buildings, capture, building

| Subject | Who | Depends on | Fixed later | Grows | Mark, place |
| --- | --- | --- | --- | --- | --- |
| hit points | all | 2.1 | yes, rarely (section 4) | between two packages | **measured** |
| burning below 2000 | all | `floor(dt*90)+1` per step: the +1 makes many short steps faster | with the hit points | yes | **measured**: 92 to 103 per game second, units/building.inc/nothing.inc:121, 456 |
| start of burning | all | own hit points | with the hit points | – | **measured**: up to 0.7 s later on a client with long frames |
| destruction | H | host's hit points below 10, or the last hit | tag | no | **measured** |
| capture: moment | H | `random` picks one unit per scan cell and only that one is tested for the distance | ReadPlayer | no | **measured** equal on all copies; the moment itself is chance; miscext.script:963-1185, unit.script:4641 |
| capture: building of a computer player dies instead | H | `random>0.25` | tag | no | read, miscext.script:1147 |
| demolition of a defeated player's buildings | H | `RandomExt`; **no package**, only the hit points change | with the hit points | no | **measured** by accident: clients saw 4300 for 8 to 18 game seconds while the building burned on the host; miscext.script:1385-1418 |
| demolition by order | all | draws from `RandomExt` only if the own hit points are above 1999 | with the hit points | yes | read, units/global.inc/readdeath.inc:49 |
| building progress | all | own animation marks of the workers | stage by tag, end by tag, then hit points := maximum | no | read, onaclanimationreachedconstruct.inc |
| gate | H decides | open or closed is a tag | tag | no | read, readgate.inc; the walk through it: DESYNC.md 11.11 |

### 2.3 Movement, orders, search

| Subject | Who | Depends on | Fixed later | Grows | Mark, place |
| --- | --- | --- | --- | --- | --- |
| walking, turning | all | frame time, camera | stop position, if still walking | yes | DESYNC.md 4.1, 4.2 |
| collision, stuck units | all | number of checks, order of lists | as above | yes | DESYNC.md 4.3 |
| paths | all | which units wait in the same step, positions; one plan per round of the global machine (section 4), land and water in turn | no | yes | read, progress/progress.inc/nothing.inc:117 |
| **target of a unit that strikes** | all | the first order in the list of this copy, written into the unit again when a package of the host ends its attack; the host's own orders are not sent | each change on the host, but the client overwrites it | yes | **measured** (5.12), units/unit.inc/onaclanimationreachedattackend.inc:10, unit.script:8448 |
| target search | H | `random`: first unit in the cell, far cells, timers | order is sent | no | read, unit.script:4796, 4872, 4992 |
| way out of the crowd ("best position") | H | `random` | order is sent | no | read, miscext.script:219-245 |
| spread of a move order | sender | `random`, before sending | equal on all | no | read, units/global.inc/writemove.inc:112 |
| leaving a building | H | exit delay by the host's steps | ReadLeave | no | read, unit.script:4460, 4543 |
| hold bonus of a squad | H | host's round of the player machine | every 0.1 s at best | no | read, units/global.inc/progress.inc:164, readlansyncdata.inc:56 |
| angle of shooters | all | own turning, then set to the host's angle | tag | no | read, units/unit.inc/ontagstates.inc:519 |

### 2.4 Economy, players, end of the game

| Subject | Who | Depends on | Fixed later | Mark, place |
| --- | --- | --- | --- | --- |
| resources of a player | H | – | differences, 0.1 s at best | DESYNC.md 3.6 |
| **wood in each tree, food in a field** | all at creation | `random` on every copy; only the host counts down | never | read, env/env.inc/initial.inc:79-89, nothing.inc:84 |
| **market prices** | all | own time and own trades | never; the amount traded comes from the host | read, lib/res.script `_res_ProcessEconomy`. The client can be shown another price than it gets |
| production bar | all | own time, own check of resources | the unit itself comes from the host | read, units/building.inc/doprogressorders.inc |
| upgrade that raises life | all | each copy scales its own hit points | never for units | read, `_player_ApplyUpgrade` |
| defeat of a player | H | checked per round of the player machine | results | read, units/global.inc/progress.inc:50-140 |
| end of the game | all | own flags of the players | – | read, miscext2.script:3770. Effect on a client: open |
| end of the peace time | H | host's time | ReadPeaceTime | read, progress.inc/nothing.inc:677 |
| curves of the statistics | all | own time | every 20 s in part | read, progress.inc/nothing.inc:718 |
| computer players | H | – | orders | read, misc.script:2939 |
| scenario machine | all | own time | in part | read, **not to the end** |

### 2.5 Only the picture

Death angle and speed (unit.script:10824, 11103), smoke (building.inc/nothing.inc:62-85), tree stumps, field pattern
(readnewp.inc:43), balloon, sounds, effects outside the view. No influence on the game.

## 3. The castle

**Who lowers the hit points?** Every copy, for itself, from the hits it sees. Melee units and muskets cannot hurt a town
centre at all (measured with `_unit_CanKill`: pikeman, hussar, musketeer, dragoon, reiter, officer: no; cannon,
howitzer, mortar, grenadier, archer with fire arrows: yes). They can only capture it.

**What differs between host and client:**

1. *Time.* The client sees each hit one or two frames later.
2. *Late hits.* A client with long frames is behind by up to 0.5 s. Hits are rarely lost: one in six centres
   (measured, 5.2).
3. *The last hit.* The client never applies it. So a centre can go from **4300 points to rubble in one moment** on the
   client's screen. That happened with three howitzers: host 4300 to 0, both clients still showed 4300 (measured).
4. *Burning* starts later on the client if it is behind.
5. *The correction* comes every 15 s at 64 frames per second, on a slow host once in minutes. A siege of 4 to 24 s
   often ends before it. One was seen at work: both clients jumped to exactly the host's values of three centres.

**Can a building fall or change its owner on one copy and not on the other?**

- Destruction: **no.** Only the host sets the tag. In 13 sieges the tag was on both clients 10 to 210 ms after the host,
  the length of a client's frame.
- Capture: **no.** The host sends the new owner. Centre and cannon changed at the same moment on three copies, within
  20 ms.
- Three exceptions, not tried here: a lost package; ids that are shifted, then another object is hit; and a host
  change, after which the new host goes on with *its* hit points and its burning.

## 4. The brake: one round of the player machines takes about 18 frames

The interval of the global machine is written as 0.02 s (`gc_progress_Interval`, dmscript.global:1489). In reality the
counter `gProgress.progresstick` goes up **once in about 18 frames of the host** (measured).

Why: with four or more logical processors the machines of the players run through a worker thread
(port/game/XProject.pas:755-764). Its loop at 0x791085..0x7910A0 hands over one player, waits for the main thread
(`Synchronize`), sleeps 1 ms, and takes the next one. The main thread serves one per frame (measured, see below;
the loop itself was read in the machine code).

| Frame of the host | Rounds per second | Building package every |
| --- | --- | --- |
| 15.5 ms | 3.6 | 14.8 s |
| 47 ms | 1.2 to 1.3 | 40 to 45 s |
| 67 ms | 0.8 to 1.0 | 54 to 64 s |
| 204 ms | 0.23 to 0.24 | 220 s |

The interval in the last two columns is 53 rounds, calculated from the counter. At 15.5 ms it was also seen directly:
14.83 s between two packages. (An earlier note on the camera of the host is withdrawn, see 5.8.)

What else runs at this pace, and so depends on the frame time of the copy (read): path planning, sending resources and
counters ("0.1 s" is really 0.28 s at 64 frames), delayed parts of explosions, the check for defeat, the hold bonus of
squads.

**Proven by switching.** The script function `SetUseProgressPlayersThread` turns the worker off. Only the host was
switched, on, off, on, off, in one match:

| Host | Rounds per second at 16 ms | At 60 to 72 ms | Time between two packages, seen on both clients |
| --- | --- | --- | --- |
| worker on | 3.6 | 0.9 to 1.0 | 14.8 to 14.9 s |
| worker off | 64 | 15.5 | **0.83 s** |

The frame time at 16 ms did not change; the map was nearly empty. The large battle is in 5.7.

**Seen directly in memory.** The object of the worker is at +0xA8 of the player list (`TXPlayers`). In five running
originals it took 35 to 62 steps per second at 35 to 65 frames, so one step per frame, and made 3 to 4 rounds per
second.

**The worker can be missing.** It runs only if `UseMultithreadedMode` in the file `profile.cfg` of the player is True,
which is the default (port/game/XProject.pas:555, 1045). With False the beat is one round per frame from the start, and
`SetUseProgressPlayersThread(True)` has no effect. This was met by accident on the stand (5.7). Every test that compares
anything about buildings must check this setting on the host first.

### 4.1 Does the game itself change with the beat?

What counts **time** keeps its result; what counts **rounds** changes with the beat. Read in the scripts:

| Thing | Counts | With a faster beat | Rule or smoothness |
| --- | --- | --- | --- |
| production time of a unit | time, in the steps of the building | the same | – |
| finished unit appears | made at once by the step of the building (doprogressorders.inc:319-331) | the same | – |
| income and upkeep (player.script:242, 270) | time; the rest is kept to 1/100 | the same; the rounding loses less than 0.2 % | – |
| hunger, desertion | steps of the **unit** (4.2 of DESYNC.md), not rounds | the same | – |
| market prices (`_res_ProcessEconomy`) | time | the same | – |
| hold bonus of a squad | time | the same | – |
| way of a unit (progress.inc/nothing.inc:115-370) | **rounds**: all that wait are planned together | shorter wait, smaller groups, other ways | smoothness, but another rhythm in battle |
| delayed hits of explosions | time, rounded up to a round | up to 0.4 game seconds earlier | small |
| check for defeat, 8 s | time, rounded up | up to 0.4 s earlier | – |
| thinking of a computer player, every 2.4 s (dmscript.global:1486) | time, rounded up to a round, one player per round | about 8 % more often | small change of strength |
| its knowledge of the enemy, `gc_ai_UpdateEnemyInfoTick` = 200 (ai.script:1038) | **rounds** | every 3 s instead of every 55 s | **clear change of strength** |
| lowering of the game speed on a slow host (nothing.inc:560-634) | time, but with the mean of the last 8 rounds | reacts to 8 frames instead of 144 | to be watched |

A trap in the scripts: there is a list of units that wait to be made, one per round (`gWriteNewRequestList`,
player.script:3447). It would tie production to the beat. Its switch `gbool_progress_usewritenewrequestlist` is never
set by any script, and it was False in a running match (**measured**). So the list is **dead code**.

Production itself was **not** measured: in three tries the barracks took the order and made nothing (section 6).

**Measured in a large battle (5.7):** with 3 and with 50 rounds per second no difference was found in deaths, food,
delay from order to walking, traffic or the errors of the clients. The battle does not depend on the beat in a way that
these tests can see. What changes is the correction of buildings, and by reading the knowledge of computer players.

### 4.2 A middle way: a beat in time instead of frames

A shorter wait in the worker does not help much: the time goes into waiting for the main thread, one frame for each
player, not into the sleep of 1 ms (read, 0x791085). Two ways do help:

1. **Worker off, interval longer.** Each player machine has an interval, 20 game ms (`GlobalStateMachineInterval` in
   data/objects/objects.lib, kept at +0x34 of the player). Without the worker the interval is obeyed. **Measured** on an
   original host whose 14 machines were set to 390 game ms for the test: 3.5 to 3.6 rounds per second at 16 ms, the same
   as with the worker.
2. In the port: one call of the main thread serves all players.

Both give a beat that no longer depends on the frame time. The normal game has no single beat: by the rule of 18 frames
it is about 1.7 rounds per second at 30 frames, 3.3 at 60 and 8 at 144 (calculated). A fixed beat between 3 and 8 is
therefore inside of what players know, and a slow host no longer falls to 0.2.

## 5. The experiments

### 5.1 Method

Three original programs on one computer, so nearly no network delay. Game speed 14. Hidden windows. Centres were built
by a script on the host with the game's own function and finished at once. A reader process per copy read all objects
from memory every 15 ms. Orders came from the copy of the attacking player.

Limits: one or a few runs per case, one map, one nation. The numbers show the size of the effect, not its distribution.

**Discarded.** A first series was spoiled by the test itself: its clean-up killed the starting peasants, so the host
declared the players defeated and burned their buildings. It is used only for the row "demolition of a defeated
player's buildings". A first capture test also gave nothing: the units stopped 6.5 tiles away and the radius is 4.0. A
first count of hits mixed late hits, the last hit and a correction package and looked like lost hits;
the table in 5.2 replaces it.

### 5.2 Hit points of a centre under fire

"Differs" is the share of the time in which the client's value is not the host's. Clean series only.

| Attack | Frame host / client 1 / client 2 | Differs, client 1 / 2 | Largest difference | Client's last value, host's |
| --- | --- | --- | --- | --- |
| 2 cannons | 16 / 16 / 16 ms | 0 / 0 % | 0 | 10 / 10, host -80 |
| 3 howitzers | 16 / 16 / 16 ms | 0 / 0 % | 0 until the last hit | **4300 / 4300**, host 0 |
| 24 archers | 16 / 16 / 16 ms | 10 / 9 % | 200 | 97 / 95, host -2 |
| 12 grenadiers | 16 / 16 / 16 ms | 18 / 19 % | 208 | 182 / 179, host -27 |
| 5 grenadiers, three centres | 16 / 16 / 16 ms | 18 to 19 / 10 to 18 % | 211 | 15 to 153, host -166 to 6 |
| 5 grenadiers, three centres | 16 / **69** / **203** ms | 21 to 25 / 32 to 38 % | 413 / **695** | 2 to 368, host -37 to -2 |
| 8 archers, three centres | 17 / **66** / **219** ms | 29 to 36 / 39 to 50 % | 323 / **606** | 100 to 334, host -8 to 0 |

The median difference is 0 in all cases but one (100). The longest time with a difference of 95 or more was 0.04 s with
equal frames, 0.6 s at 66 to 69 ms and 5.4 s at 203 to 219 ms.

Are the hits late or lost? Hits counted just before the end (grenadiers with slow clients: just before the correction
package at 20.9 s):

| Case | Host, now | Host, 0.5 s earlier | Client 1 | Client 2 |
| --- | --- | --- | --- | --- |
| grenadiers, equal frames | 18, 19, 19 | 18, 16, 16 | 18, 19, 19 | 18, 19, 19 |
| grenadiers, slow clients | 17, 15, 14 | 17, 15, 13 | 17, 15, 14 | **16**, 15, 13 |
| archers, slow clients | 39, 39, 39 | 34, 36, 36 | 38, 37, 38 | 35, 36, 36 |

With equal frames no hit is missing. With long frames every client had at least what the host had 0.5 s earlier, except
one hit on one centre. So the difference is mainly **delay**. The last hit is left out here; a client never applies it.

### 5.3 Burning alone

All copies set to 1990 at the same moment, no attack.

| Frame host / 1 / 2 | Points per game second, host / 1 / 2 | Gone after |
| --- | --- | --- |
| 16 / 16 / 17 ms | 94 / 95 / 97 | 21 game seconds |
| 16 / 63 / 205 ms | 96 / 103 / 103 | 21 |
| 217 / 16 / 63 ms | 92 / 95 / 93 | 21 |

So burning is **nearly independent** of the frame time. It is a weak source.

### 5.4 The number `uniqrnd`

| Object | Host | Client 1 | Client 2 |
| --- | --- | --- | --- |
| 18 starting peasants, 11 units from `WriteNew` | equal on all three | | |
| centre 1 | 0.552 | 0.808 | 0.808 |
| centre 2 | 0.859 | 0.367 | 0.367 |
| centre 3 | 0.413 | 0.949 | 0.949 |

### 5.5 The same battle nine times on one program

Two mirrored armies of 40 pikemen and 40 musketeers, the same places to the last digit, both orders in one tick of the
host. Nine rounds in one match of three originals, 35 s each, all copies at 16 ms. The camera was sent to
the battle but may have scrolled away (5.8).

| After the order | Alive of 160, mean | Spread (standard deviation) | Side 0 minus side 1, spread | Lowest and highest |
| --- | --- | --- | --- | --- |
| 5 s | 151.8 | 2.2 | 3.1 | -7 to 4 |
| 10 s | 92.6 | 2.2 | 4.7 | -9 to 6 |
| 20 s | 63.3 | 2.9 | 7.0 | -17 to 8 |
| 30 s | 35.1 | 3.6 | **13.7** | **-32 to 16** |

- **How many** die is stable. **Who wins** is close to chance: the last round but one ended 0 to 36, the last 24 to 5.
  A few pikemen more after 10 s decide it.
- After 30 s only 42 % of the living are the same men in two runs; pure chance gives 22 %.

A unit in one run against the same unit in another run, and, for comparison, host against client inside one run:

| After | Two runs: median distance, more than 4 units | Host and client: median, more than 1, more than 4 | Hit points differ, two runs | Hit points differ, host and client |
| --- | --- | --- | --- | --- |
| 2 s | 0.15, 0 % | 0.1 to 0.2, 0 %, 0 % | 1 % | 0.5 % |
| 5 s | 0.7, 2 % | 0.1 to 0.2, 0.4 %, 0 % | 31 % | 14 % |
| 10 s | 0.6, 1 % | 0.2, 1 %, 0 % | 4 % | 9 % |
| 20 s | 3.4, **40 %** | 0.4, 12 %, 0.4 % | 57 % | 17 % |
| 30 s | 3.5, **43 %** | 0.5, 16 %, 0 % | 72 % | 33 % |

So the packages of the host hold a client about seven times closer than a second run of the same program is.

**What this means for port against original.** Positions and the winner cannot be compared, they differ between two
runs of the original as well. The number of living units over time can. With nine rounds on each side a difference of
3 % after 10 s or 6 % after 20 s would be seen (two-sided 5 %, power 80 %); with twenty rounds 2 % and 4 %.

### 5.6 Hit points of units in a fight

From the same nine rounds, equal frame times, so this is the smallest error that can be expected.

- After 10 s 67 % of the living pikemen have other hit points on a client, on average 10 of 90 too many, at most 50.
- Musketeers: 0 % after 10 s, 17 % after 20 s, 33 % after 30 s, on average 7 of 70 too many, at most 58.
- In 87 % of the differences the client shows **more** than the host. The error is one-sided and grows, nothing corrects
  it.
- Deaths are right: the client shows a death at most 0.13 s after the host, median 0. The last hit points it showed for
  the dead had a median of 29; 5 % of the dead still had full health on its screen.

### 5.7 The beat in a large battle

960 men a side (pikemen, musketeers, winged hussars, dragoons), three originals, 40 s after the attack order, then 13
more orders by the host and by client 1 in turn. Only the worker of the **host** was switched; its state was read back
from memory after each switch.

A first match was spoiled: the settings of the host held `UseMultithreadedMode = False`, left there by another test, so
the worker was missing in all four rounds and the switch did nothing. These rounds are counted below as what they were,
rounds without the worker. In that match the thread of the interface was off as well.

| | Worker on, 2 rounds | Worker off, 2 rounds of the same match | Worker off, all 6: mean, spread |
| --- | --- | --- | --- |
| rounds of the machines per second | 3.3, 3.0 | 52.8, 46.9 | 52, 5 |
| deaths in the first 20 s | 951, 934 | 878, 903 | 916, 24 |
| deaths in 40 s | 1284, 1224 | 1236, 1267 | 1284, 30 |
| food per game second and 1000 men | 87.6, 88.0 | 87.0, 88.2 | 88.2, 0.7 |
| game seconds per second | 1.40, 1.40 | 1.40, 1.40 | 1.40, 0 |
| frame of the host, ms | 16.6, 18.6 | 19.0, 21.2 | 19.2, 1.8 |
| sent by the host, kB/s | 31.0, 33.5 | 37.4, 32.3 | 33.9, 1.9 |
| order to walking, median, host and client | 0.1 to 0.2 s | 0.1 to 0.2 s | 0.1 to 0.2 s |
| the same, slowest tenth, on the host | 0.5 to 0.7 s | 0.6 to 0.7 s | 0.5 to 0.8 s |
| client: units more than 1 unit away | 15 to 18 % | 18 to 20 % | 13 to 20 % |
| client: more than 4 units | 0.7 to 0.8 % | 0.9 to 1.2 % | 0.5 to 1.6 % |
| client: other hit points | 11 to 14 % | 12 to 13 % | 11 to 13 % |

Delays were sampled every 0.1 s, so 0.1 means "at most 0.1". No row shows a difference that is larger than the spread
between rounds. The frame of the host was 2 to 3 ms longer without the worker in the same match, but it also grew from
round to round, so a price of this size is **possible, not proven**. Two rounds with the worker are few: a change of
the deaths by less than about 5 % would not have been seen.

### 5.8 Camera and frame rate of a client

**A slow client.** The battle of 5.5, two rounds, and the large battle of 5.7, one round. Client 1 ran at 74 to 78 ms,
client 2 at 16 ms in the same rounds, so the difference between the two is the effect of the frame time alone.

| | Client 1, slow | Client 2, the control | Effect of the frame time |
| --- | --- | --- | --- |
| steps per unit and second (host 11) | 6.4 | 11.1 | |
| small battle, after 2 s, all walk: median distance | **2.0** | 0.29 | 1.7 units behind |
| small battle, after 20 s: more than 1 unit | 44 % | 11 % | 33 points |
| small battle: more than 4 units | 0 % | 0 % | none |
| **large battle: more than 1 unit** | **41 %** | 21 % | **20 points, half of all** |
| **large battle: more than 4 units** | **4.7 %** | 0.8 % | **3.9 points, four fifths of all** |
| large battle: other hit points | 13.6 % | 13.1 % | none seen |

The host sent 37 kB/s in the slow round and 31 to 34 in others. One round only, so the size is rough.

**The camera.** A first test was wrong and is withdrawn: the camera scrolls away by itself on the stand, so both clients
had the battle out of view. The same holds for 5.2 to 5.7; whether the battle was in view there is not known. In the
repeat the command was given again twice a second, and the rhythm of the movement was measured: a unit in view moved
every 17 to 31 ms, a unit out of view every 77 ms, by 0.13 units. So the mechanism of DESYNC.md 4.1 is **measured**.

Three rounds of the battle of 5.5 (looking client against client that looks away; then the two exchanged; then all away):

| | In view | Out of view |
| --- | --- | --- |
| steps per unit and second | 12.7 to 13.4 | 9.6 to 11.0 |
| median distance to the host after 10 s | 0.26, 0.27 | 0.15, 0.16, 0.22, 0.27 |
| more than 1 unit after 20 s | 17 %, 21 % | 14 %, 20 %, 18 %, 20 % |
| more than 4 units | 0 % | 0 % |

**No effect of the camera on the error was found** in this small battle. Few rounds: an effect of a few points would not
have been seen, and long ways and crowds were not tried.

### 5.9 Debris among units

A centre with 160 men around it was destroyed, two times. 5 and 6 men died, **the same men on all three copies**, and no
man was only hurt. So the pieces differ on every copy (`uniqrnd`), but the deaths are those of the host. Two tries only.

Cannon balls: **no result.** Ten cannons and ten howitzers were placed near 75 men in three tries and did not hit
anybody in 14 s. Why was not found out.

### 5.10 The host disappears in a siege

One try. Grenadiers of client 1 burn a centre of client 2, 160 men fight beside it, client 1 runs at 60 ms or more.
The program of the host was stopped.

- The game stood still for 0.2 to 0.3 s. Then client 2 was the host and client 1 a client. The game ran on to the end of
  the test, 100 s, without a pause.
- **The new host goes on with its own values.** The centre had 1015 points on the old host, 1013 on client 2, 1043 on
  client 1. No value jumped. Before the change 12 % of the units had other hit points on client 2 than on the old host;
  these became the truth.
- The centre was destroyed on both at the same time. In the end the same 68 units lived on both. 7 % stood more than
  one unit apart and 10 % had other hit points, and this did not change any more in the last minute.
- The 12 barracks of the player who left lost their 40000 points on the new host within about 12 s. The other client
  showed them **unhurt until they fell**. This is the demolition of 2.2, now measured.

### 5.11 Port as host against the original as host

The battle of 5.5, nine rounds with the port as host and two originals as clients, against the nine rounds of 5.5.

| Living men after | Original | Port | Difference |
| --- | --- | --- | --- |
| 5 s | 151.8 (spread 2.2) | 152.8 (2.0) | +0.7 % |
| 10 s | 92.6 (2.2) | 92.0 (2.9) | -0.6 % |
| 15 s | 78.9 (2.5) | 75.9 (3.1) | -3.8 % |
| 20 s | 63.3 (2.9) | 61.3 (5.0) | -3.2 % |
| 30 s | 35.1 (3.6) | 33.0 (3.4) | -6.0 % |

No difference beyond chance. The value at 15 s stands out a little (t = 2.3), which is not unusual among five. The errors
of the clients are the same too: after 30 s 15 to 17 % are more than one unit away (16 % with the original) and 38 % show
other hit points (33 %). Host frames were 16 to 22 ms with the port and 16 ms with the original.

### 5.12 Clients strike the wrong target

**What was seen.** In matches of another test (2 x 2000 units) a castle stood at full hit points on the host, while the
clients counted it down in steps of 30. The attackers were 40 to 71 units away, in a fight with a man.

**Why** (read, places given):

1. A unit with an order meets an enemy. The **host** puts the order "attack this man" in front of its list: by the search
   on the way (units/unit.inc/nothing.inc:284, 343, 371; lib/unit.script:7340, 7358), by striking back
   (`_misc_DoDamage`), by its squad (unit.script:7165) or after a blow (unit.script:8409, 8432). **Such orders are never
   sent.**
2. The target object does reach the client. Each **change** marks the unit for action 9, also without a new tag
   (port/game/XGameObject.pas:3529, flags at +0x190). The client strikes the right man, once.
3. The state `OnAclAnimationReachedAttackEnd` calls `_unit_TryAttack` with the target of the unit's *order*. On the
   host that is the man. On the client it is the old order, for example the castle, or nothing. `_unit_TryAttack` then
   writes this target, or none, into the unit (unit.script:8448). **The state is not meant for clients**: it lacks
   `LanClientExecute` (units/unit.aix:149), and the engine refuses it there after each blow (0x732414). But while a
   client carries out a package of the host the engine lets every state run. When the package ends an attack (each shot
   of a musketeer, each stop of a pikeman), the animation is switched and runs its last steps, and with them this state
   (`Sub_0086F694`, port/game/XAnimation.pas). **Measured** on a port client: 418 of 5222 ends of blows came in this way.
4. The target of the host did not change, so nothing is sent, and the client keeps the wrong one until the host changes
   man. `_misc_DoDamage` does not look at the distance.

So it is not the package that fails. **The client itself overwrites the right target.** Shooters stop after every shot,
so they lose the target at once; pikemen strike without a stop and stay nearly right. In a replay the state never runs.

**Proven by switching.** 20 attackers of one kind, ordered at a castle 46 units away; on their way 30 men with 4000 hit
points who do not strike back. 13 s each, one round per line, three originals. "Lost" is host / client 1 / client 2.

| Attackers, switch | Castle lost | Men lost | Wrong target on client 1, client 2 |
| --- | --- | --- | --- |
| grenadiers, nothing changed (2 rounds) | 0 / 4290 / 4290 and 0 / 4294 / 4292 | 7110 / 300 / 270 and 7560 / 330 / 330 | 89 to 91 % the castle |
| grenadiers, **client 2 forgets the order** | 0 / 7955 / **0** | 8970 / 300 / 300 | 87 % the castle, 92 % nobody |
| grenadiers, **client 1 is given the host's own order** | 0 / **0** / 4290 | 7860 / **7920** / 300 | **0 %**, 96 % |
| grenadiers, **host repeats the target** every 0.45 s | 0 / 390 / 480 | 7500 / 7020 / 7050 | 3 %, 3 % |
| grenadiers, **host sends its own order** (ReadOrder) | 0 / 660 / 630 | 9120 / 9000 / 9180 | 6 %, 6 % |
| musketeers, nothing changed (2 rounds) | 0 / 0 / 0 | 2767 / 180 / 180 and 1254 / 180 / 180 | 76 to 80 % nobody |
| musketeers, host repeats the target | 0 / 0 / 0 | 2512 / 342 / 342 | 29 % nobody |
| musketeers, host sends its own order | 0 / 0 / 0 | 2093 / 900 / 900 | 7 % nobody |
| winged hussars, nothing changed | 0 / 0 / 0 | 9436 / 7322 / 7700 | 35 % nobody (host: 10 %) |
| winged hussars, host repeats the target | 0 / 0 / 0 | 9688 / 9688 / 9436 | 11 % nobody (host: 8 %) |
| pikemen, ordered at the castle (2 rounds) | 0 / 0 / 0 | 5576 / 5600 / 5600 and 5624 / 5496 / 5560 | 0 to 5 % nobody |
| pikemen, attack-move without a castle | 0 / 0 / 0 | 5448 / 4264 / 4192 | 24 % nobody |

In the lines with a repair by the host it starts after 3 s; "castle lost" and "wrong target" count from there, "men lost"
from the beginning.

- Only grenadiers took the castle as their target. The others strike nobody.
- So this is the main cause of the one-sided error of 5.6: blows that hit nobody on the client. In a large battle it is
  only one of several (5.13).
- The musketeers lose too little even with the right target: head shots, see 5.13.

**What a port host could send to originals**

| Package | Effect | Price | Side effects |
| --- | --- | --- | --- |
| action 9 with the unchanged tag and the target (flags 0x19) for men who strike | right target until the next attack ends, so it must be repeated | 11 bytes a unit (read: id 3, flags 1, tag 4, target 3). 144 men strike at a time in the large battle, at most 620: 3 kB/s, at most 14, for each client at two times a second | no new way: the distance to the host stayed 0.1 to 0.2 units. `OnTagStates` runs again; an unchanged tag starts no animation (read, not looked at) |
| `ReadOrder` "attack this man" when the host makes such an order | right target for the whole fight with this man | about 23 bytes for each new victim (calculated) | the client's order list for the unit is cleared, and "hold ground" is switched off there; this list is what a new host goes on with |
| `SendUnitHealth`, `SendBuildingHealth` | does not touch the cause, sets the result right each second | 0.9 kB/s | none known |


**Units with a wrong target do not stand in wrong places.** Large battle of 5.7, both clients: 20 % of the striking units
have no target on the client. Only 0.03 % of them are more than 4 units away, against 0.9 % of those with the right
target. They make up **0.1 % of all units beyond 4 units**.
All units without a target on the client, also those that stand or walk, are 25 % of the units and 3 to 5 % of those
beyond 4 units. The error goes into the hit points, not into the places.

### 5.13 `KeepHostTarget`: a port as client that keeps the host's target

The switch `Sync.KeepHostTarget` (port only, off by default) does not run the state `OnAclAnimationReachedAttackEnd` on
a client, also not while a package is carried out. No package and no script is changed, nothing is sent.

**The castle test of 5.12.** Host original, client 1 the port with the switch, client 2 original. "Lost" is host / port /
original. One round per line.

| Attackers | Castle lost | Men lost | Wrong target, port / original |
| --- | --- | --- | --- |
| grenadiers, order of the host | 0 / **0** / 4290 | 6870 / **6930** / 270 | 0 % / 90 % the castle |
| grenadiers, order of client 1 | 0 / 0 / 0 | 8610 / 9300 / 390 | 0 % / 89 % nobody |
| musketeers | 0 / 0 / 0 | 2414 / 1044 / 180 | 0 % / 79 % nobody |
| musketeers, **head shots off** | 0 / 0 / 0 | 1080 / **1080** / 180 | 0 % / 81 % nobody |
| musketeers, **head shots at full strength** | 0 / 0 / 0 | 4074 / 1080 / 180 | 0 % / 82 % nobody |
| winged hussars (2 rounds) | 0 / 0 / 0 | 8792 / 9576 / 8582 and 8568 / 9296 / 7574 | as the host / 5 and 16 % more nobody |
| pikemen, attack-move (3 rounds) | 0 / 0 / 0 | 5664 / 6168 / 5344, 5440 / 5696 / 4248, 5280 / 5344 / 5344 | 0 % / 10, 24, 0 % nobody |

An order to walk away, given on client 1 in the middle of the fight: all 20 units walk after 0.15 s on the host and
0.17 s on both clients (median). The switch does not delay a player's own orders.

**In battle** the port and the original were clients in the same rounds. Units with other hit points than the host:

| Battle | After 20 s, port / original | After 30 s, port / original | Mean error after 30 s |
| --- | --- | --- | --- |
| 80 against 80, pikemen and musketeers (2 rounds) | 2.5 % / 16.5 % | 1.5 % / 33.8 % | +0.7 / +7.3 |
| the same, head shots off (2 rounds) | 2.1 % / 20.8 % | 7.4 % / 55.3 % | +0.2 / +14.1 |
| 80 against 80, musketeers (1 round) | 0 % / 64.3 % | 4.2 % / 62.5 % | -0.4 / +11.2 |
| the same, head shots off (1 round) | 7.1 % / 61.4 % | 0 % / 78.8 % | 0 / +21.0 |
| **960 against 960, all kinds (2 rounds, 40 s, all looks)** | **9.9 %** / 12.5 % | | -1.0 / +1.3 |

In the large battle the target is repaired as well (men who strike nobody: 0.3 % of all units against 4.4 %), but the hit
points gain little. There other causes count, and the error changes its sign.

**The other causes**

1. **Head shots**, proven by switching (table above: `uniqrnd` of the shooters set to 0 and to 0.999). A bullet or an
   arrow has a chance of 5 % to do up to 500 points more, only on the host (lib/miscext2.script:420-437). That is
   12.5 points per shot on average, a musketeer's own damage is 9. It shows only on targets with thousands of points,
   as in the castle test. In a battle the hit mostly kills, and deaths come from the host: with and without head shots
   the port client was equally right.
2. **A client strikes more often in close combat.** On the port client men lost 2 to 19 % too many against hussars (12
   rounds, mean 11 %) and 0 to 9 % against pikemen (11 rounds, mean 4 %). On the host a man strikes every 0.5 game
   seconds, on a client, port or original, partly every 0.4. **Found and proven by switching**: the speed of the
   animation, and one blow more at the end of an attack. Section 5.14, causes 2 and 3.
3. **The damage bonus of a squad** counts only on the host (read, lib/miscext2.script:421-431). A test with 38 pikemen
   in a line of bonus 2 pointed that way (host 14564, port 13100; with the bonus set to 0 11548 and 12180), but a second
   round with 17 in the squad did not (15844, 16256). Weak.

Cause 2 can be repaired on a port client (5.14). For the others, and for original clients, only `SendUnitHealth` helps.

**Replays** do not have the wrong target: the engine never runs the state there. A replay of an original host, played by
the port with and without the switch, gave the same errors (4 to 9 % of the units, 0.3 to 0.9 points too few).

### 5.14 Every single blow

Every call of `_misc_DoDamage` (lib/miscext2.script:276) was written to a log on all three copies of one match: game
time, attacker, victim, weapon, raw damage, protection, squad bonus and shield, walking horse, head shot, points before
and after, applied or not, random key. Blows were paired by attacker, victim and time (tolerance 0.35 s). Frames 15.6 ms
on all copies. "C1 / C2" are the two clients.

**Three originals:**

| Fight | Blows host / C1 / C2 | On both, same damage | On both, other damage | Only on the host | Only on the client |
| --- | --- | --- | --- | --- | --- |
| 8 pairs, pikeman against pikeman | 174 / 189 / 181 | 173 / 168 | 0 / 0 | 1 / 6 | 16 / 13 |
| 8 pairs, winged hussars | 237 / 273 / 277 | 236 / 235 | 0 / 0 | 1 / 2 | 37 / 42 |
| 8 pairs, musketeers | 55 / 16 / 16 | 16 / 16 | 0 / 0 | 39 / 39 | 0 / 0 |
| 8 pairs, grenadier against pikeman | 88 / 67 / 69 | 55 / 55 | 0 / 0 | 33 / 33 | 12 / 14 |
| 3 times 5 pikemen against 5 musketeers | 151 / 130 / 129 | 113 / 111 | 0 / 0 | 38 / 40 | 17 / 18 |
| 40 against 40 pikemen | 883 / 712 / 732 | 626 / 626 | 0 / 0 | 257 / 257 | 86 / 106 |
| 36 musketeers against 36 pikemen | 461 / 412 / 406 | 351 / 348 | 4 / 4 | 106 / 109 | 57 / 54 |

**A blow that falls on both copies does the same damage on both.** All exceptions, here and with a port, are head shots.
The key of `RandomExt` was equal in
every pair of 32 fights with blows on all copies. In one more, 40 against 40, an original client had another key than the
host in all 639 pairs, and did the same damage all the same; one fight later the keys were equal again. In close combat
and musket fire the key did not move, so these blows do not use it. The head shot uses `random`, which has a stream of
its own on every copy (read); its value was not logged.
No points of a unit changed without a blow. The sum "only on the host, minus only
on the client, plus other damage, plus killing blows held back" gives the whole difference of the points in every fight:
**nothing is left unexplained**. In 40 against 40 the men lost 7064 points on the host, 5336 and 5392 on the clients.

**The causes**

| | Cause | Seen as | Share | Mark, place |
| --- | --- | --- | --- | --- |
| 1 | the client has lost the target (5.12) | only on the host | 215 of 257 in 40 against 40 and 29 of 39 of the musketeers; nearly all the rest are blows at a man already dead on the client | proven by switching; units/unit.inc/onaclanimationreachedattackend.inc:10 |
| 2 | the animation of the blow runs at speed 1 instead of 0.8: a blow every 0.4 s | only on the client | hussars 21 to 26 of about 40 | proven by switching (hussars: script repair on one client 26 and 0; `KeepBlowSpeed` 24 on the original, 2 on the port, same fight). Attacks set 0.8 (units/unit.inc/ontagstates.inc:266-270). At the end of a turn or a walk a client calls `_unit_ForceStateTag` (ondirectionreached.inc:21, onendpointreached.inc:39), an older copy of the same code that knows only 1 (lib/unit.script:11173). The engine sets 1 too while a unit turns (0x7D47A8). The host uses `OnTagStates` |
| 3 | one blow more at the end of an attack | only on the client | 12 to 16 in 8 pairs, 40 to 84 in 40 against 40 | proven by switching (`HoldBlow`, same fight: 10 on the original and 0 on the port, 84 and 4). The animation starts again by itself and strikes at once. On the host the end of the blow before is looked at first and often ends the attack; the client hears of it later |
| 4 | the host's victim or attacker dies in that moment | only on the client | 34 to 41 in 40 against 40 | measured |
| 5 | the killing blow is held back | points only | 0 to 21 blows of a fight | intended: deaths come from the host; lib/miscext2.script:382, 504 |
| 6 | head shot, 5 %, up to 500 points | other damage | 4 of 355 | measured; only the host draws the number, lib/miscext2.script:420-437 |
| 7 | bonus of the attacker's squad | other damage | not seen: the test could not form a squad | read, lib/miscext2.script:421-431 |
| 8 | grenadiers in close combat: the host is in the attack but does not strike while the pause after a throw runs (`attackdelay`, set only on the host); a client strikes | only on the client | 50 of 89 and 87 of 142 in 36 against 36 | count measured, cause inferred from units/unit.inc/onaclanimationreachedattack.inc:9 and lib/unit.script:8188, 8209. Open |

**What helps.** "Wrong" is the share of hurt, living men with other points than on the host, looked at every half game
second; behind it the mean distance in points. One figure for each round (the first client
where both had no help). Rounds differ much, so the fair comparison is an original and a port in the same fight: hussars
65 against 17 %, 97 against 63 %, 41 (with `RepeatTarget`) against 31 %; 40 against 40 pikemen 52 against 49 %, 80 against
32 %, 70 against 44 %, 65 against 46 %.

| Fight | Original client, no help | Original client, port host with `RepeatTarget` | Port client with `KeepHostTarget`, `KeepBlowSpeed`, `HoldBlow` |
| --- | --- | --- | --- |
| 8 pairs, winged hussars | 43 % 7.0; 35 % 6.1; 60 % 16.5; 65 % 12.1; 97 % 39.6 | 87 % 24.3; 41 % 5.4 | 17 % 2.2; 63 % 8.5; 31 % 4.1 |
| 8 pairs, musketeers | 96 % 18.7; 71 % 12.9 | **0 % 0.0** | 4 % 1.4 (only `KeepHostTarget` can act) |
| 5 pikemen against 5 musketeers, 3 times | 41 % 6.9; 53 % 7.9 | 24 % 3.1 | 11 % 1.1 |
| 36 musketeers against 36 pikemen | 63 % 10.2; 64 % 9.9 | 20 % 2.3 | **8 % 0.7** |
| 36 grenadiers against 36 pikemen | 68 % 16.1 | 62 % 9.1 | 58 % 7.0 |
| 30 against 30 pikemen | 70 % 19.1 | not tried | 62 % 7.2 |
| 40 against 40 pikemen | 62 % 11.7; 52 % 8.1; 80 % 10.4 | 74 % 8.8; 70 % 8.1; 65 % 8.2 | 49 % 4.4; 32 % 3.0; 44 % 3.8; 46 % 4.0 |
| the same, more than 10 points wrong | 29 %; 26 %; 30 % | 23 %; 24 %; 32 % | 5 %; 4 %; 3 %; 3 % |

In two more fights, each the first of a match, both clients had no target from the start. The switches were set only when
that fight had begun (inferred), so these are left out.

- **Port client:** `KeepHostTarget`, `KeepBlowSpeed` and `HoldBlow` together. They work with any host and send nothing.
- **Original clients, port host:** `RepeatTarget`. Shooters are then right: 62 blows on each copy. In close combat the
  lost blows come back, but causes 2 and 3 now act on more blows, and the client has too few points instead of too many.
  The host cannot reach causes 2 and 3 on an original client, because they lie between two packages. There only
  `SendUnitHealth` helps. Price of `RepeatTarget`: 0.3 to 2.9 kB
  for a whole fight of 15 to 24 s, at most 0.13 kB/s with 80 men.
- What is left on the port client: 58 to 71 of about 100 lost blows in 40 against 40 would hit a man who has died
  in the 0.2 s of `HoldBlow`, so they cost nothing. The rest is cause 8 and different neighbours.
- **A building is hit alike on all copies**: 8 grenadiers 27 and 24 blows of 110, 3 howitzers 36 blows, every one equal on
  the host, an original and a port. Archers: 25 blows on the host, 33 on both clients, the 8 more are cause 3.
- Cannon balls: the men die on all copies within 0.04 s, but most of the blows are seen only on the host (7 of 8), because
  the death arrives first.

**In a battle of 2000 against 2000** (one match each, 150 s, the same seed; port host, a port client and an original client
in the same fight). `H-blows-s7`: only `KeepHostTarget`, `KeepBlowSpeed` and `HoldBlow` on the port client. `H-full-s7`:
these three, `RepeatTarget`, `SkipDeadOfficer` and the set of DESYNC.md 8.6.

| | Port client, three switches | Original, nothing | Port client, all | Original, all on the host |
| --- | --- | --- | --- | --- |
| attackers that have no target here | 2.1 % | 10.5 % | 0.3 % | 0.3 % |
| units with other hit points | 10.2 % | 11.2 % | 2.7 % | 2.9 % |
| the same after the battle | 13.6 % | 15.8 % | 0.0 % | 0.0 % |
| town hall, difference that lasts longer than 5 s | 0 | 600 | 0 | 0 |
| units more than 4 away | 2.2 % | 2.6 % | 2.2 % | 2.4 % |
| host packages, kB/s | 54.8 | 54.8 | 57.6 | 57.6 |

So the three switches repair the targets of a port client, but hardly the share of units with other hit points: in a large
battle that needs `SendUnitHealth`. `RepeatTarget` gives original clients their targets back, too (232 kB in this match,
27,098 attacks). Places are not repaired by any of them. The counters of the clients were not written to a log.

### 5.15 Turning

A unit turns by speed times frame time, and the last step goes exactly to the end angle (0x7D0BE4, read). So the frame time
moves only the way there, not the end. The speed of the animation (5.14, cause 2) is a factor of the turn as well.

Measured with the logs of 5.14, angle on the client against the host at the same game time:

| Units | More than 5 degrees apart | How long (median, longest) |
| --- | --- | --- |
| 15 pikemen, orders to walk back and aside | 5 to 10 % of the time while walking | 0.05 to 0.60 s, 1.4 s |
| 15 winged hussars, the same, 15.6 ms on the client | 15 % | 0.15 s, 1.2 s |
| 15 winged hussars, the same, **62 ms on the client** | 32 % | 0.60 s, 5.5 s |
| 40 against 40 pikemen, during attacks | 27 to 37 % | 0.15 to 0.35 s, 7.2 s |

- **After a walk the end angle is the same**: 35 of 35 rests, to the degree, also on a client with 62 ms frames.
- **After a fight it can stay wrong** until the next order: 131 of 1104 rests of more than a second more than 5 degrees off,
  the worst 174 degrees. The host does not send the angle again.
- **The difference changes no blow.** `_misc_DoDamage` does not use an angle (read). In 40 against 40 the attacker stood
  more than 5 degrees apart at 131 of 267 first blows, up to 68 degrees. The first blow still fell within 0.003 s of the
  host's in 9 of 10 cases, the same for equal and for different angles, and 267 of 270 pairs of attacker and victim were
  the same.
- Reason: a client turns to the host's place and target by itself, and a client starts a turn during an attack when the
  angle is off (units/unit.inc/ontagstates.inc:519-535). The host's angle comes only with the end of a turn or a shot.

**But it changes the next walk.** A man turns while he walks (0x7D31F8: turn, then a step in the new direction), so another
start angle is another arc. Tested with two originals, each with its own game, equal steps and orders (as in 5.17, 2):
96 men at 96 places, in the second copy every fourth man turned by 45, 90 and 180 degrees before the order.

| Turned by | 1.6 s after the order, median / worst | 12 s | after a second order, 14 s |
| --- | --- | --- | --- |
| 0 (control) | 0 / 0, equal to the last bit | 0 / 0 | 0 / 0 |
| 45 degrees | 0.27 / 1.14 units | 0.23 / 1.05 | 0.24 / 1.11 |
| 90 degrees | 0.65 / 1.18 | 0.52 / 0.90 | 0.81 / 1.09 |
| 180 degrees | 0.72 / 1.52 | 0.59 / 0.94 | 0.89 / 1.54 |

So a wrong angle after a fight costs as much as the wait for the path (5.17) and does not heal on the way. No man took
another detour in this test. How large its share is in a battle was not measured.

### 5.16 A script that saves a replay stops the game

`UserProfileSaveReplay`, called by a script in the state `DoProgress`, stops the original and the port for ever. The state
runs inside a call of the player thread to the main thread. Saving stops that thread and waits for its end, while the
thread waits for the call to end (0x76B830, 0x78FA64, from 0x717B14). **Measured** on an original host and on a port host,
with the call stack of the port.

A player does not meet it: the menu, the window at the end of a game, quick save and autosave save from the main thread.
Saving by the dialog on a port host in a network game worked (275 kB, the match went on). Only a changed script saves there.
The port now lets a thread that is stopped from its own call end by itself. Test `TestProgressThreads` fails without
that. In a match a port host saved twice from the progress state in 0.6 and 0.5 s, and the match went on.

### 5.17 Paths, collisions and the first difference

**Method.** Three copies in one match, all orders by the host, the unit list read by the game's own scripts: a private
copy of the scripts writes every path request, every plan with its points, and the place of every watched unit in every
step of the game. Men: 1 alone, 24 alone across the map, 60 (later 180) through a gap in a palisade, two groups of 28
through each other, 12 past a standing man. Matches: o1 = three originals, p1 = port (host), port, original,
m1 = three originals without the thread for the player machines (`UseMultithreadedMode` False), f1 = the same with a
fixed step. In o1 other programs ran beside, so its frame times were uneven.

**The passability map is equal** on all copies at the start, after the palisade and at the end (65,536 cells, four
matches, 0 differ). Not tried: felled trees, ruins.

**Start and order are equal too.** All watched men stood at equal places to the last bit, and got the same goal to the
last bit. The tag "walk" is seen 0 to 45 ms after the host.

**The first difference is the wait for the path.** The planner runs once per round of the global machine (section 4), and
each copy has its own rhythm: the plan comes 0 to 373 ms after the request. The man who gets it first starts first.
One man, o1: request at 27.32 on all copies, plan after 328 / 0 / 0 ms. From then on the copies are 0.2 to 0.5 units
apart and stay so on a straight way.

Without the thread for the player machines the plan comes in the next step (22 ms at most, once 43). In m1 the 24 men
were then 0.03 to 0.08 units apart after 5 to 20 s, in o1 0.21 to 0.29, in p1 0.2 to 0.5 (medians). It is a setting of the
original's profile too. What it costs in a large battle was not measured.

**Paths** (o1, p1 and m1, host against each other copy, 1,821 pairs of plans):

| input | pairs | same path | same but for the first point | other path |
| --- | --- | --- | --- | --- |
| all equal: the man and all others in the round | 1,118 | 1,118 | 0 | 0 |
| the man equal, others in the round not | 358 | 355 | 0 | 3 |
| the man stands elsewhere (up to 0.9 units, one man 43) | 345 | 5 | 336 | 4 |

- Equal input always gave an equal path, also between port and original.
- The path of a man depends on who else is planned in the same round: the men with a goal in the same zone share one
  route, and what is cut from its ends for the first one is kept for the next ones (0x7E0D8C). So the order in which the
  requests fall into the rounds can change a path. Seen in 3 of 358 pairs, by 0.3 to 1.4 units.
- A blocked goal: each copy moves the goal to the next free place, and the host sends its own in the next package. If
  nothing free is near for any man of the round, each copy takes a **random** place in the cell (0x7E0D8C, `Random`);
  the host's place then overwrites it (read).

**Detours are where men part.** While a man walks, the engine looks ahead on his line (0x7D6968, 0x7D6460) and puts a
detour into the path when it touches a rock or a tree. Whether it does, and which side it takes, depends on the exact
place. In four matches 27 of 1,041 walks had a detour on some copy; only 7 were the same on all three. The worst case came
twice, for the same man at the same rock, in p1 and in m1, so **also between three originals**: one copy added 72 points to
his path, the others 6 or none, from places 0.02 to 0.1 apart. The path was equal until then. After 30 s he was
**27 units away**, after the next order 43. This is the mechanism that turns a tenth of a unit into a man at another place.

**Collisions add little.** Men do not block each other, they push by about 0.01 units a contact.

| apart from the host at the same game time, median / worst | 5 s | 10 s | 20 s |
| --- | --- | --- | --- |
| crowd through the gap, o1 | 0.03 to 0.11 / 0.48 | 0.05 to 0.12 / 0.72 | 0.05 to 0.11 / 0.72 |
| crowd of 180 through one cell, p1 | 0.06 to 0.34 / 0.82 | 0.13 to 0.16 / 3.12 | 0.11 to 0.36 / 0.81 |
| two groups through each other, p1 | 0.21 to 0.23 / 0.47 | 0.21 to 0.24 / 0.34 | 0.26 to 0.33 / 0.63 |

The difference is there before the first contact and does not grow in the crowd. The lists of the cells have other
contents after 5 s (one to two thirds of them equal, later fewer), and 1 to 6 % of the pairs stand in another order. The counter of blocked
steps (+0x84) stayed 0 on all copies in every look (6 a second), so "who gives way" was never decided by it. The man in
the way was pushed by 0.01 to 0.03 units.

**Would a fixed step solve it?**

1. *A fixed step alone: no.* f1: step of 0.0328 game seconds on all three, and the player machines without their thread, so
   the plan came one step after the request. The men were 0.02 to 0.1 units apart (o1: 0.2 to 0.3), but none was equal
   to the last bit after the first step. Two reasons: the order arrives in another step, and a man out of view moves in
   every third step only, so his first step is cut at another place. The engine's own switch for a fixed step
   (cadencer +0x70) also lets the real clock in: the start of a walk is measured with it (0x71108C, 0x7D1AA0).
2. *A fixed step, orders in the same step, the same view: yes, to the last bit.* Four programs, each with its own game
   on the same map, one step of 1/64 s per frame, the same orders at the same step number (three originals, one port). Over 1,500 steps, with 252
   men, two orders and the crowd through the gap: **original and original equal to the last bit in every step, original
   and port as well.** Orders were given without the random spread. A second
   test: 120 men on the way past the rock above, 1,900 steps, original and port equal to the last bit as well.
3. *The same with another camera on one copy: no.* 182 of 252 men differed from the first step after the order, because
   men in view move in every step (DESYNC.md 4.1). At the end 0.05 units median, 0.27 at most.

So the simulation itself is deterministic, and the port is the same machine. What differs is **when** things happen: the
length of the step, the step in which an order and a plan arrive, and the camera. Lockstep needs all four: fixed step,
orders with a step number, movement without regard to the view, one state of the random numbers. An original client can
do none of them, so for mixed matches only correction by the host helps.

### 5.18 What takes units apart in a large battle

One against one, 2000 units on each side, 100 s of battle, three copies. On every copy the place, the state, the goal
and the points of the way of every unit were written down ten times a second (`match.py --ways 1`). For each unit that
got away from the host's place, `ways.py causes` looks for the time in which the distance grew and for what the two
copies did then. Three matches as shipped: two with originals (seeds 7 and 8), one with ports (seed 7).

**The orders are the same, the walking is not** (**measured**):

- the goals of host and client are equal 99 % of the time, and most differences last 0.1 s, the way of the message;
- the game clocks of the copies are 0.02 s apart or less in 90 % of the looks, once 0.15 s.

So nothing is lost and no wrong order is given. The host sends goals and never places, and each copy brings the unit to
the goal by itself. Shares of the time that units spend beyond a distance, by what brought them there:

| What happens | beyond 1.5 | beyond 4 | beyond 16 | ports, beyond 4 |
| --- | --- | --- | --- | --- |
| a stop message names a foreign place | 9 % | 36 and 42 % | 64 % | 39 % |
| both copies plan another way to the same goal | 9 % | 32 and 25 % | 31 % | 25 % |
| the way comes earlier or later: one unit waits, or goes on along its old way | 18 % | 13 and 18 % | 5 % | 12 % |
| coarse steps out of view, late start | 27 % | 6 and 5 % | 0 % | 8 % |
| a detour round an obstacle on one copy only | 13 % | 8 and 9 % | 0 % | 12 % |
| same way, what is left of an older difference; others | 24 % | 5 and 3 % | 0 % | 4 % |
| *all units beyond it, share of the time* | | *3.4 and 2.8 %* | *0.5 %* | *3.3 %* |

(The first and the third column: originals, seed 7. The second: seeds 7 and 8.)

**1. The foreign place: a mistake in the attack script** (**read** and **proven by switching**). When a unit that walks
to its enemy may strike, `_unit_TryAttack` stops it: `SetTagStates` writes the unit's own place into the goal (STP) and
sets `sync_stp`, "client, compare your place" (lib/unit.script:8359). At its end the same function writes the place of
the enemy into the goal (8447). Both leave in one message. The client's unit still walks, finds itself too far from "the
host's place", drops its way and walks straight to the enemy (units/unit.inc/ontagstates.inc:631-666), while the host's
unit stands. One stop in five carries a foreign place (7,922 of 39,018 with seed 7, 7,278 of 38,655 with seed 8). Mostly
the next message comes before the unit has gone far; 570 to 670 times in a match and client it went more than 2 units
(ports: 780 to 800), at worst 29.

**2. Another way for the same goal: the amplifier** (**measured**). The planner answers a small difference of the start
with a large one of the way, because it chooses corners and sides of obstacles. Ways with a bend that differ by more
than 1.5 units (and the distance of the starts):

| The unit starts on both copies | originals | ports | ports, all causes off |
| --- | --- | --- | --- |
| less than 0.05 apart | 3.0 and 2.9 % | 5.2 and 2.5 % | 0.7 and 0.8 % |
| 0.05 to 0.2 | 5.1 and 5.4 % | 6.2 and 6.5 % | 3.1 % |
| 0.2 to 1 | 12.1 and 11.3 % | 13.1 and 12.0 % | 10.4 % |

Nine tenths of the units that got beyond 4 this way had started 0.2 or more apart. **Followed way by way** (`ways.py
chain`, both seeds): units that start equally far apart fare very differently, depending on whether the copies plan the
same way.

| Start apart | another way | beyond 4 before the next goal, with another way | with the same way |
| --- | --- | --- | --- |
| 0.2 to 0.5 | 9 % | 12 and 8 % | 1.5 and 1.1 % |
| 0.5 to 1 | 13 % | 13 and 9 % | 2.2 and 1.2 % |
| 1 to 2 | 16 % | 19 and 15 % | 2.4 and 1.4 % |

So the small difference comes first (3, 4 and 5 make it) and the plan enlarges it five to eight times as often as a
common way does. On a common way three quarters of the squared distance lie along the way: the small difference is one
of time.

That equal starts give other ways at all comes at least partly from the memory of the planner (**read**): whoever goes
round an obstacle first numbers the cells round it (0x7DF9D0), the numbers stay until something is built or destroyed
there, and they decide on which side the next man passes. Results are also handed from man to man in a round
(`HeadLimit`, `TailLimit` in 0x7E0D8C). With both switched off (`PlanAlone`), 1.4 and 1.5 % of the equal starts gave
other ways, without the handing on alone 0.7 and 4.7 %.

**3. The moment of the plan.** Every copy plans in its own beat (5.17): the way comes 0.3 s after the goal in the
median, 0.5 s in 90 %, and on two copies 0.1 s apart in the median, 0.3 s in 90 %, 0.5 s in 99 %. Until then a unit
stands or goes on along its old way, often away from the new goal.

**4. Coarse steps** (**measured**, the reason **read**). Out of view a client moves a unit mostly every 0.3 to 0.5 s, by
0.6 units and a horse by 1.1; the host every 0.1 to 0.2 s. On average, view included, 0.39 s against 0.16 s. The
interval goes from 0.6 s in peace to 0.2 s at war, and "war" is measured by the searches for an enemy
(progress/progress.inc/nothing.inc:453-466). Only the host searches (units/unit.inc/nothing.inc:96-111), so for a client
it is always peace.

**5. The stop.** A client's unit that is nearer than 1.0 to the host's place (1.25 in close combat, 2.0 for shooters)
stops where it is, and nothing corrects a unit that stands. Of the pairs that both stand 28 % are more than 0.5 apart, 7
% more than 1, 0.2 % more than 4.

**Switched off one by one** (each match once unless marked; the same armies, places and orders):

| | beyond 1 | beyond 4 | beyond 16 | its own share beyond 4 |
| --- | --- | --- | --- | --- |
| originals as shipped, seed 7 | 25.7 % | 3.40 % | 0.49 % | |
| without the foreign place (`--without foreignplace`) | 25.4 % | 2.30 % | 0.20 % | 36 % to 0 |
| originals as shipped, seed 8 | 23.9 % | 2.77 % | 0.48 % | |
| without the foreign place, seed 8 | 23.1 % | 1.54 % | 0.13 % | 42 % to 0 |
| with equal steps (`--without coarsesteps`) | 18.4 % | 3.32 % | 0.85 % | 6 % to 1 % |
| the same, seed 8 | 16.6 % | 2.76 % | 0.62 % | 5 % to 1 % |
| planner in every frame (`--thread 0`) | 23.5 % | 3.45 % | 0.86 % | 13 % to 0.5 % |
| the same, seed 8 | 19.9 % | 1.88 % | 0.37 % | 18 % to 0.4 % |
| without the foreign place, equal steps | 16.4 % | 1.30 % | 0.12 % | |
| the same, seed 8 | 13.3 % | 0.95 % | 0.11 % | |
| without the foreign place, planner in every frame | 23.4 % | 1.66 % | 0.11 % | |
| the same, seed 8 | 19.2 % | 0.91 % | 0.07 % | |
| ports as shipped | 24.5 % | 3.26 % | 0.58 % | |
| **ports with all of it off, and the planner without memory** | **9.8 %** | **0.92 %** | **0.08 %** | |

Each cause goes away when it is switched off. Equal steps alone do not lower the share beyond 4, in both pairs of
matches: the foreign place then takes more units there (814 and 631 times, 608 and 485 as shipped). Why is not known.
Once the foreign place is corrected, equal steps take away another 43 and 38 %, the planner in every frame 28 and 41 %.
So the foreign place comes first. In the match with the planner in every frame and seed 7 the host showed an error box
when the battle was over (`WriteMove:psquad=nil` in its log).

With everything off seven tenths of the time beyond 4 are gone, in unit seconds of both clients:

| Ports, beyond 4 | as shipped | all off |
| --- | --- | --- |
| foreign place | 11,800 | 0 |
| another way, or a detour on one copy | 11,200 | 7,700 |
| the way earlier or later | 3,700 | 70 |
| coarse steps, late start | 2,300 | 330 |
| the rest | 1,200 | 490 |

So the amplifier stays: the starts are still 0.2 to 1 apart, which the stop rule (5) allows, and a plan makes more of
it.

**Other conditions** (three originals, seed 7; time beyond 4 units):

| | beyond 1 | beyond 4 | what stands out |
| --- | --- | --- | --- |
| good line, equal computers | 25.7 % | 3.4 % | |
| line with 60 ms delay for all | 26.8 % | 4.0 % | nothing |
| the same, the host stood still once for 3.5 s | 33.8 % | 6.8 % | the clients are up to 4 s of game time ahead |
| bad line for one client (120 ms, breaks of 3 s) | 38.0 % | 8.3 % | that client is behind; its neighbour has 3.9 % |
| one client at 7 frames a second | 54.6 % | 11.9 % | plans and steps come later; its neighbour has 4.7 % |
| two against two, 1000 units each | 23.9 % | 2.2 % | detours on one copy 39 %, foreign place 8 % |
| seven minutes of battle | 22 % | 1.6 to 6.3 % in each minute | no growth with time |

**Not a cause:** lost or wrong orders (1 % of the time), the game clock, damage, the map, contacts (5.17). **A wrong
heading after a fight**: 20 % of the ways begin with headings 30 degrees or more apart, but compared with ways that
start equally far apart they add -1 to +1 % to the distance after 3 s. **Gates and palisades**: 11 and 9 % of the time
is spent within 6 units of them and 12 and 11 % of the time beyond 4; in the gate itself 1 and 0.6 % of the time, 1.6
and 0.8 % of that beyond 4. Single units that get stuck there are not excluded by this. Rocks and trees are not the main
source of large distances, as 5.17 suggested, but 8 to 12 %, in the battle of four players 39 %.

**Not measured:** ships, workers, wars with computer players.

### 5.19 The corrections in practice

The causes of 5.18 taken away in four ways, one against one with 2000 units on each side, two different battles (seeds 7
and 8), three copies, one match each. Share of the time that a unit of a client is farther from the host's place than:

| | 1 | 4 | 16 |
| --- | --- | --- | --- |
| originals as shipped | 25.7 and 23.9 % | 3.41 and 2.77 % | 0.49 and 0.48 % |
| port host without corrections, original clients | 28.7 and 23.3 % | 4.08 and 2.77 % | 0.93 and 0.50 % |
| **port host** (`OwnPlaceAtStop`, `WalkToHostPlace`), original clients | 23.9 and 19.7 % | 2.01 and 1.38 % | 0.19 and 0.18 % |
| **mod**, three originals | 7.6 and 6.0 % | 0.77 and 0.45 % | 0.09 and 0.06 % |
| port host and mod, original clients | 7.4 and 5.8 % | 0.60 and 0.57 % | 0.04 and 0.11 % |
| **ports**, also `PlanAlone`, `PlanAtOnce`, `EvenSteps` | 9.0 and 7.1 % | 0.84 and 0.69 % | 0.11 and 0.13 % |
| the same ports and the mod | 7.3 and 6.1 % | 0.85 and 0.69 % | 0.08 and 0.16 % |
| **ports**, also `ShortDetour` and `SendWays` | 8.2 and 6.7 % | 0.21 and 0.12 % | 0.01 and 0.01 % |
| all of it, ports and the mod (seed 7) | 6.1 % | 0.20 % | 0.01 % |

Single matches of the same kind differ by a third, so small differences between the rows mean nothing. The mod is
`syncmod.py` (`match.py --mod all`), five changes in four scripts of the game. Results: `desync-results/ways-*.json`.

**Under worse conditions** (seed 7, beyond 4, client 1 and client 2):

| | as shipped | port host, original clients | mod, originals | ports |
| --- | --- | --- | --- | --- |
| client 2 at 6 to 7 frames a second | 4.66 and 11.90 % | 1.94 and 14.16 % | 0.71 and 1.01 % | 0.25 and 0.42 % |
| bad line for client 2 (120 ms, breaks of 3 s) | 3.86 and 8.31 % | 2.03 and 6.06 % | 0.64 and 3.72 % | 0.19 and 6.71 % |
| two against two, 1000 units each (three clients) | 2.2 % (mean) | 2.02 and 1.74 and 1.78 % | 0.66 and 0.64 and 0.66 % | 0.15 and 0.13 and 0.16 % |

The port host alone hardly helps a client with a slow computer or a bad line: what goes wrong there, goes wrong on the
client. The other clients gain in every row. On the bad line the mod did better than the ports, one match each; why is
not known.

**Which switch takes away what.** `OwnPlaceAtStop`: the foreign place, 36 and 42 % of the time beyond 4 before, at most
1 % after. About a fifth of these stops have no target any more, because the enemy died in the same moment; a first
version left them out and 7 to 10 % stayed. `EvenSteps`, `PlanAtOnce`, `PlanAlone`: together from 2.0 and 1.4 to 0.84
and 0.69 %. `ShortDetour` and `SendWays`: what 5.18 calls the amplifier.

**A detour on the long side: a mistake in the engine** (**read**, and **proven** with the port's code in
`TestDetourTakesTheShortSide`). A unit that meets an obstacle on its way goes round it along a ring of numbered cells
(0x7DFE14). Both directions are tried and the shorter one is taken. From the number 0 backwards the ring goes on at its
last number, but the search takes any neighbour whose number is not below that of the start (0x7DF71A), often number 1.
That leads straight back, the side counts as closed, and the unit walks round the long side. In a model with random
obstacles this is 12 % of the detours, at worst nine times the way. On another copy the unit passes half a unit beside
the obstacle, or meets it one cell further. The farthest units of the ports came from this, up to 48 apart. A mod cannot
reach it.

**The way of the host.** `SendWays` sends the points of every way with a bend in an action of its own (number 13), right
after the host has planned, and again when the host's unit makes a detour. The client's unit walks by them. An original
does not know the action, so all copies must be ports. About 35,000 ways in a match of 100 s, 0.97 MB: 9 kB/s more for
each client, and 0.7 to 1 MB more in the replay. Without it four fifths of the ways that differ begin while the unit
walks, so a common starting place at the last stop would not help. What stays are mostly detours that only the client
makes, and ways that are straight on the host and bent on the client; those are not sent.

**Nobody jumps** (**measured**, raw places every 0.1 s). The longest step is 4 units everywhere, as in the original.
Steps of more than 1.5 units on a client: 12,659 in a match as shipped, 11,613 with the port host, about 20 with the mod
or with ports.

**The price.** The port host and the mod send nothing more (68 to 73 kB/s for each client, 7.8 to 8.4 MB of replay in
100 s). With the mod an original client needs 30 ms for a frame instead of 18 to 26: it computes as much as the host now
(`coarsesteps`). On ports no difference was seen.

**Tried and dropped: the corners by usual orders.** A port host can lead original clients round its corners with move
orders. With all corners the units were 3.7 behind, because every new goal costs a new plan and the corners slide while
a unit walks: beyond 1 29 % instead of 26 %, beyond 4 3.7 %, 23 % more traffic. With the farthest corner only it was 33
and 3.2 %. So for original clients the choice of another way stays, with a port host and with the mod.

## 6. What is still open

| | Question | State |
| --- | --- | --- |
| e | cannon balls: who is hit | 8 blows seen, the men died alike on all copies (5.14); too few for a rule |
| o | grenadiers strike too often in close combat on clients | the pause after a throw is known only to the host (inferred, 5.14 cause 8) |
| p | the bonus of a squad, blow by blow | the test could not form a squad |
| g | the port as client among originals | not tried; as host see 5.11 |
| j | production with both beats, measured | tried three times: the barracks took the order but made nothing. By reading, production does not hang on the beat (4.1) |
| k | the middle way (4.2) in a large battle | only its beat was measured, on a small map |
| l | computer players with a faster beat | read only (4.1) |
| m | host change with a slow new host, more tries | one try so far |

## 7. What could be done

A: a port host with original clients. B: only if all play the port. C: not without changing the game. Prices are
calculated from 9 bytes for a unit or building unless marked.

| Rank | Source | Way | Class | Price | Risk |
| --- | --- | --- | --- | --- | --- |
| 1 | hit points of units: 11 to 14 % wrong in a large battle, up to 33 % in a small one, never corrected | send them once per second, only those that changed (`SendUnitHealth`) | A | 100 units in a package once per second: 0.9 kB/s for each client; the host sends 31 to 37 kB/s in all now (measured, three copies) | low: the client only sets the value, deaths stay with the host |
| 2 | buildings: a correction every 15 s, 60 s or more on a slow host; blows that hit the wrong building (5.12) | changed buildings once per second of **real time** (`SendBuildingHealth`) | A | below 0.5 kB/s for 50 buildings | low |
| 3 | demolition of a player who left | covered by rank 2 | A | – | low |
| 4 | the state at a host change | ranks 1 and 2 keep all clients close to the host, so the new host starts with nearly right values | A | none | low |
| 4a | clients strike the wrong target (5.12) | **port client**: `KeepHostTarget`, the state at the end of a blow is not run. **Built and measured** (5.13) | A, on the client's side: works with any host | none | low: the state is not meant for clients |
| 4b | the same, for original clients | port host: `RepeatTarget`, the target with every attack tag and once more a second later. **Built and measured** (5.14) | A | at most 0.13 kB/s with 80 men in a fight (measured) | low; very good for shooters, no gain in close combat, there rank 1 |
| 4d | a stopped unit is sent with the enemy's place (5.18) | port host: `OwnPlaceAtStop` sends the unit's own place. Mod: the attack script leaves the goal of a stopped unit alone (`foreignplace`). **Built and measured** (5.19) | A | none | low; the host's unit keeps its own place as goal while it stands |
| 4e | a unit waits for its way or goes on along the old one (5.18) | every copy: a round of the players in every frame, port `PlanAtOnce`, mod `planatonce`. **Built and measured** (5.19). A port host cannot do it for original clients | A, on the client's side | processor time of the main thread | medium: the scripts of the players and the computer players run far more often (rank 6) |
| 4f | coarse steps out of view on clients (5.18) | every copy: port `EvenSteps`, mod `coarsesteps`. **Built and measured** (5.19). A port host cannot do it | A, on the client's side | an original client computes as much as the host: frames 5 to 10 ms longer; not seen on a port | low |
| 4g | another way or a detour for the same goal (5.18) | port `PlanAlone`, mod `planalone`: the search keeps nothing from the units before. What stays comes from the different starts. **Only between ports**: `ShortDetour`, a detour on the shorter side, and `SendWays`, the host sends the points of the way. **Built and measured** (5.19) | A, on the client's side; `SendWays` C | none; `SendWays` 9 kB/s (measured) | low; `SendWays`: original clients cannot read it |
| 4h | a client stops up to 1 to 2 units from the host's place and stays there (5.18) | mod `closerstop`: at most 0.5. Port host: `WalkToHostPlace` sends it on foot | A | `WalkToHostPlace` 0.2 kB/s (measured) | low |
| 5 | beat of the global scripts hangs on the frame time | fixed beat of 3 to 8 rounds per second (4.2) | A for the host | none expected | medium: not tested in play; helps only hosts below about 30 frames |
| 6 | the same, one round per frame | turn the worker off | A for the host | 0 to 3 ms per frame in a large battle | medium: computer players learn about the enemy 18 times as often |
| 7 | a slow client is 2 units behind | step in fixed time on that client | B | processor time on a computer that has none left | high |
| 8 | pieces of a falling building | common `uniqrnd` | B | none | low, but only the picture gains (5.9) |
| 9 | trees, fields, prices | send at a host change | B | one large package | medium |
| 10 | random target search, capture, hunger | nothing to do: the host decides and sends | – | – | – |
| 11 | an exactly equal calculation on all copies | **only between ports**: fixed step, orders with the number of their step, movement without regard to the view, one state of random numbers. Shown to work step by step (5.17), not built | C | far less: orders instead of states | high: a mode of its own, original clients cannot join |

**Recommendation: ranks 1 and 2, each with its own clock, and 4a with 4c in the port as client. Leave the beat as it is.**
The faster beat brought nothing in battle that could be measured. Its one clear gain, the buildings, is reached by
rank 2 without touching any rule, and it would change the strength of computer players.
