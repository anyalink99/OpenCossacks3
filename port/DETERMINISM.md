# What is not deterministic in Cossacks 3

A list of every place where two copies of the game calculate something on their own and can get different results.
It continues section 4 of [DESYNC.md](DESYNC.md). Line numbers are those of the shipped scripts under `data/scripts`.
Addresses are those of `cossacks_gog.exe`.

**State: second version.** Section 6 lists what is still open.
Not read, or not to the end: scenario machine, ship transport, balloon, computer players in detail, score.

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
7. **The same battle on one program ends differently every time.** Who wins is close to chance, how many die is stable.
   Port and original can only be compared by such sums. Section 5.5.
8. **Clients take hit points from buildings that nobody attacks**: a unit ordered at a castle fights a man on its way,
   and on the client its blows hit the castle. Proven by switching. Section 5.12.
9. **A faster beat does not change a battle** in a way that could be measured, and it changes few rules: mainly how
   often a computer player looks at its enemy. Sections 4.1 and 5.7.
10. A slow client is about 2 cells behind while units walk. In a large battle this alone put 20 % more of its units
   beyond one cell and 4 % more beyond four. Section 5.8.
11. When the host disappears, the new host goes on with its own values, errors included. Section 5.10.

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

| After | Two runs: median distance, more than 4 cells | Host and client: median, more than 1, more than 4 | Hit points differ, two runs | Hit points differ, host and client |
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
| client: units more than 1 cell away | 15 to 18 % | 18 to 20 % | 13 to 20 % |
| client: more than 4 cells | 0.7 to 0.8 % | 0.9 to 1.2 % | 0.5 to 1.6 % |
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
| small battle, after 2 s, all walk: median distance | **2.0** | 0.29 | 1.7 cells behind |
| small battle, after 20 s: more than 1 cell | 44 % | 11 % | 33 points |
| small battle: more than 4 cells | 0 % | 0 % | none |
| **large battle: more than 1 cell** | **41 %** | 21 % | **20 points, half of all** |
| **large battle: more than 4 cells** | **4.7 %** | 0.8 % | **3.9 points, four fifths of all** |
| large battle: other hit points | 13.6 % | 13.1 % | none seen |

The host sent 37 kB/s in the slow round and 31 to 34 in others. One round only, so the size is rough.

**The camera.** A first test was wrong and is withdrawn: the camera scrolls away by itself on the stand, so both clients
had the battle out of view. The same holds for 5.2 to 5.7; whether the battle was in view there is not known. In the
repeat the command was given again twice a second, and the rhythm of the movement was measured: a unit in view moved
every 17 to 31 ms, a unit out of view every 77 ms, by 0.13 cells. So the mechanism of DESYNC.md 4.1 is **measured**.

Three rounds of the battle of 5.5 (looking client against client that looks away; then the two exchanged; then all away):

| | In view | Out of view |
| --- | --- | --- |
| steps per unit and second | 12.7 to 13.4 | 9.6 to 11.0 |
| median distance to the host after 10 s | 0.26, 0.27 | 0.15, 0.16, 0.22, 0.27 |
| more than 1 cell after 20 s | 17 %, 21 % | 14 %, 20 %, 18 %, 20 % |
| more than 4 cells | 0 % | 0 % |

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
  one cell apart and 10 % had other hit points, and this did not change any more in the last minute.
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
of the clients are the same too: after 30 s 15 to 17 % are more than one cell away (16 % with the original) and 38 % show
other hit points (33 %). Host frames were 16 to 22 ms with the port and 16 ms with the original.

### 5.12 Clients strike the wrong target

**What was seen.** In matches of another test (2 x 2000 units) a castle stood at full hit points on the host, while the
clients counted it down in steps of 30. The attackers were 40 to 71 cells away, in a fight with a man.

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

**Proven by switching.** 20 attackers of one kind, ordered at a castle 46 cells away; on their way 30 men with 4000 hit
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
| action 9 with the unchanged tag and the target (flags 0x19) for men who strike | right target until the next attack ends, so it must be repeated | 11 bytes a unit (read: id 3, flags 1, tag 4, target 3). 144 men strike at a time in the large battle, at most 620: 3 kB/s, at most 14, for each client at two times a second | no new way: the distance to the host stayed 0.1 to 0.2 cells. `OnTagStates` runs again; an unchanged tag starts no animation (read, not looked at) |
| `ReadOrder` "attack this man" when the host makes such an order | right target for the whole fight with this man | about 23 bytes for each new victim (calculated) | the client's order list for the unit is cleared, and "hold ground" is switched off there; this list is what a new host goes on with |
| `SendUnitHealth`, `SendBuildingHealth` | does not touch the cause, sets the result right each second | 0.9 kB/s | none known |


**Units with a wrong target do not stand in wrong places.** Large battle of 5.7, both clients: 20 % of the striking units
have no target on the client. Only 0.03 % of them are more than 4 cells away, against 0.9 % of those with the right
target. They make up **0.1 % of all units beyond 4 cells**.
All units without a target on the client, also those that stand or walk, are 25 % of the units and 3 to 5 % of those
beyond 4 cells. The error goes into the hit points, not into the places.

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
   rounds, mean 11 %) and 0 to 9 % against pikemen (11 rounds, mean 4 %). Measured blow by blow: on the host a man
   strikes every 0.49 to 0.50 game seconds, on a client, port or original, partly every 0.4 and partly every 0.5. Not
   the cause: the attack pause (0 on all copies), the order (an attack order on the host each time), the camera (host
   in view 0.492 to 0.499, away 0.490 and 0.492). The reason is **open**.
3. **The damage bonus of a squad** counts only on the host (read, lib/miscext2.script:421-431). A test with 38 pikemen
   in a line of bonus 2 pointed that way (host 14564, port 13100; with the bonus set to 0 11548 and 12180), but a second
   round with 17 in the squad did not (15844, 16256). Weak.

None of the three can be repaired on a client without a package: `SendUnitHealth` corrects them all.

**Replays** do not have the wrong target: the engine never runs the state there. A replay of an original host, played by
the port with and without the switch, gave the same errors (4 to 9 % of the units, 0.3 to 0.9 points too few).

## 6. What is still open

| | Question | State |
| --- | --- | --- |
| e | cannon balls: who is hit | tried, the guns did not fire |
| g | the port as client among originals | not tried; as host see 5.11 |
| j | production with both beats, measured | tried three times: the barracks took the order but made nothing. By reading, production does not hang on the beat (4.1) |
| n | a melee client counts 1 to 19 % blows too many | the blows come every 0.4 instead of 0.5 s in part (5.13); the reason is not found |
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
| 4b | the same, for original clients | the host repeats the target of striking men | A | 3 kB/s, at most 14, for each client | low, but rank 1 gives the same picture for less |
| 5 | beat of the global scripts hangs on the frame time | fixed beat of 3 to 8 rounds per second (4.2) | A for the host | none expected | medium: not tested in play; helps only hosts below about 30 frames |
| 6 | the same, one round per frame | turn the worker off | A for the host | 0 to 3 ms per frame in a large battle | medium: computer players learn about the enemy 18 times as often |
| 7 | a slow client is 2 cells behind | step in fixed time on that client | B | processor time on a computer that has none left | high |
| 8 | pieces of a falling building | common `uniqrnd` | B | none | low, but only the picture gains (5.9) |
| 9 | trees, fields, prices | send at a host change | B | one large package | medium |
| 10 | random target search, capture, hunger | nothing to do: the host decides and sends | – | – | – |
| 11 | an exactly equal calculation on all copies | – | C | – | – |

**Recommendation: ranks 1 and 2, each with its own clock, and 4a in the port as client. Leave the beat as it is.**
The faster beat brought nothing in battle that could be measured. Its one clear gain, the buildings, is reached by
rank 2 without touching any rule, and it would change the strength of computer players.
