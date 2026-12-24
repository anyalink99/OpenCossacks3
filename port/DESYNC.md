# Desynchronisation in the multiplayer of Cossacks 3

A static study: the program cossacks_gog.exe (addresses in hex), the scripts of the game and the source of the port.
Nothing here was measured in a running game, unless it says so. It is the base for a later protection by the port as
host.

Marks: **proven** = read in the machine code or the script text at the given place; **inferred** = follows from proven
facts, but not seen directly; **open** = not known. Script paths are relative to data/scripts, unless they start with
gui/. Line numbers are those of the shipped files. S1 to S9 are scenarios (section 7), T1 to T16 tests (section 9), A
to Q ideas (section 8), T-B and T-C the later tests of section 11.

## 0. Summary

### The picture in five sentences

The game is not lockstep: the host decides, and sends its *decisions*. Every copy then walks, fights and builds by
itself, with its own frame time, its own camera and its own random numbers. Differences in positions and hit points
are therefore normal, also between original programs. They do little harm as long as every copy gives the same
**unique id** to the same object. If the ids once shift, that client is lost for good, and the game does not notice.

### Main findings

1. **Each copy counts the ids itself.** The id in a creation package is only compared and logged. One lost creation
   shifts all later ids (0x828554, readnew.inc:93-94). Section 4.4. In battles on the stand without another error no
   id was lost (sections 11.2, 11.4).
2. **One unreadable action throws away the rest of the host's tick package** (0x734DF0). The game has a cause of its
   own: the counter package with a squad the client does not know (progress.inc/readlansyncdata.inc:49-61). Sections
   3.2, 3.7.
3. **The built-in repair stops at the first id without a unit**, and every shot uses up such an id. After that the
   client asks again and again. In a battle the repair cannot work (miscext2.script:4124, writeproj.inc:35-36). It can
   even do harm: units made twice, and then the client's counter is ahead for good. Sections 3.3, 11.3.
4. **The camera changes the simulation.** Objects in view move each frame, others in larger steps (0x828264, 0x7C4BD4,
   0x7C4CC8). Section 4.1.
5. **No fixed time step; time above 1 s per frame is lost** (0x710606, 0x50B090). A host that stalls falls behind its
   clients, and they can only slow down by 12.5 %. Sections 4.2, 4.6.
6. **Hit points of units are never compared or sent**, only those of buildings (building.inc/nothing.inc:483-488).
   Section 3.4.
7. **A host change carries no state.** The new host's estimates become the truth. Section 6.
8. **The host obeys wrong ids.** A move order of a client is not tested for the owner of the unit (readmove.inc).
   Section 1.4.
9. `WriteSync` / `ReadSync` look like a full synchronisation, but are never started and are broken. Section 3.5.
10. **In the port:** apart from the known constant 1e-40 instead of 1e-5 (four units, already fixed elsewhere) no
    other wrong constant and no difference in tick, ids, random numbers and packages was found. Two more places round
    to Single where the original does not (0x82C5C4, 0x726AE8); their effect is tiny. Section 5.

11. **"Units do not react, then recover" was no lost order on the stand.** 18,507 plain move orders in battle: all
    reached the host. The host puts retreats and attacks of its own in front of them, and a slow or standing host
    delays all. Sections 11.7, 11.8.
12. **A unit that is pushed into a closed wall walks straight through it**, and each copy has other units pushed. A gate
    that shuts in a crowd lets other units pass on each copy (0x7D6968). Section 11.11.

### Biggest risks, in order

Shifted ids (S1) – repair flood (S2) – host change (S6) – stalls of the host (S5) – a stream damaged on a slow
line (S8, inferred) – units standing in the wrong place (S4).

### Best ideas for a port host

1. Send actions that may fail in a package of their own (A). Nearly free, and removes the known root of S1 to S3.
2. Ask an original client for its id counter with an impossible id in action 9 (B, section 8.2). It answers by itself.
3. Resources in absolute form (J), one queue for all messages (G), time messages more often (F).
4. Then hit points of units (C), and positions of standing units through action 8 (D), which every original client can
   read although the game never sends it.

## 1. The model: who decides what

### 1.1 Transport

- Every package is a 14-byte header (payload size 4, kind 2, sender id 4, receiver id 4; receiver 0 = all) and the
  payload. TCP carries it, so packages of one sender arrive complete, once and in order. **Proven**
  (0x5B3D08..0x5B49CB, 0x5B4458 receiver, 0x5B41B8 sender).
- The sender loop 0x5B41B8 calls `SendBuf` until everything is out. A "would block" answer counts as 0 bytes and the
  loop simply spins. There is no lock around the loop. **Proven.**
- There are two ways out of the program:
  - game packages (kind 1200) go into a queue and are sent by a worker thread `TSendDataThread` (0x5BA3A4 queue,
    0x5BA5E4 / 0x5BADFC thread; switched on by `LanSetSendDataThreadEnabled(true)`, scripts/lib/init.script:226);
  - parser messages (kind 50: game time, sync requests, surrender, pause of the session …), the ready handshake and
    the messages for the public server are sent at once by the main thread (0x5BAE28, 0x5BA194).
- Two consequences:
  - **Order between a parser message and the game packages is not kept** (proven from the two paths). A time message
    or a repair answer can overtake game packages that were written earlier.
  - When the socket buffer is full, the main thread can write its message **in the middle of** a half-sent game
    package on the same socket. The receiver has no way to find the next header again, so the stream is lost from
    there on. **Inferred** from the unlocked loop; it needs a slow connection. See test T9.
- With a public server the host has one socket to the server for all clients (0x5B72C0), and the server passes the
  packages on. Without it the host has one socket per client. The host itself passes a client package on only if its
  receiver id is not 0 and not its own (0x5B784C).
- A client does not look at the receiver id of a game package: 0x5B7BE0 takes every kind above 1000. So a host may
  send a game package to one client only, and the client treats it as a normal one. **Proven.**
- A reading error is swallowed: 0x5B784C and 0x5B7BE0 have an empty `except`.

### 1.2 One tick of the engine (0x732078)

Checked instruction by instruction; the port (port/game/XRecordManager.pas:260-376) is the same.

Host, every tick:

1. executes **all** game packages of the clients that have arrived, in order of arrival (0x734DF0);
2. writes one action 9 for all objects whose state tag, target object, target position or angle has changed (0x7333AC);
3. sends the collected package once and keeps a copy in the replay list for the whole game;
4. runs `OnTagStates` for its own changed objects, in **descending unique id order**.

What the scripts write in step 4 or later in the frame goes out with the next tick.

Client, every tick:

1. sends its own collected package (requests), if there is one;
2. takes the first received package, executes all its actions, then runs `OnTagStates` for the changed objects;
3. repeats step 2 **until the received list is empty** (0x73238B..0x73239B).

So a client runs everything it has received at once. There is no buffer against jitter, no "execute at game time X"
and no wait for a late package. The time stamp of a package (0x735E30) is the receiver's own time and only serves the
local replay. After a network stall, a client executes many host ticks in one frame, with no simulation time between
them.

**Proven.**

### 1.3 What travels, and what each copy computes itself

| Matter | Host | Client |
| --- | --- | --- |
| Creation, removal | decides, sends type, position, unique id | creates with **its own next id**, logs a difference |
| Economy, resources, statistics | decides, sends at most once per round of the player machines (4.2), so 3 to 4 times a second at 64 frames | shows the received values |
| Enemy search, target | decides, sends tag + target object (action 9) | no search (units/unit.inc/nothing.inc:96-111), but **when a package of the host ends an attack, the client sets the target back to that of its own order list** (DETERMINISM.md 5.12) |
| Path of a unit | computes its own path | **computes its own path** to the same target position |
| Walking, collisions | own simulation, own frame time | **own simulation, own frame time** |
| Melee damage | applies it, decides about death | applies its own estimate, never lets a unit die from it |
| Shots | decides, sends start, target, random key | flies the same projectile, estimates its damage |
| Building progress | own builders' hits | own builders' hits, corrected by the hit point package |
| Death | decides, sends as state tag | plays it |
| Computer players, capture, famine, revolt | only here | nothing (scripts/lib/misc.script:2939) |
| Market prices, wood in each tree, food in each field | own values | **own values**, never sent (DETERMINISM.md 2.4) |
| End of the game, scenario triggers | checked here | checked here as well, with the client's own values and time |
| Script `random` | own values | own values, different |

The host never sends positions of moving units. It sends *decisions*; the results drift, and only some of them are
pulled back later (section 3).

### 1.4 The way of one order

Example: a player on a client sends ten pikemen somewhere.

1. The click calls the writing state `WriteMove` on the client. The spread of the target points is drawn with the
   client's `random` **before** sending, so everybody gets the same points (units/global.inc/writemove.inc).
2. The client's package leaves at the start of the client's next tick.
3. The host executes `ReadMove` in its next tick: it sets the order and the state tag `execute_move` and the state
   target position (STP) of each unit.
4. The host's action 9 takes tag, STP, target object and arrow angle of each changed unit to all clients.
5. Every copy, also the host, then runs `OnTagStates` for the unit and puts it on its **own** path request list; the
   path comes some ticks later (progress/progress.inc/nothing.inc:115-323).
6. Every copy moves the unit by its own frames and collisions.

Attack, guard, patrol, build, repair and gain orders go the other way: `ReadOrder` runs on the clients too, so the
order list exists on all copies, but only the host acts on it.

A client's order therefore takes: client frame + trip + host frame + trip + client frame. The host's own orders take
effect on the host at once and on a client one trip later. Nothing delays the host to make it equal.

### 1.5 Reliable or not

There is no message the game treats as optional, no number of a package, no acknowledgement and no repeat. TCP is
trusted fully. If one action of a package cannot be read, **the whole rest of that tick package is dropped** (section
3.2), and nobody is told.

**The host does not test the owner of a unit in a move or an order.** `ReadMove` finds the unit by its id and gives
the order (readmove.inc:20-45, `_unit_OrderMove`, `_unit_AddOrder`); neither script compares the unit's player with
the sender. **Proven** for the move, and for the single units of ReadOrder as far as readorder.inc goes. So a client
whose ids have shifted gives orders to *wrong* units on the host, perhaps to units of another player. The host's world
itself is then changed by the client's error.

## 2. Catalogue of the packages

Field letters: i = 32-bit integer, f = 32-bit float, b = Boolean, s = string, y = byte, w = word. All `Read…` states
are in scripts/units/global.inc unless another folder is given. C>H means a client sends a request to the host, H>C
means the host sends to all.

### 2.1 Actions inside a game package (kind 1200)

The reader is 0x734DF0. Each action starts with an id byte.

| Id | Reader | Content | Written by the shipped game |
| --- | --- | --- | --- |
| 0 | 0x7359F0 | owner (1 group, 2 object, 3 player, 4 GUI, 5 map), state index, 0, script fields, 1 | yes: all of 2.2 |
| 1-5, 10-12 | 0x7346D8 and others, see below | engine groups: formation, target, move, grid | no |
| 6 | 0x734BFC | walls of the engine | no |
| 7 | 0x7342F0 | unique id, direction, track point index, X, Z | no (groups only, 0x733230) |
| 8 | 0x7352B0 | **synchronise** an object, player, GUI: position, variables, run a state | **never**, but readable |
| 9 | 0x73503C | 24-bit seed, count; each: id, flags, tag, [target id], [position], [angle] | yes, writer 0x7333AC |

The readers of the group actions 1, 2, 3, 4, 5, 10, 11, 12 are 0x7346D8, 0x73486C, 0x734450, 0x734594, 0x734778,
0x734B68, 0x734B94, 0x734BC0. The scripts switch them off with `SetRecordGroupEnabled(false)` (lib/init.script:224).

### 2.2 Script packages (action 0)

| Package | Way | Fields | When | What the reader does if it does not fit |
| --- | --- | --- | --- | --- |
| ReadNew | C>H, H>C | b s s f f i i i | object created | other id: log only (readnew.inc:93-94) |
| ReadNewP | C>H, H>C | b s s f f f i i i i | ships, fields, balloon | as ReadNew |
| ReadConstruct | C>H, H>C | b i s f f b i i | building placed | host tests access and place; client: log only |
| ReadWall | C>H, H>C | b y y y i + lists | wall drawn | the ids are read and **not used** (readwall.inc:71) |
| ReadFree | H>C, also C | i i | object destroyed | unknown id: log |
| ReadFreeList | H>C | i i | many objects | unknown id: log |
| ReadProj | H>C | i i b f×3 i f×3 i i i f i i | each shot | other id: log only (readproj.inc:38-39) |
| ReadProjFree | H>C | i i | projectile removed | unknown id: log |
| ReadDeath | H>C | b i f i i i i | killed | unknown id: log |
| ReadMove | **C>H only** | f f b b i i i f f w y | move order | unknown units: log; **no owner test** (1.4) |
| ReadOrder | C>H and H>C | i i b b i f f i i | all other orders | unknown id: log |
| ReadStop, ReadStand, ReadSearch | C>H, H>C | i i; b i i; b i i | mode of units | unknown skipped or logged |
| ReadProduce | C>H, H>C | i i i b i i | production | unknown building: nothing |
| ReadUpgrade, ReadApply | C>H, H>C | b i b i i; i i i i | upgrades | unknown building: nothing |
| ReadRally, ReadGate | C>H, H>C | i b f f; b i i | rally point, gate | unknown: nothing |
| ReadLeave, ReadLeaveOrder | H>C, C>H | b i; b i i | leave a building or ship | unknown: nothing |
| ReadPlayer | H>C | i b | object changes owner (capture) | unknown: log |
| ReadSquadNew | C>H, H>C | b i s i i i b b i i i | squad made | unknown units silently left out (readsquadnew.inc:50) |
| ReadSquadListAction | C>H, H>C | b i b i i i i i | squad orders, disband | unknown squad: log |
| ReadTrade, ReadTradeResources | C>H, H>C | b y y i; b y y y i | market | – |
| ReadPeaceTime | H>C | b | end of peace time | – |
| ReadPackage | C>H, H>C | b s | text command: log, msg, progressthread (miscext2.script:3491) | – |
| ReadSyncUnitsParams | H>C | i i b i i | hit points of buildings, every 15 s at 64 frames per second on the host, once a minute at 15 (section 3.4) | unknown id: log |
| ReadSync | C>H, H>C | section 3.5 | **never started** | – |
| ReadRes (progress.inc) | H>C | y w y y y i | every > 0.1 s real time and at most once per round (4.2) | **deltas**, see 3.6 |
| ReadStats (progress.inc) | H>C | i ×10 | every > 20 s | absolute values |
| ReadLanSyncData (progress.inc) | H>C | w y y w… | every > 0.1 s and at most once per round (4.2) | unknown squad: **out of step**, see 3.7 |
| ReadScenario (progress.inc) | H>C | mixed | scenario events | – |
| ReadPause, ReadTimeSpeed, ReadSave, ReadPeacemode | C>H, H>C | section 2.4 | keys | – |

### 2.3 Session messages (kind 50, parser text; gui/menu.inc/onlaneventsession.inc)

| Message | Way | Content | Purpose |
| --- | --- | --- | --- |
| gc_LAN_GAME_SYNC_GAMETIME | H>C | t = time, s = speed | every 5 s, at speed change (doprogress.inc:1371) |
| gc_LAN_GAME_SYNC_REQUEST | C>H | cuid, nuid, envc | "I do not know this object" |
| gc_LAN_GAME_SYNC_DATA | H>C (one) | list of objects, list of removed trees and stones | the answer |
| gc_LAN_GAME_SYNC_ALIVE | C>H | a | sending code is commented out |
| gc_LAN_GAME_READY / ANSWER_READY | both | – | start of the game |
| gc_LAN_GAME_SURRENDER / _CONFIRM | C>H / H>C | id, ind | player gives up or has left |
| gc_LAN_GAME_SERVER_LEAVE, SESSION_RESULTS | H>C | results | end |
| gc_LAN_ADVISER_CLIENT_DATACHANGE | C>H | settings of the client's helper | the host runs the client's economy helper |
| gc_LAN_ROOM_SERVER_DATASYNC | H>C | room text | before the start |

The two sync messages go out as kind 443 to one member through the public server (`LanPublicServerSendSessionParser`,
0x5B61B8); the others are kind 50.

### 2.4 Keys: pause, speed, save, peace mode

- **Pause.** A client sends ReadPause; the host then *toggles* its own state and sends the result, the client sets the
  value (gui/menu.inc/readpause.inc, writepause.inc). Two players who press the key at the same moment cancel each
  other. Host and clients stop at different game times.
- **Speed.** Host sets it and sends speed and index; the client takes the value (readtimespeed.inc).
- **Save.** Everybody saves "autosave" at arrival (readsave.inc). The stop for saving is a frame above 1 s on many
  computers, see 4.2. The saved games are not equal, since each copy saves its own world.
- **Peace mode** of the editor works like the pause.

## 3. The game's own detection and repair

### 3.1 Overview

| Check | Trigger | Repairs | Limits |
| --- | --- | --- | --- |
| id after ReadNew, ReadNewP, ReadProj | each creation | nothing, log line | the wrong id stays |
| object count in packages | each creation, removal | nothing | mostly commented out |
| unknown id in action 9 (leInvalidSynch) | each such object, each time | asks for the missing objects | 3.3 |
| unknown id in Read… | each package | nothing, log line | – |
| hit points (ReadSyncUnitsParams) | every 15 s at 64 frames per second on the host, once a minute at 15 | hit points | **buildings only** |
| stop position (sync_stp) | host's unit stops | walks to the host's point | only if still moving |
| game time | every 5 s | speed ±12.5 % | 4.6 |
| resources, statistics, counters | 0.1 s / 20 s / 0.1 s, but at most once per round (4.2) | values | 3.6, 3.7 |
| room checksum | join | refuses or logs | script code only, 4.10 |
| WriteSync / ReadSync | **never** | – | dead and broken, 3.5 |

There is no checksum of the game state, no comparison of positions and no comparison of unit hit points. A difference
that does not lead to an unknown id is never seen by anybody. **Proven** (search over all scripts and the reader).

### 3.2 What an error in a package does

`0x734DF0` runs the actions of a package one after another. If one returns False, or an exception is raised, the
reader writes "Invalid action format" and **leaves the package**. Everything behind it is lost: the package of a host
tick holds all creations, removals and orders of that tick and the action 9 at its end. **Proven**, and seen on the
stand: 28 creations lost at once (11.4). The message is an assertion with a window (0x734F4F, 0x8CE250); the copy
stands still while the window is open. Not known from real games.

An action returns False when:

- a script package has an owner that does not exist (0x7359F0: no state machine found);
- a script reads more or fewer bytes than were written (the closing byte 1 is not found);
- action 8 names an unknown object.

Action 9 with an unknown id is handled well: its fields are skipped and event leInvalidSynch is raised (0x73503C).

### 3.3 The repair by request (leInvalidSynch)

Files: gui/menu.inc/onlaneventsession.inc and `_misc_WriteSyncClient`, `_misc_WriteSyncServer`, `_misc_ReadSyncClient`
in scripts/lib/miscext2.script:3955-4180. All **proven** from the text.

1. An action 9 names an id the client does not have.
2. The client sends {cuid = that id, nuid = its own next free id, envc = its number of trees and stones}.
3. The host answers with every object from nuid up to its own next id, with race, name, position, direction, tag,
   target, country, hit points, building progress. If the client has more trees than the host, the answer also lists
   the removed ones.
4. The client creates an object only if its next free id is exactly the wanted id (miscext2.script:4124).

Why this helps only in the simplest case:

- **It stops at the first gap.** Ids are never reused, and every shot uses one id on the host (section 4.4). Most ids
  in a battle belong to nothing. For such an id the host answers `bexists = false`, the client creates nothing, and
  its next free id does not move. All objects behind the gap are refused with "nextuid<>syncuid". **Proven.**
- After that the client asks again for each unknown object in each action 9. There is no limit on requests and no
  memory of an open request. Each answer lists all objects since the first gap, about 27 text fields each. So a client
  that is behind produces a **growing flood** in both directions. **Proven** (no such guard in the script); size to be
  measured.
- If the wanted id is *below* the client's next id (the object was removed on the client, or never made), the client
  only logs "deleted on client but exists on server". No repair.
- If the client's counter is *ahead*, the count is negative and the answer is empty.
- A client that is *behind* gets level again with the next creation it can take from an answer; only the ids in the
  middle stay wrong. A client that is *ahead* stays ahead. **Proven** (11.3).
- **The answer carries no tick and no number.** It goes straight out on the main thread, creations go through the queue
  of the send thread. So an answer can arrive before creations that were already on their way. The client then makes
  the same units twice and is ahead for good. **Proven** (11.3: 2 of 2 games).
- The answer goes to every client, also to those that did not ask. **Proven** (11.3).
- The target object is sent as a unique id but used as a handle (`SetGameObjectSTOHandleByHandle(hnd, sto)`). The
  engine's handle test 0x706090 catches the bad address and gives nil, so the unit simply gets no target.
- The Z part of the target position is read with the X function (stpz := …PositionX…). The unit gets a wrong target
  point.
- Trees and stones are never created, only removed. Only objects with unit data are repaired; not the squads, orders,
  units inside, producer queue.
- Request and answer use `LanPublicServerSendSessionParser`. It writes kind 443 (0x5B61B8), and the kinds 400..487 are
  only looked at when a public server is in use (0x5B77E4). So **a direct game without a public server has no repair
  at all**. **Proven.**

### 3.4 Hit points

- Host: each finished or unfinished building puts its id on a list every 15 of its own steps
  (units/building.inc/nothing.inc:483-488). Every 53 steps of the progress machine the list is sent
  (progress/progress.inc/nothing.inc:405-406, `_misc_SyncUnitsParams` miscext2.script:4303). With the worker thread
  (4.2) one step takes about 18 frames of the host. **Measured** with originals: 14.8 s between two packages at 64
  frames per second; from the step counter about 60 s at 15 frames and 220 s at 5. Without the worker thread: 0.83 s.
- Client: sets the hit points if the id is known (readsyncunitsparams.inc:12-33).
- **Units are never on this list.** Each client keeps its own estimate (section 4.7). The estimate cannot kill, so the
  error is invisible, until the client becomes the host (section 6).

### 3.5 WriteSync / ReadSync: dead code

The only start is inside a comment (gui/menu.inc/onlaneventsession.inc:505-512). It also could not work:

- the client's request has no leading Boolean (writesync.inc:98), but the reader reads one (readsync.inc:14);
- the loop looks up `uid` instead of `syncuid` (writesync.inc:26), Z is read with the X function (line 47);
- if the client already has the object, its fields are not skipped (readsync.inc:96), so the reader runs out of step.

But the **reader on the client** works if the fields are right and the object is really missing. A host that writes
the bytes itself could use it (section 8).

### 3.6 Resources (ReadRes)

`res`, `setres` and `lanres` hold inverted values (`not`). The host compares `setres` with the last sent `lanres`
(progress/progress.inc/writeres.inc:14-37): a change up to 127 is sent as one signed byte, a bigger one as the
absolute value. The client adds the byte to **its own** value (readres.inc:36-42). So:

- one lost ReadRes gives a **lasting** error in that resource until a change above 127 comes. **Proven.**
- The client changes no resources itself: `_unit_ApplyCostByID`, `_unit_ApplyUpgradeCostBySID` have a guard.
  **Proven** for these two; the trade path was read only on the surface.

### 3.7 Counters and squads (ReadLanSyncData)

For each changed squad the host writes id, Boolean and, if the Boolean is false, a word. The client reads Boolean and
word **only if it knows the squad** (readlansyncdata.inc:49-61). An unknown squad id therefore shifts all further
reads:

- the closing byte is wrong, the action fails, **the rest of the tick package is lost** (3.2);
- that rest can hold creations; then all later ids of the client are wrong (scenario S1).

An unknown squad arises when ReadSquadNew was lost. A client never removes a squad on its own: all callers of
`_misc_DisbandSquad` on a client are answers to a package of the host (**proven** from the scripts). So one lost
package can cause more lost packages, as long as such a squad has more than five units (`SetupSquads` sends only
those). This is the only reader of host actions whose length depends on what the client knows; the other readers take
the same bytes in any case, unless a script raises an exception (**proven** by reading all pairs; `ReadSync` also
depends on it, but is never used, 3.5). In ReadWall and ReadDeath the authors read unused fields on purpose, with the
note "prevent from assert", so they knew this error. **Proven** mechanism; with natural orders it was not seen in a
package of the host (11.4). It can hit an original client with an original host.

## 4. Sources of divergence

### 4.1 The camera

**The mechanism is proven in the machine code of the original, and measured: a unit in view moves every 17 to 31 ms, out
of view every 77 ms. In a battle of 160 men no effect on the error was found (DETERMINISM.md 5.8). Its weight on long
ways and in crowds is open (T4).**

A unit is moved in one of two ways:

- **In view:** the space partition walks the visible cells and progresses each object there **every frame** (0x828264,
  mode 2, tests the cell's visible flag +0x29; object routine 0x7C4BD4).
- **Out of view:** only the progress section of its player moves it, at the interval of its state machine and never
  more than N objects per player and frame (0x78DA14; object routine 0x7C4CC8).

Effects:

1. *Step size.* The out-of-view unit makes one step for the whole time since its last one. The scripts themselves plan
   for 0.2 s (war) to 0.6 s (peace) between two steps (progress/progress.inc/nothing.inc:453-466).
2. *Number of collision checks* per second differs (4.3), and with it the moment a stuck unit turns aside.
3. *Number of state machine steps*: at most one per progress call, so a crowded unit out of view thinks less often.

A fourth effect is built in but asleep: 0x7C4EEC stores the "out of view" flag in the track point (+0xFF) and 0x7D0CE0
tests it at 0x7D11B3: an out-of-view unit slides straight to its next point, a visible one moves along its facing.
This needs a movement preset (`TrackPointPreset`), and **all presets in the shipped animation lists are empty**. A mod
that fills them would switch it on.

So the host's and each client's camera, zoom, window shape and visible range change the way units walk. The same holds
between two original programs.

### 4.2 Frame time

- The simulation has **no fixed step**. The cadencer (0x50B090) gives the real frame time, limited only by a maximum
  of 1.0 second (0x710606). The game speed is multiplied in later (0x732040; 7, 10 or 14, where 10 is one game second
  per second). **Proven.**
- Walking (0x7D316C, 0x7D31F8) turns first and then moves, once per step. Long steps cut corners differently from
  short ones.
- State machines run at most once per progress call, however much time has passed (0x7C4BD4: the accumulator keeps
  only its fraction). A slow computer runs fewer unit steps per game second. **Proven.**
- Frames longer than 1 second: the rest of the time is **thrown away** (limit set at 0x710606, used in 0x50B090, which
  moves the origin time). That computer's game time falls behind the others. **Proven.** Examples: saving, loading,
  writing a huge log, dragging the window.
- The number of units handled per frame is calculated by each copy from its own frame rate
  (progress/progress.inc/nothing.inc:77-80, 450-506, 634-640).
- Player machines: with four or more logical processors they run through a worker thread that synchronises with the
  main thread with sleeps of 1 and 10 ms between (port/game/XProject.pas:750-760, port/game/XPlayer.pas
  `TXProgressPlayers`, loop at 0x791085); with fewer they run in the frame. The main thread serves about one player per
  frame, so one round of all machines takes about 18 frames: 3.6 rounds per second at 64 frames, 0.9 at 15. Without
  the thread there is one round per frame. **Measured** by switching (`SetUseProgressPlayersThread`; DETERMINISM.md 4).
  Path requests, resource packages and the building hit points of 3.4 wait for this round.

### 4.3 Collisions

- Contacts are tested when an object moves, in the order of the objects in the cell lists, pushing one another at once
  (port/game/XCollisionInertia.pas, 0x82C86C, 0x82C41C). The result depends on the order and on the number of steps.
- "Stuck" is counted in **checks, not in time** (0x82CF18: counter +0x84 against the limit +0x38, script value 7).
  After it the unit picks a side step. A fast computer decides earlier than a slow one.
- Small position differences decide whether two units touch; then the paths separate further. This amplifies every
  other difference, also a last-digit rounding.

### 4.4 Unique ids

- The id is the index in one list; a new object gets the end of the list (0x828554). The engine could reuse free
  places, but the scripts switch this off (`SetMapUseUniqNullIndex(false)`, lib/init.script:227; default True in
  0x822910). So **ids are never reused**, and removing objects in another order does no harm. **Proven.**
- Each copy counts for itself. The id in ReadNew is only compared, never applied. So one missed or one extra creation
  shifts **all later ids** of that client for the whole game.
- A shot also takes an id: `GetMapNextUniqId` + `GameObjectChangeUniqIdByHandle` (writeproj.inc:35-36,
  readproj.inc:32-33); 0x828694 lengthens the list. Child projectiles of an explosion get none. The id is given back
  never.
- Who else takes ids: units, buildings, trees and stones, the balloon. **Not:** decals, smoke, arrows, building
  previews. The preview the host builds to test ReadConstruct belongs to the "misc" player and leaves the state
  Initial before the id is made (units/building.inc/initial.inc:98-138). **Proven.** So visual objects do not disturb
  the ids.
- On the wire an id has 24 bits: 16.7 million. A very long battle with many shots stays far below.
- The host walks the whole list each tick (0x7333AC), clients too. With shots counted, the list only grows, so long
  battles make every tick slower. **Proven**; the cost is to be measured.

### 4.5 Random numbers

Every call in the scripts and in the engine is listed in [RANDOM.md](RANDOM.md).

| Generator | Seed | Shared | Used by |
| --- | --- | --- | --- |
| System.Random (script `random`) | clock at start; no script function sets it | **never** | unit timers, target search, head shot, search angles, sounds, effects |
| script `RandomExt` (0x60F64C, state 0x9048D4) | `SetRandomKey`, `SetRandomExtKey64` | **from a common key to the next one-sided draw** | map, shots, explosions, `uniqrnd` |
| animation (0x86DF8C.., seed 0x9052B4) | tick seed of action 9 + unique id, before each `OnTagStates` (0x7322F8..0x732307) | inside `OnTagStates` | animation only |
| map generator | map keys from the host | yes | map |
| player generator (FRandSeed, 0x78E… ) | System.Random | no | engine groups, unused |

An earlier version of this section took `RandomExt` and the animation generator for one. They are two: a script that
calls `RandomExt` in `OnTagStates` gets no common key from the engine, and animations do not disturb `RandomExt`.

`RandomExt` gets a common key:

- for the map and the starting units (common.inc/dogenerate.inc);
- at each shot and each explosion, from the number in the package (lib/weapon.script:1051,
  projectile.inc/doexplode.inc:12);
- in ReadDeath, for the slow-burning buildings.

Any script that uses `RandomExt` elsewhere gets different values, first of all `uniqrnd` at the birth of a unit
(unit.script:2726). Inside a block it still goes wrong when the **number of calls** differs. Example: in ReadDeath each
copy tests its own hit points before drawing (writedeath.inc:55, readdeath.inc:49). If one building differs, all
following buildings get other values.

The debris of a falling building is meant to be equal on all copies: `_unit_DoExplosion` sets the key from `uniqrnd` of
the building (unit.script:11453), but for buildings `uniqrnd` was one number on the host and another on both clients
(**measured**, 3 of 3). For units it is equal. Men killed by the debris are killed by the host: in two tries the same men
died on all three copies (**measured**).

**The map and the first units are equal.** Three matches with different maps, each on three copies (original host, port and
original as clients): all trees, stones and mines (3018, 1922 and 3336) had the same ids and places, 36,481 heights and the
passability of 36,481 cells were the same, and so were the places of the 72 first units and buildings (**measured**). Only the size of plants differs, also between two
originals. (An earlier version said that the first units start at slightly different places. The lines it named are in
a routine that nothing calls.)

### 4.6 Time

- Each copy has its own game time. The host sends its time every 5 s and at each speed change. The client compares and
  changes its speed by 1 + d/5, between 0.875 and 1.125, and does nothing below 0.125 s
  (onlaneventsession.inc:202-240). Only the first message sets the time itself.
- The trip time of the message is **not** taken into account, so a client is systematically late by it.
- If no time message comes for 6 s, the client goes back to the host's last speed (doprogress.inc:1440-1443).
- A client that is 1 s ahead needs at least 8 s to come back. If the host stalls or runs slower than 87.5 % of its
  announced speed, **the client runs ahead without limit**. This probably explains the open 1.9 s lead of NETWORK.md:
  that host was writing a 10 GB log at the time. **Inferred.**
- Orders are executed at arrival, not at a game time. Different game times therefore move every timer (reload,
  production progress, building death, field growth) against the orders.
- A pause takes effect when the package arrives. Between the host's pause and the client's lie the trip and the frame.

### 4.7 Damage

- Melee and immediate shots: the attack animation reaches its mark on each copy by itself;
  `OnAclAnimationReachedAttack` runs on clients as well and calls `_misc_DoDamage`
  (units/unit.inc/onaclanimationreachedattack.inc:9-60).
- The client's formula leaves out the **attacker's** squad bonus and the head shot; the target's shield bonus is used. It
  lowers hit points only if the unit survives (lib/miscext2.script:351-384, 501-505).
- Round damage of explosions: each copy lists the units near the explosion **by its own positions**, and stops after a
  certain number of hits, in list order (miscext2.script:562-603). Buildings near by are left out; a building is hurt
  only as the direct target.
- So hit points of units differ from the first fight on. Deaths come from the host only and stay right.

### 4.8 Paths

`TopologyGetPath` (0x7E0D8C) plans all waiting units of one step **together**:

- it sorts them by zones of target and present position; the first unit's visible part of the way decides how the
  following units are treated (port/game/XTopology.pas:2600-2800);
- if the target cell is blocked, the target is moved to the nearest free place, and in one case `Random` spreads it
  (XTopology.pas:2546-2580). This changes the unit's target position on **this copy only**.

The way depends on where the units stand *now* and on **which units wait in the same step**. A client that got two
host ticks in one frame plans them together; the host planned them apart. So the same order can give another way. The
sequence is **proven** in the script; the routine was read in the port's source, not instruction by instruction.

### 4.9 Order of lists

- Tags are processed in descending id order on all copies: equal as long as the ids are equal.
- Cell lists and the collided-objects lists follow the order of entering a cell: differs with the movement.
- No sorting by memory address was found in the scripts (only messages are sorted). Lists in scripts hold handles =
  memory addresses, but are searched, not sorted. **Proven** for `.Sort`; not checked for the whole engine.

### 4.10 Files, mods, options

- The room checksum covers the **script code only**: `StateMachineLibraryCodeMD5Checksum`, four characters of it
  (lib/init.script:159-162). The object files (speed, collision mask, interval), animations and the preset library are
  not covered. A changed `.prop` or a mod without scripts is accepted. **Proven.**
- Two programs with other object data decide other speeds and collision radii: permanent drift, no message.
- Graphics options change the frame rate and the visible area, and with that 4.1 and 4.2. No option was found that
  changes a rule directly.
- The season "random" is decided by the host before the start (eventcustomgame.inc:333-361). The owned additions of
  each player (`lastknowndlcs`) are only used on one's own copy if the season is still open: not in a normal room.

### 4.11 Computer players and helpers

Only the host runs them (`_misc_IsProcessAI`, lib/misc.script:2939). The results are normal orders. No divergence of
their own, but the state of the computer player exists on the host only (section 6). The helper of a human client runs
on the host too.

### 4.12 Floating point

- Both programs set the x87 to 64-bit mantissa and all exceptions masked (control word $133F; OpenGL start 0x4BDD10).
  **Measured in the running game:** the main thread has $127F in both programs, a 53-bit mantissa. A library changes it
  after the start (probably the graphics driver, inferred), and nothing sets it back. So two computers can calculate
  with different precision, with the original too.
- All exceptions are masked, so a calculation goes on with NaN and infinity. Delphi 7 and FPC compile comparisons
  differently for NaN: a branch can go the other way in the port. **Proven** (`KNOWLEDGE.md`).
- Positions are stored as Single, intermediate values are extended. Two *original* programs give equal results for
  equal input; the input (frame time) is never equal.
- Packed values: an X or Z in a package has 16 bits from -512 to 512, a step of 0.0156 (0x8FA518, 0x8FA51C). It is
  used only where format version > 0 or > 1 demands it.

### 4.13 Threads

Path planning runs in the main thread. The threads of the game are: sending (1.1), player machines (synchronised,
4.2), window controls and scripts. The thread class for paths (`TPathDataThread`) is only used through direct calls.
**Proven** for the port's source.

### 4.14 Long games

- The host keeps all packages for the replay in memory (FField0684). The scripts clear them and stop recording only
  after 15 minutes and above 2.5 GB (gui/menu.inc/doprogress.inc:202-217).
- The id list grows with each shot (4.4).
- Game time is a Double in the cadencer; script `Float` is Single: after some hours a Single has a step of about 1 ms.
  Harmless.

## 5. The port against the original

Grades: **proven**, **likely**, **to be measured**. "Same" means that the point was compared and no difference was
found.

### 5.1 Constants with the same name

- **Proven; the fix is made and comes with the work on the saves.** `EPSILON` means 1e-40 in OSWGeometry (0x8F4BD4)
  and 1e-5 in XMath (0x8F5CC4, private there). XTrackPoint, XCollisionInertia, XTerrain and XShadowMap use the name
  without a definition of their own and get 1e-40.
- **How the rest was checked.** The original reaches 0x8F5CC4 directly or through the pointer 0x8FC428. All code
  references were listed: 29 routines. Outside the four units they are in XGroup (0x7B3010, 0x7B3490, 0x7B5D74,
  0x7B7D4C, 0x7BEDC0; own constant, right), XPattern (0x755F30, right), XDecalSet (0x808580, right), XProject
  (0x7130A0, 0x714940, right), XMath itself, and XWallConstructor (0x745B10; the result is not used).
- 0x8F4BD4 is used by 15 routines of the original: geometry helpers, GUI, sound, actors, the cover and the selection
  brush.
- `EPSILON` is the **only** name with different values that is visible across units. `cPI`, `c2PI` and `cPIdiv180`
  also exist more than once, but with the same Single value.
- A second scan compared every float constant the original loads in a routine with the numbers in the port's routine,
  for the units of movement, collision, topology, map, terrain, groups, recorder, cadencer, players, behaviours and
  map generation. All remaining hits were products written in another form (2·Pi, 1/180 …). **No further wrong
  constant found.** The scan covers routines whose address stands in their head; it shows that a constant is missing,
  not that it is used in the wrong place.
- What the wrong value does: two units on nearly the same point are pushed apart along their tiny real distance
  instead of along X (0x82C320, 0x82C41C); turning and the end of a step are decided by exact equality (0x7D31F8,
  0x7D47A8). Results differ from the original for the same input.

### 5.2 Intermediate results rounded to Single

FPC must save a computed value to memory when a call follows before the value is used. It takes the type of the
expression: a sum or product of Single values only is saved as Single; as soon as an Extended or Double value takes
part, it is saved with 10 bytes. Delphi 7 always saves 10 bytes or changes the order.

This was checked in the **compiled** port (32-bit object files of a release build of 22 December) against the
original: every routine was searched for "store as Single, call, load again", and the numbers of both sides were
compared, for the units of movement, collision, topology, terrain, map generation, groups, paths, players, behaviours,
recorder, geometry and the script bindings. The hits were then read one by one, except those in groups, behaviours and
the camera's polygon test.

| Place | Address | Grade | Matters for |
| --- | --- | --- | --- |
| XCollisionInertia.pas:277 | 0x82C320 | proven (known case) | push distance of two units |
| XCollisionInertia, Sub_0082C5C4 | 0x82C5C4 | **proven, new** | when a unit ends its way around an obstacle |
| XMapGenerator, Sub_00726AE8 | 0x726AE8 | **proven, new** | smoothing of heights; castle part of the map generator |
| XGroup | 0x7B59F8, 0x7B63E4, 0x7B7264 | likely, not read | groups; the scripts do not use their movement |

- 0x82C5C4: the port rounds (own radius + other radius) · factor to Single before the comparison with the distance;
  the original holds it on the stack. The result changes only if both are equal to about seven digits.
- 0x726AE8: the port rounds each partial sum of five heights, the original only the end result. Heights can differ in
  the last digit. The routine is called by the castle generator and by the script function
  `MapGeneratorSmoothTerrain`; no shipped script calls the latter, and the random map script
  (common.inc/dogenerate.inc) has no castles.
- **Not affected**, although the source looks like it: XTrackPoint 0x7D31F8, 0x7D6348, 0x7D496C and XGameObject
  0x7C4BD4, 0x7C5594. The compiled code keeps the order of the original or saves 10 bytes.

The effect is one unit in the last digit of a Single. Alone it is far smaller than the effect of frame time. It
matters for comparing port and original with *equal* input, and collisions enlarge it.

### 5.3 The same on both sides

| Point | Compared |
| --- | --- |
| tick, order of packages, tag processing | 0x732078 with XRecordManager.pas:260-376 |
| state gate | 0x732414 |
| sending loop, two ways out | 0x5B41B8, 0x5BA3A4, 0x5BADFC |
| RandomExt | 0x86DF8C..0x86E054 |
| System.Random | port/compat/OC3Random.pas is the Delphi 7 generator; all units that call it use this unit |
| unique ids | 0x828554, 0x828694, 0x68B240 |
| progress in view and out of view | 0x828264, 0x7C4BD4, 0x7C4CC8, 0x7C4EEC |
| actions 7 and 8 | 0x7342F0, 0x7352B0 |
| handle test that survives a bad address | 0x706090 |
| control word $133F | OSWOpenGL.pas:7040 |
| longest frame 1.0 s | 0x710606 |

### 5.4 Suspects

| Suspect | Grade | Why |
| --- | --- | --- |
| other frame rate than the original on the same computer | to be measured | 4.1, 4.2: more or fewer steps |
| pace of `TXProgressPlayers` | to be measured | Synchronize and Sleep(1) work differently in FPC and Delphi 7 |
| text of floats in parser messages (time, positions of the repair) | to be measured | own routine D7FloatStr |
| number text with a comma as decimal sign | to be measured | depends on the locale; compare both programs |
| variables without a start value | not reviewed | FPC may give 0 where Delphi 7 leaves rubbish |

### 5.5 A weakness of the original that a port host can avoid

The host sends its creations, counters, orders and tags in one package per tick. Splitting it is allowed (section 8,
idea A).

## 6. Host change, reconnect, leaving, different speed

### 6.1 How a host change works

Only with a public server. It names a new host (kind 430, event leSessionRecreate) and tells the others to join again
(leSessionRejoin). gui/menu.inc/onlaneventsession.inc:514-604.

- New host: old host's player is marked as left and lost, pause, `_misc_RepairSession(True, True, True, True)`,
  `LanRecreateGame`.
- Others: pause, first-time flag of the time message cleared, `_misc_RepairSession(True, True, True, False)`, join.
- When all are ready the game goes on (doprogress.inc:1290-1362). Waiting is cut off after 20 s, or 40 to 50 s.

### 6.2 What is wrong with it

**No state is compared or sent.** The new host simply goes on with its own world. **Proven**: no message of the change
carries objects. Consequences:

1. The new host's *estimates become the truth*: unit positions, unit hit points, trees and fields (their amounts are
   counted on the host only), building progress, reload times. All other clients keep their own estimates.
2. State that only the old host had is lost: computer players start with empty data (`aiData.Reset`), fractions of the
   economy, capture timers, search grids, upgrades in work keep only what the client had counted itself.
3. `_misc_RepairSession` clears the order lists of **every** unit on every copy and gives new orders from tag and
   target object (miscext2.script:4407-4742). Patrols, queues and guards are gone. Because positions differ, the
   copies can choose differently when they look for a resource nearby. Whether these local orders on a non-host are
   also sent is **open**.
4. If the old host fell out in the middle of sending, one client may have a package the other never got. Then their id
   counters differ **from the first moment**, and the new host's next creation has a wrong id on one of them.
   **Inferred**; with a public server the server's own order may prevent it.
5. Resources are sent as differences to the last sent value (3.6). If client A got one ReadRes more than client B, B
   stays wrong.
6. The first time message sets the clients' time (6.1), so the times are right again.

### 6.3 Reconnect

A single client that loses its connection cannot come back into the running game with its old state: the shipped
scripts have the code of a "reconnect manager" switched off (doprogress.inc:1739, a comment), and
lib/miscext3.script:90-240 only rebuilds a session as a host change does. There is **no transfer of a whole game
state** to a client anywhere. **Proven** for the scripts.

### 6.4 A player leaves

The event reaches every client by itself (leShellClientDisconnected); each marks the player as lost, with its **own**
game time. The host also sends SURRENDER_CONFIRM. The units of the player stay or are handled by the host. The order
of this event against the game packages is not fixed (1.1). Little danger for the state, since the clients decide
nothing from it.

### 6.5 Computers of different speed

- Slow client: longer steps, other paths, other collisions; it still gets all decisions. Its received list never
  grows, because it takes everything each frame.
- Slow host: lowers the game speed for all, down to 5, half of the normal 10
  (progress/progress.inc/nothing.inc:508-626). This is the only protection.
- Host with short stalls above 1 s: loses game time each time (4.2); the clients run ahead and must be slowed down by
  12.5 %.
- Client with stalls: falls behind and needs eight times the lost time to catch up.
- A client whose connection is full makes the host's send loop spin (1.1): the sending thread blocks for **all**
  clients, because one thread serves all sockets. **Inferred** from the loop.

## 7. How a client leaves the host's state for good

**S1. A lost creation.** Most dangerous.
1. A host tick package holds a ReadLanSyncData with a squad the client does not know, or any other action that fails.
2. The client drops the rest of the package (3.2), and with it one ReadNew or ReadProj.
3. The client's id counter is now one behind. Every later creation gets a wrong id.
4. Action 9 for id X now moves *another object* on the client, without any test of type or owner.
5. The newest object of the host is unknown to the client; leInvalidSynch starts the repair. The answer creates the
   objects at the end of the list, if there is no gap. The shifted middle stays shifted for ever. The counter itself
   gets level again, or goes ahead when the answer overtakes creations (11.3).

**S2. The endless request.** As S1 in a battle: the first id the client lacks was a shot. The answer says "does not
exist", the client creates nothing and asks again at each action 9, for each unknown unit. Both computers get slower.
The client's army is frozen or missing.

**S3. A resource off by a little.** One ReadRes is lost with a package. The client shows a wrong amount until a change
above 127. The player tries to buy; the host refuses. Not dangerous for the rest.

**S4. The stopped unit.** A unit stops on the client before the host's order arrives, or its path was blocked there.
The correction `sync_stp` works only while the unit still walks (units/unit.inc/ontagstates.inc:631-666). It stays at
the wrong place until its next order, perhaps to the end of the game. It then fights from there on the client's
screen. The correction itself can name a wrong place: the attack script puts the enemy's place over that of the stopped
unit, and the client's unit runs to the enemy. In a large battle this is the largest cause of distances beyond 4 units
(DETERMINISM.md 5.18).

**S5. The running client.** The host stalls again and again (large battle, saving). The client is several seconds
ahead. Timers and animations of the client run earlier than the orders: a unit reaches a mine before the order to go
in, a building burns down before its time. The scripts know this and carry a workaround (`bHideRequested`,
ontagstates.inc:853-859).

**S6. A new host with another world.** Section 6.2. All estimates of one client become law; the others stay with
theirs.

**S7. Different data files.** Another speed or mask in a `.prop` file, not covered by the checksum. Everything drifts,
all ids stay equal, nobody notices.

**S8. A damaged stream.** A message of the main thread lands inside a half-sent package (1.1). The client reads
rubbish as a header. No way back; the connection is as good as dead.

**S9. A unit inside a building.** `visual_hide` needs the target object on the client. If it is missing, the unit is
hidden but not on the building's list. When the host lets the units out, the client leaves one hidden.

## 8. What a port host could do within the existing protocol

### 8.1 What an original client accepts at any time

All of it is executed on arrival, without a question about order or sender. Sizes: one package has a 14-byte header.

| Means | Restores | Size per object | Limits and dangers |
| --- | --- | --- | --- |
| action 9 | tag, target object, target position, angle | 8 to 19 bytes | `execute_move` in the tag starts a new path |
| action 8, kind 2 | **position**, variables; runs a state | 10 bytes | step 0.0156; unknown id ends the package |
| action 7 | position, direction, index of the way point | 13 bytes | same; also touches the way |
| ReadSyncUnitsParams | hit points of **any** unit | 9 bytes | none found; sets the value only |
| ReadRes, absolute form | resources | few bytes | none; repeatable |
| ReadStats | statistics | 40 bytes per player | none; repeatable |
| ReadNew, ReadProj | next id used, object created | about 40 bytes | **not** repeatable: each one takes an id |
| ReadFree, ReadFreeList | removes an object | 4 bytes and up | unknown id is only logged |
| ReadPlayer | owner | 5 bytes | the same owner again looks neutral (inferred) |
| ReadSync, sync answer | missing objects | 100 bytes and up | only at the right next id, 3.3, 3.5 |
| time message | speed, not time | 40 bytes | ±12.5 % |

**Never send twice:** ReadNew, ReadNewP, ReadProj, ReadProduce, ReadUpgrade, ReadTrade, ReadSquadNew, resource
differences.

The byte formats of actions 7, 8, 9 are proven in the readers of the original. That an original client *behaves* well
with actions 7 and 8 in a real game is **open**, since no shipped game ever sends them (test T6).

### 8.2 A free look into the original client (important)

An action 9 with an id that cannot exist (for example 0xFFFFFF) makes the client answer. The chain is **proven** from
code:

1. 0x828528 returns nil for an id at or above the list's length;
2. the reader skips the fields correctly and raises leInvalidSynch (0x73503C, 0x76D5A8);
3. the script sends {cuid = 0xFFFFFF, nuid = **its next free id**, envc = **its number of trees and stones**} to the
   host (onlaneventsession.inc:500-504, miscext2.script:3955).

So a port host can ask an original client at any moment: "have you executed everything up to here, and is your id
counter right?" The host notes its own counter when it writes the probe and compares it with the answer. This is a
test for the worst kind of error (S1) with some 30 bytes, once every few seconds. A package with one receiver id can
ask one client alone; whether the public server honours the receiver id is open. Side effect: one line in the client's
error log. Limit: the answer travels as kind 443,
so it needs the public server path (3.3). Not tried in practice: test T5.

The port host must take these answers out before the script sees them, or let the script answer: with equal counters
the answer is an empty list.

A second, passive sign: a client orders units that do not belong to its player. A healthy client cannot do that.

### 8.3 Ideas, ranked by benefit against risk

**A. Do not lose packages through the reader (first).** Send what can fail as the *last* action of a package, or in a
package of its own: ReadLanSyncData with squads, action 8. The client executes all packages it has in the same tick.
One rule: action 9 must stay in one package with the creations before it, and the risky package goes *after* it,
because the client runs `OnTagStates` after each package with the seed of the last action 9. Cost: 14 bytes per split.
Risk: very small. It removes S1, S2 and S3 at their known root. Also: leave out a squad from ReadLanSyncData as long
as its ReadSquadNew went out in the same tick.

**B. Ask for the id counter (8.2).** Benefit: the host knows when a client is lost. Risk: small. Without B nobody
knows whether any repair is needed.

**C. Hit points of units.** Add damaged units to the ReadSyncUnitsParams package, a slice per second. 500 units in 5 s
are about 0.9 kB/s for each client. Risk: small. The client never lets a unit die by its own estimate; the value is
only taken. Benefit: right health bars, and a much better new host (S6). Do not send dead units, nor a value ≤ 0.

**D. Position of standing units.** For a unit that has stood for a second or more, send action 8 with position once,
and again in a slow round. 1000 units in 10 s are 1 kB/s. Repairs S4. Dangers: a visible jump (send only after a
doubt, or often enough that it stays small); units inside buildings, in transports, dying, or in the state birth must
be left out; the height is set to ground + 3.25 and settles by itself (inferred); an unknown id ends the package, so
use A. Moving units: do not correct at first. Their way is planned from the present position; a jump can cross a wall.

**E. Repeat action 9 for standing units** (tag, target, target position, without `execute` bits). Repairs a wrong tag
after a lost event. Risk: middle: `OnTagStates` runs again and can restart an animation. Only on a sign of trouble.

**F. Avoid the stall of the host.** Let the host's own time not jump back against the clients: after a frame longer
than 1 s, send the time message at once and lower the announced speed for a moment. No new message is needed. Simplest
form: send the time message every second instead of every five; the client's formula assumes 5 s, a more frequent
message only corrects sooner (inferred from onlaneventsession.inc:216-233). Risk: small. Repairs S5. Traffic: some 50
bytes/s.

**G. Send all messages through one queue.** Then a parser message can neither overtake nor cut a game package (S8).
Changes only the port's sender, not the protocol. Risk: small; also useful for a port client. The wait on a full
socket needs a pause and its own queue per client, so that one slow client does not hold up all.

**H. Answer the repair request well.** The port host may take the request out of the script's hands:
   1. one answer at a time per client, further requests are ignored while one is open;
   2. walk through all ids from nuid to the host's next id *in order*: ReadNew for living objects, and for gaps a
      cheap object (ReadNew and at once ReadFree, or ReadProj and ReadProjFree) so that the client's counter moves on;
   3. then position, tag, target, hit points, squads. Send to that client only. During this time its other creations
      must wait in the same order. Risk: middle, much work; the number of ids can be tens of thousands after a long
      battle. Benefit: heals a client whose counter is **behind** and whose earlier ids are right.

**I. Client with a shifted middle, or a counter that is ahead.** Ids cannot be renamed from outside. A possible way:
remove the wrong objects on this client, let the host burn ids until its counter equals the client's, and create the
objects anew *for all* with new ids. Very invasive. Better: tell the players early and clearly, and prevent it by A.

**J. ReadRes in absolute form every few seconds.** Few bytes, no risk, repairs S3. The value is chosen by the writer's
flag bit (3.6).

**K. Host change.** A port host cannot leave a snapshot behind for an original. But C, D and J make all copies nearly
equal *before* the change. That is the best preparation.

**L. Hold back an answer that would come too early.** The request names the client's next free id (nuid). A port host
can keep its own counter of each tick for some seconds. If nuid is a value the counter had a short time ago, the client
is only late: answer with an empty list, or wait until the creations up to the present id are out, and send the answer
through the same queue (G). **Proven**: the request holds nuid, the answer has no tick, and it can overtake creations.
**Inferred**: that this test tells a late client from one with a real loss; both look the same until the packages on
the way have arrived.

**M. A guard for a port host against a short order.** When an action of a client cannot be read: no window, no stop of
the game; drop the rest of that package, write one line to the log with owner, state name, length and read position,
and go on. Before an order is carried out, test every unit id: it must exist and belong to the sender. The rest of a
bad package must not be searched for another start.

**N. A guard for a port client against its own short order.** WriteMove announces the size of the group but writes only
the units that have a place in the grid (writemove.inc:74, 79-138). The scripts must stay, so the port's recorder can
correct the number when the action is closed: count of units = number of triples really written. An original host then
reads the order without an error.

**O. A port client reads on after an unknown squad.** In ReadLanSyncData the length of each entry is known (id, Boolean,
word if the Boolean is false), so the engine can skip the entry of an unknown squad. This stops the chain of 3.7.

**P. Units inside a wall (port only).** When a unit stands in a blocked cell, test the line from its place to the
present target point too, not only from the next point on (0x7D6A2A, the branch at 0x7D6DCE), or push the unit back to
the side it came from. A port host then sends no unit through a wall by its own simulation. An original client still
can; its unit comes back to the right place at the end of the way, or with D. Risk: middle, a unit must not get stuck
for good.

**Q. Tell the player why a unit waits (port only).** A mark for a unit whose order is held up by a retreat or an attack
(11.7). Changes no rule and no package. Risk: very small. The rule itself must stay, or port and original would differ.

Advice for the first step: **A, B, J, G, F**, then C, then D after the test T6. E, H and I only if measurements show
the need.

### 8.4 Only between port and port

The room text or the client's version cannot carry a mark without care (an original compares them), but a mark is
possible as an unknown parser id: an original logs "unknown ID" and goes on (onlaneventsession.inc:271-272).
**Proven** for kind 50 messages.

- A checksum per second over (id, type, owner, hit points, rounded position), answered by the client: exact finding of
  the error.
- ReadNew with the id really applied: ends the shift for ever.
- A full snapshot at a host change and for a late return.
- Orders with an execution time a little in the future; a small buffer against jitter.
- A walk step that does not depend on camera and frame rate (4.1, 4.2). Between port and port it makes equal worlds
  possible; with an original in the game it gives nothing for that client. It changes the behaviour of the game a
  little, so it needs a decision.
- Independent of the protocol: the port as a *client* can keep reading after an error in one action if it knows the
  length, apply the host's id, read the word after an unknown squad (scripts must stay, so the port would do it in the
  engine), and ask for repair with a limit.

### 8.5 Dangers in general

- The original client shares its scripts with everybody; only what is in them can run. Every idea must be tried with
  an original client, not only with a port client.
- Everything written through the recorder also goes into the replay (0x732078, FField0684). Repair packages for one
  client must not be recorded, or the replay gets objects twice.
- A new host that is an original does none of this. The protection ends with the port host.

### 8.6 What was built, and what it does in a large battle (2026-12-23)

The protections are in `port/compat/OC3SyncGuard.pas`; every one has a switch (`DIFFERENCES.md`). Built from the ideas
above: A = `SplitRiskyActions`, C = `SendUnitHealth` and `SendBuildingHealth`, D = `WalkToHostPlace` (walks, no jump),
F = `SendTimeOften`, G = `SingleSendQueue`, J = `SendExactResources`, M = `SkipBadClientOrder`, N = `FixOrderSize`. New:
`RepeatDeaths`, `FillAfterDeaths`, `SkipUnknownSquads`, `SkipDeadTarget`, `SkipDeadOfficer`, `StopEndlessRay`, and for
a port as client `KeepHostTarget`.

One against one, 2000 units on each side, 180 s of battle, two original clients, originals or the port as host. "Away" is
more than 4 units of length (8 cells) from the host's place. Means; the same measure of single matches is up to a half
apart, so small differences mean nothing.

| Measure | originals only (4) | port, all off (3) | port, all on (3) |
| --- | --- | --- | --- |
| units away, % | 3.29 | 3.39 | 2.66 |
| units with other hit points, % | 13.3 | 12.7 | 3.5 |
| host packages, kB/s | 48.5 | 49.0 | 49.7 |
| replay, MB | - | 9.60 | 9.67 |

With one client behind a slow or a bad line, seen by the client on the good line (3 pairs, a later version):

| Measure | all off | all on |
| --- | --- | --- |
| town hall, difference in hit points that lasts longer than 5 s | 770 | 50 |
| units with other hit points, % | 12.2 | 3.7 |
| units away, stalls left out, % | 3.16 | 3.25 |
| units away after the battle | 41 | 53 |
| host packages, kB/s | 48.9 | 53.6 |

The set that is proposed as the default: `SkipBadClientOrder`, `FixOrderSize`, `SkipUnknownSquads`, `SplitRiskyActions`,
`FillAfterDeaths`, `SendUnitHealth`, `SendBuildingHealth`, `RepeatDeaths`. Port as host, good line, matches with the same
seed with and without it. 1x1: 2000 units a side, two original clients. 2x2: four players with 1000 units each, two port
clients and one original (an earlier build with all protections of that time on).

| Measure | 1x1 off (3) | 1x1 set (3) | 2x2 off (2) | 2x2 on (2) |
| --- | --- | --- | --- | --- |
| units with other hit points, % | 12.6 | 3.8 | 15.5 | 5.0 |
| the same after the battle, % | 21.5 | 0.2 | 26.5 | 0.7 |
| town hall, difference that lasts longer than 5 s | 620 | 45 | 278 | 7 |
| units away, % | 3.00 | 2.97 | 1.45 | 1.32 |
| units away after the battle | 40 | 39 | 27 | 17 |
| host packages, kB/s | 49.0 | 50.8 | 60.0 | 62.7 |
| replay, MB | 9.5 | 9.9 | 11.7 | 12.3 |

The set repairs hit points. It does **not** repair places: in one of the three 1x1 pairs more units were away with it.

- **A port host with everything off is as good and as bad as an original host.**
- **Hit points and deaths can be repaired, places of moving units hardly.** Three of four units that are away walk on
  another way than on the host, most of them to the same goal, and are back after about 10 s. Sending the host's way for
  them (tried, taken out again) cost 4 to 5 % more bytes and gained nothing that could be measured.
- **An original client can lose the rest of a package through an exception of its own** (`OnException:
  ActionExecutePackage` in its log, no window), seen in two matches with a bad line, not in their repetition. In one of
  them 29 deaths arrived 4.3 s late, just the time of `RepeatDeaths`. The cause is a dead officer in a new squad
  (11.4, case 4); `SkipDeadOfficer` on the host prevents it.
- Repeating the host's target does not help: the client writes its own one back when an attack ends (DETERMINISM.md 5.12).

## 9. Test plan for the stand (tools/port/net.py)

Compare for each copy, by id: type, owner, tag, target, target position, position, hit points; the next free id; the
game time; the NET ERROR lines of the log. In order of value.

| No | Experiment | Answers |
| --- | --- | --- |
| T1 (done, 11.2) | Battle of 2 × 200 shooting units, 10 min, originals only | do ids stay equal? how far do hit points drift? |
| T2 | T1 with port host and original client, and the reverse | is the port worse than the original? |
| T3 (done, 11.4) | T1 with much making and breaking of squads; count "Invalid action format" | does 3.7 happen in practice? |
| T4 | Two equal copies, camera on the army and away from it | weight of the camera (4.1) |
| T5 | Host sends the probe of 8.2 to an original client | does the answer come? is it right? |
| T6 | Host sends action 8 for a standing, a walking and a hidden unit | does an original accept it? jump, height, way |
| T7 | Limit of 15 and 60 frames per second on one client | weight of the frame time (4.2) |
| T8 (done, 11.3) | Remove one object on a client by hand; with and without a shot before it | the repair, the gap, the flood (3.3) |
| T9 | Slow line (for example 5 kB/s) with chat and time messages in battle | S8, blocked send loop (1.1, 6.5) |
| T10 | Hold the host for 3 s, several times | S5; expected lead 2 s, recovery 16 s |
| T11 | Host leaves in the middle of a battle | S6; next id of all, positions, hit points before and after |
| T12 | Hit points of units through ReadSyncUnitsParams to an original | idea C |
| T13 | 60 minutes with constant firing | list length, tick time, memory (4.14) |
| T14 | One client with 3, one with 8 logical processors (read by CPUID, so affinity will not do) | 4.2 |
| T15 | Repeat the search of 5.2 after each larger change of the port | new roundings; no game needed |
| T16 | Same map, same orders, fixed frame time, one copy each of port and original | the pure calculation difference |

T1, T3 and T8 can be done with the present stand if the script side can give orders and remove an object. T5, T6 and
T12 need a port host with a small test switch.

Numbers to write down: share of objects with distance above 1, 4 and 16; largest distance; share of different tags;
sum of the hit point differences; first moment of a different next id; bytes per second for each client.

## 10. Open questions

1. What makes the *first* host package fail on a client? With natural orders it was never seen (11.4, 11.6). The
   misaligned ReadLanSyncData (3.7) needs an earlier loss.
2. How much of the drift comes from the camera, how much from the frame rate? (T4, T7)
3. Do actions 7 and 8 work on an original client during a battle? (T6)
4. The new way of a unit after `_misc_RepairSession`: is anything of it sent by a copy that is not the host?
5. Does the public server keep one order for all clients at the moment the host is lost? (T11)
6. The group routines marked "not read" in 5.2, and behaviours and the polygon test of the camera: is there a rounding
   that matters? (T15)
7. Which library changes the x87 precision (4.12), and is it the same on every computer?
8. Variables without a start value: neither the port nor the scripts were searched for them in full.
9. Text form of floating point values in parser messages between port and original, also with a comma locale.
10. The trade and gate packages, the balloon, ships and the scenario events were read less deeply than the rest.
11. The two quick play rooms set the owned additions from the *local* profile (doprogressquickplay1x1.inc:914,
    doprogressquickplay2x2.inc:1105). Whether this can change the season on one copy was not followed to the end.

## 11. Experiments with the original (2026-12-22)

### 11.1 Method

Three copies of cossacks_gog.exe on one computer, one host and two clients, through a local server. All units are read
from the memory of the copies and compared by unique id (`tools/port/desync.py`); this takes some 100 ms and changes
nothing. Orders and creations go through the game's own scripts. Game speed 1.4, frames of 13.3 ms where nothing else
is said. A quiet control run showed no difference. **The line is perfect here**: no delay, no loss, no slow computer. So
a zero below means "not without a disturbance", not "never".

### 11.2 T1: ids and drift in a battle

Two runs of 11 min with 2300 to 3700 units. Run 1: infantry and cavalry. Run 2: cannon, howitzers, archers and
grenadiers (13,752 shots with an id), client 1 at 47 to 62 ms per frame.

- **No id was lost.** 34,900 and 33,800 ids used; requests, answers, double units, shifts, unreadable actions: 0.
- **Units do stand elsewhere, all the time** (**proven**):

| | median distance | above 1 | above 4 | above 16 | different hit points |
|---|---|---|---|---|---|
| run 1 | 0.4 | 21 % | 10 % | 0.1 % | 7 % |
| run 2 | 0.7 | 34 to 36 % | 14 % | 0.27 % | 26 % |

- A difference above 4 lasts 7 to 9 s (median), 26 to 30 s (90 %), at most 253 s. Most heal.
- What the two units do at that moment, above 4: the host's unit stands and the client's still walks 41 to 49 %, both
  walk 40 to 47 %, both stand 9 to 12 %, the client's stands and the host's walks 1 to 2 %.
- Both standing apart: 3,700 to 5,500 cases per run and client, median 4 to 5 s, 90 % within 10 to 11 s, longest 40 s.
  In 79 to 93 % it ends because the client's unit walks again. This is scenario S4; it is short because units in battle
  soon get a new target. Outside a battle it can last until the next order (**inferred**).

### 11.3 T8: the built-in repair

- A unit removed on the client: never repaired.
- A missed creation without a gap behind it: repaired within 0.5 s.
- With a gap (a shot): the repair stops there. The next normal creation closes the gap for the counter; the units in
  the middle stay wrong.
- Counter ahead: never repaired.
- Steady creations and orders during a repair: the answer overtook creations, units were made twice and the client was
  ahead for good, in 2 of 2 games (after 8.5 s and 31 s).

### 11.4 T3: squads made, filled, formed and dissolved in battle

| Orders | Runs | Orders and squad actions | Unreadable actions |
|---|---|---|---|
| as the interface gives them (selection, stretch brush, one squad button at a time) | 1 of 11 min | 1,047 orders, 582 to squads; 224 made, 120 filled, 54 formations, 67 dissolved | **0**; 0 requests, 0 shifts |
| all squads of a player changed in one script call | 9 of 0.6 to 4 min | not counted | in 3 of 9 runs; an exception in a fourth |

(Frames 13.3 ms in the first four runs, 2 ms in the fifth, 15 to 30 ms in the others.)

**Case 1: a client's order that is too short.**

- *Possible in natural play:* yes, **proven** on the stand with one button and one order at a time (below).
- *How often:* 1 window in 6 natural runs, in about 170 presses of "fill" (120 in the first run, 49 in the runs of
  11.7, a few in the run with the window).
- *Seen by real players:* **not known**; no report of it.

It needs a loss in the same moment as a fill, so it is no explanation for frequent desyncs.

- Cause (**proven**, made on purpose, 1 of 1): a member of a squad dies in the same host tick in which the squad is
  filled. The client carries out the fill first and the death (action 9) at the end of the package, so it has one unit
  more than places; the last one has no place in the grid until the next change of formation. Each move order of this
  client to this squad then announces one unit more than it writes.
- The order path makes no difference: a click and the script order both end in WriteMove.

| | made on purpose | first time seen |
|---|---|---|
| copy that gave the order | client 1 | not recorded |
| time | game time 1636 | about 37 s after the start of the run; the host stopped at game time 54.2 |
| squad | client 17 units, 16 in the grid; host 17 and 17 (before the order) | not recorded |
| units announced / written | 15 / 14 | not recorded |
| frebuild | not recorded (False for squads, but for the first group of an order) | not recorded |
| length of the package | 851 bytes instead of 863 | not recorded |
| what the host read from the rest | the last 4 bytes (squad, player, closing byte) as id 0x01010103: no such unit | "ReadMove hnd=0" in the log |
| log of the client | `WriteMove : checkcount<>GetGroupCountGameObjectsByHandle(grhnd)` | the same, once and twice |
| log of the host | `ReadMove hnd=0` | `ReadMove hnd=0`, `WriteMove:psquad=nil` |
| window | "ASSERT", "Invalid action format", "Debug It?", "Cancel to disable assertion"; Yes, Cancel, Ignore | the same |
| after Ignore | ids equal, clients 7.4 s ahead, median distance 0.15 to 0.6 | ids equal, clients 403 s ahead for good; units came back within 10 to 20 s |

It came a third time without being forced (second way of ordering, game time about 77): squad 25 announced 19 units and
wrote 18. The host stopped at byte 6242 of 7091 and **dropped the next three move orders of the same package**: squads
30, 10 and 19 with 65 units. So one short order makes other squads of that player ignore an order too.

**The fourth time came from natural orders** (game time about 270, 1,760 units). Client 1 pressed "fill" once, for squad
7. Its next move order, 3.5 s later, was for 61 single units and squad 7; for the squad it announced 36 units and wrote
35. Both clients had squad 7 with 36 units and 35 places in the grid; the host's list was not read. The order was the
last action of the package, so nothing else was lost. The orders came from a script that calls the button and order
functions of the game, faster than a person would.

**The host stands still while its window is open, the clients play on.** Here nobody answered for about 6 minutes: the
host stopped at 272 s of game time, the clients reached 685 s. After Ignore the ids were equal, but the host stayed
about 408 s behind. 858 of 1862 units were more than 4 apart at first, 411 of 1603 after about 30 s of the host's time.

With one missing unit the host cannot hit another unit by accident. With more missing units it reads places as ids;
that this could give an order to a wrong unit is **inferred**, not seen.

**Case 2: a client gives up a package of the host.** Seen once (second way of ordering, 700 units per player, after
82 s), on both clients in the same package:

1. The rest of the package was dropped, with 28 creations (ids 9547 to 9574).
2. The next creations got wrong ids: "created invalid uid: coming(9575) != current(9547)".
3. One request per client; the answers brought the counters level; 21 to 25 units kept another type or owner.
4. Later packages failed too, because squads were missing (3.7); 15 windows in all.
5. Both clients ended with an access violation (read of address 0) about a minute later. In the log before it: a unit
   with the index of a squad that does not exist (`TSquadList.Get : index = 24 pointer=nil`).

This is the whole chain from one unreadable action to "other units come out of the buildings" (**proven** from step 1
on). **Open:** which action failed first; the package was not recorded, and five more runs did not repeat it.

**Case 3: a script exception while a client reads a host package.** Seen once (second way of ordering, frames of 2 ms,
after about 105 s). Client 2 had dissolved one of its squads and filled another in one script call. While it read the
host's answer, its log got "OnException: ActionExecutePackage". There is **no window** in this case, only the log line.
Client 1 read the same package without an error. No creation was in the rest of the package, the ids stayed equal. Four
more runs with script diagnostics did not repeat it; the script line is **not recorded**, the cause **open**.

One idea was tested and is wrong: the button "fill" puts the selected squad into `gSelectedSquads` a second time
(`_control_SelectOnlySquad` does not empty that list; **proven**), and removing takes out only one entry. But dissolving
the squad, its losses and the death of all its units start a new selection, and that empties the list. 5 cases: no freed
squad left in the list, no exception.

**Case 4: a squad with a dead officer.** The button that makes a squad sends the id of the officer. The host looks for
the men around the officer (`_unit_MakeSquadList`) and leaves out dead men, but does not ask whether the officer is
alive. When the officer dies while the order is on its way, the new squad holds a dead unit, on the host and on every
client (**proven**). The script of a death takes a unit out of its squad once; that is over, so this one stays in the
list. The object is destroyed when the body goes, after about 46 s of game time. Then the squad holds the handle of a
freed object, and what a script reads there depends on what the memory holds by then:

- *Another object:* "_unit_GetTObj try to get wrong baseid" in the log, nothing else.
- *Nothing usable:* an exception. In a script that a package runs, that is `OnException: ActionExecutePackage`: the
  rest of this package is lost, on the host the rest of the client's package too. In the interface it is
  `OnException: ProgressGUI`, again and again, without a click: the player who made the squad has it selected
  (`_control_SelectOnlySquad`), and the interface reads the members of the selection. The tick is tried once more and
  gets through, so orders still go out; the interface runs at half its rate.

Signs in the log, in this order: `_unit_AddOrder : bdead unit try to add order` with `squad=` 0 or more (a unit that
died in the usual way has -1), always the same handle, on all copies; about 46 s of game time later one of the lines
above. Two of 41 matches had it, both with a client behind a bad line; clients asked for 468 squads in all of them.

One player's officer killed on the host 1 s before the order arrives (forced; two copies, the client an original):

| Host | Officer dies | Squad on both copies | Body gone, 6 s without a click: `ProgressGUI` on the client | Next order for the squad: `ActionExecutePackage`, host / client |
| --- | --- | --- | --- | --- |
| original | after the squad was made (control) | 16 living | 0 | 0 / 0 |
| original | before the order arrives | 17 with the dead officer | 443 | 1 / 1 |
| port, `SkipDeadOfficer` off | before the order arrives | 17 with the dead officer | 510 | 0 / 1 |
| port, `SkipDeadOfficer` on | before the order arrives | none made | 0 | 0 / 0 |

`SkipDeadOfficer` (host) refuses such a squad. Case 3 may be the same fault; that is **not proven**. A long row of
`ProgressGUI` has other causes too: a command of a test script that fails is run again at every tick (one such row
came from a squad list that was empty).

So the rest of a host package can be lost in two ways: with a window (a read that does not fit) and without one (an
exception). Only the log shows the second.

### 11.5 The way of a move order in the scripts (read; measured in 11.7)

1. Click on the client: WriteMove draws the target points and also writes the order into the client's own unit
   (writemove.inc:122-127). The client never carries out this copy (nothing.inc:96-112), so nothing moves yet.
2. The package leaves with the client's next tick; the host reads it in its next tick. ReadMove clears the orders of the
   unit and writes the new one as order 0, not started (readmove.inc:33-39).
3. The host's unit looks at its orders on its next turn: every 0.1 s of game time in view, up to 0.2 s (war) to 0.6 s
   (peace) out of the *host's* view (section 4.1).
4. **It starts the order only when no attack animation runs** (miscext.script, `_misc_DoProgressOrders`, order type
   move). At the end of the blow the unit becomes free, because a move order has no target
   (onaclanimationreachedattackend.inc, `_unit_TryAttack`). So the wait is one blow or one shot, not more.
5. The start sets the target position and `execute_move`. The host's next tick sends both with action 9. Each copy then
   plans its own path. All waiting units get their path in one call, without a limit (progress.inc/nothing.inc:115-323),
   so no queue can grow; but a large call makes a long frame.
6. In the mode "attack" the unit stops at the first enemy it finds. To the player this can look like an order that was
   not obeyed.

Where an order can get lost on the host:

- the unit is dead on the host: `_unit_AddOrder : bdead unit try to add order` in the host's log. Common in battle and
  harmless;
- `OnEndPointReached` removes order 0 when the unit was stopped before the last point of its *old* path. If the new
  order is already order 0 and not started yet, *the new order* is removed (onendpointreached.inc:54-56). **Inferred**
  from the text;
- the package of the client cannot be read (case 1).

The authors knew units "that stay with order to move but dont actually move". Their repair is switched off, with the
note that on clients some units then went to another point than on the host (miscext.script:277-282). That the note is
there is **proven**; how often such units occur is open.

All of this together gives a delay well below a second on a perfect line (measured, 11.7). Longer waits come from orders
that the host itself puts in front of the player's order, and from a slow host (11.7).

### 11.6 Where a first loss could come from (read; pauses, late start and recorder measured in 11.8 and 11.9)

On a perfect line with natural orders nothing was lost. These places in the program can lose creations or orders:

| Place | What happens | State |
|---|---|---|
| the memory guard of the game (ClearRecordManager, doprogress.inc:202-217) | **dead code** in the original (11.9): its limit can never be reached. If a mod wakes it up, the copy stops sending for the rest of the game | **proven** |
| a read that does not fit, an exception | the rest of the package is lost (3.2, 11.4) | **proven** |
| an exception while an action is written | only the end of an action closes it (0x7337DC, 0x733B68). The next begin is refused with the assertion "BeginCustomPackage in progress" (0x733590), its data goes into the old, open action, and its end closes the mixture: an action no copy can read | **proven** in the code that nothing else closes it; the sequence is **inferred**, never seen |
| 0x735B6C, called when a map is loaded or cleared | empties the received list; creations of a host that started earlier would be lost | the host normally waits for all; to be tested |
| unknown sender | the package is dropped without a word (0x5B784C, 0x5B7BE0) | **proven** in the code; when it happens is open |
| connection closed while sending | the send loop stops, the rest is gone (0x5B41B8) | **proven** in the code |
| `gSerialMode` stays set after a failed save or load | objects made after that get no id | **inferred** |
| base name unknown on the client (other mod files) | no object, no id used | **inferred** |

Not a cause: there is no limit of the queue, no test "this tick is over", and several packages in one frame are all
carried out.

### 11.7 Orders in battle: how long they take, and what becomes of them

Method: `desync.py` stand, battles with natural orders as in 11.4. One process per copy reads order 0 and 1, state tag,
target and place of every unit from memory, about every 20 ms, and keeps the changes. An order is found again on the
host by unit and exact target. 4 runs of 4 minutes; only orders by a click, not those that a change of a squad writes.
Limits: no real line (no delay, no loss), orders from a script and not from a mouse.

Plain moves of the two clients, 18,507 orders to units:

| Frames host / client 1, ms | Orders | Not on the host | Never walked | Host's unit walks after, median / 90 % / longest | Held up over 3 s |
|---|---|---|---|---|---|
| 25 / 20 | 7,397 | 0 | 17 | 0.11 / 0.20 / 1.5 s | 13.0 % |
| 29 / 78 | 3,953 | 0 | 8 | 0.11 / 0.20 / 1.0 s | 3.5 % |
| 78 / 31 | 4,984 | 0 | 24 | 0.20 / 0.41 / 2.0 s | 11.9 % |
| 219 / 30 | 2,173 | 0 | 44 | 0.67 / 1.06 / 3.5 s | 5.6 % |

- **No order was lost** (**proven** for this stand). When the host's unit starts, the client's unit walks to the same
  place at most 0.1 s later: 18,677 cases, no exception.
- **A slow host delays the orders of all players; a slow client delays nobody** (**proven**).
- **The host puts orders of its own in front of the player's order** (**proven**). The player's order stays behind them
  and goes on later. Nothing on the screen says so. This is the best explanation of "units do not react for a while,
  then recover":
  - units that shoot retreat 3.5 from an enemy that is too near (`_unit_DoRunAway`, unit.script:7184, called at 7368,
    7603 and 8153). In the first run this hit 50 % of the orders to dragoons, 31 % to musketeers, 24 % to archers;
  - units that fight by hand attack first: 61 % of the orders to winged hussars, 38 % to pikemen. The call is probably
    `_misc_Collided`, when they touch an enemy (miscext.script:1240; **inferred**);
  - guns and drummers: never.
- The share depends on how dense the fight is, not on the frames. The host's own units are held up nearly as often
  (first run, over 1 s: 19 % against 24 %). So it is a rule of the game, also without a network, and no loss of
  synchronisation. The longest hold seen is 12 s, where the count stops.
- Orders "move and attack" (`gbool_gui_goinattackmode`): 16 to 19 % never walk, because the unit finds an enemy at once;
  44 % with the host at 219 ms.

### 11.8 A copy that stands still

`desync.py` stand, one run. The process of one copy was stopped for a time, while the host made units and the clients
gave orders. 0.5 s three times, 3 s three times, 15 s two times; first client 1, then the host.

- **Nothing is lost** (**proven** for this stand): 0 creations, 0 other types, 0 repair requests, 0 windows. A client
  that stood for 15 s was up to 50 creations behind and took them all when it went on.
- The game clocks move apart: a client up to 42 s behind after 2 × 15 s, the clients up to 41 s ahead after the host had
  stood for 2 × 15 s. The gap closes by about 0.17 s per real second, so 40 s need about 4 minutes.
- During the pause of the host the clients see no reaction to any order, and their units go on along their old ways.
  This is a second way to "units do not react, then recover" (**inferred** from the pause and 11.4).
- **Late start:** client 2 stood for 25 s while the maps were loaded (one run). The game began on all copies only after
  that; same map, same ids, nothing lost. So the host waits for a slow loader.
- Not covered: a real line that drops packets or closes.

### 11.9 A recorder that is switched off

Network packages go through the same recorder as the replay. With `SetRecordEnabled(False)` nothing is written any more
(0x733590, 0x7333AC). Set by hand on one's own copies, one run, **proven**:

- on a client: its next order to 88 units reached the host for none of them. The client's own units keep the order in
  their list, but it is never carried out. The log says "NET ERROR ... RecordCustomBegin('ReadMove')". The other
  client goes on normally;
- on the host: nothing goes out. 6 new units were missing on both clients. About 20 s later the clients still had 76
  units that were dead on the host, and 82 of 351 units were more than 16 apart. No copy asked for a repair.

Who can switch it off in a network game:

- **The memory guard** (doprogress.inc:208-220) wants to do it above 2.5 GB of process memory, after 15 minutes. It
  **cannot fire in the original** (**proven**). `GetProcessMemoryInfo` (0x6116C0) takes the working set in bytes
  (0x8921B4, the field at 0x0C) as a signed number of 32 bits and divides it by 1024 (`sar 10`). The script can get
  2,097,152 at most; the limit is 2,621,440. The guard does not test for a network game. So **do not "repair" the
  memory function or the limit, in the port or in a mod, without a change of this place**: in a network game the
  recorder must stay on.
- docreate.inc:234: only in the main menu, and only when it is off already.
- The chat command `record` (miscext2.script:3448-3455): only offline, alone, or for the account with id 1
  (`bMPCheck`, miscext2.script:2852).
- The engine itself at the change of a map (0x735B6C off, 0x735BE0 back to the default).

### 11.10 T-B: marches

Three armies (462 marches of units per client and case), each ordered by its own player; two games. Distance of a unit
between host and client; "way" is the largest distance during the march, "end" the distance after it.

| Case | Way, median | Way, longest | End, longest |
|---|---|---|---|
| normal frames, cameras anywhere | 0.6 to 0.9 | 13.8 | 1.2 |
| client 1 held at 60 ms: client 1 / client 2 | 2.2 / 0.8 | 11.1 / 5.1 | 1.0 |
| host held at 60 ms, both clients | 1.8 | 15.2 | 0.9 |
| client 1 stands 0.5 or 1 s: client 1 | 0.6 to 1.3 | 35.4 | 2.6 |
| client 1 stands 3 s: client 1 | 5.3 | 34.4 | 23.5 (one unit) |
| host stands 1 s, both clients | 2.0 | 34.7 | 23.8 (one unit) |
| host stands 3 s, both clients | 6.5 | 16.2 | 7.5 (3 to 4 of 462 above 4) |

- **What brings the units together is the end of the way**: the target is the same on all copies, the way is not
  (**proven**: 0 to 4 of 462 were more than 4 apart afterwards). No message corrects a unit on its way.
- The place of the camera made no clear difference in these marches.
- In battle new orders come before the end of the way, so the distance lasts longer (11.2: up to 40 s).

### 11.11 T-C: palisade and gate

A closed palisade of 29 pieces on clear ground, or the same with a gate; 120 units of client 2 (60 winged hussars, 20
each of dragoons, pikemen, musketeers). The mask of the wall was read on all copies before each case and was equal. The
places of all units were read about 20 times per second. Not counted: cases in which the wall had a hole, or in which a
copy had hung.

**A closed wall.** About 35 marches onto it, behind it, back, or with the wall built in front of the marching units;
normal and slow frames, normal speed and speed 40 (normal is 14). Nearly all units stop or go round the end. But **8
times a unit went straight through the closed wall** (3 of them beside a gate that had just shut): 7 winged hussars
and 1 pikeman, 7 times on a client, once on the host. On each occasion the other copies did not have that unit pass
there (one hussar passed on both clients).

How it happens (tracks of all 8):

1. the unit walks along the wall in a crowd;
2. it stands inside the wall, mostly by 0.1 to 0.2 of a cell;
3. from there it walks out on the other side.

- **Proven** in the code: a step has no test for walls (0x7D09E4). After each step 0x7D6968 tests the line to the
  present target point, but only if the unit stands in a free cell (0x84A930 at 0x7D6A23). In a blocked cell it jumps to
  0x7D6DCE and searches only from the *next* point on. So nothing stops the unit in the wall.
- **Inferred:** the neighbours push it in; the push of the collision (0x82C86C, 0x82C320, 0x82C41C) has no test for
  walls.
- **Not seen:** a unit that jumps over the wall in one frame. A hussar walks about 5 cells per second, 15 at speed 40.
  The wall is 1 cell thick, so a step over it needs a frame of more than 65 ms even at speed 40.
- One pikeman stood in the same cell on the host and on client 2; on the host it stayed there, on client 2 it went
  through.

**A gate that shuts while they pass.** Units that got through, host / client 1 / client 2:

| Case | Shut early | Shut later |
|---|---|---|
| normal | 20 / 17 / 17 | 37 / 36 / 38 |
| client 1 held at 60 ms | 13 / 18 / 18 | 37 / 37 / 37 |
| host held at 60 ms | 16 / 31 / 28 | 59 / 48 / 49 |
| speed 40, host held at 60 ms | 5 / 0 / 0 | 5 / 6 / 7 |

This is the common form of the symptom (**proven**): the gate shuts on all copies, but each copy has other units in
front of it at that moment. It is worst with a slow host. The units shut out then look for a way round on their own
copy. After 13 to 16 s up to 5 of 120 units were on another side of the wall than on the host, at speed 40 up to 11;
many of them were still on their way.

### 11.12 A copy that hangs

A client stopped for good twice in all these tests, both times in the palisade test (once client 2, once client 1).
The process lived and used the processor, the game time stood still, the other copies went on; no window, no line in
the log. Samples of the first one showed `RayCastObjects` (0x82176C), the ray of the mouse against the units. The hang
was then made on purpose with the original alone (2026-12-23, twice), with samples and a dump.

- **Proven: the setting "Enable free camera" is needed** (`bfreezoom`; the chat commands for a free camera set the same
  limits). On a map of 256 the camera then goes to x ±528 and z -808 to 778, instead of about -114 to 117 and -128 to
  213. The terrain ends at ±384 there. Other map sizes were not tried.
- **How to get there:** on a map of 256, scroll up out of the map until the camera is behind the end of the terrain
  (z below -384), then scroll back with the cursor at the lower edge of the screen. The game stops when the camera
  passes the end of the terrain.
- **What happens:** the ray of the mouse misses the ground, and 0x717620 makes an end point by a division by the
  cosine between the ray and its direction on the ground (0x717722). Straight above the last ground point that is
  almost 0. Read from the stopped game: camera (-78, 58.05, -383.59), end of the ray at a height of 32,612,684.
  `RayCastObjects` goes there in steps of 0.1. At 2,097,152 = 2^21 a Single no longer changes by 0.1, so the loop never
  ends. It never runs out of cells, because the number of a cell is clamped to the edge of the map
  (0x8220A7..0x8220B4).
- **Not with the usual camera:** at the start and at the four edges and corners, 1,848 places of the cursor over the
  whole window: the ray always met the ground, at most 171 away, the slowest answer took 0.08 s.
- On the test stand the setting was on, and without mouse messages the game took the cursor to be at (0, 0), so the
  camera scrolled out of the map all the time. That the two hangs of the palisade test are this one is **inferred**.
- A client that hangs this way leaves the others playing; a host that hangs stops the game for all (**inferred**).
- The port has the same code and would hang too. A guard needs no change of the rules: end the loop when a step no
  longer moves the point. Not done.

### 11.13 The endless walk round an obstacle, and large matches with a mod of the players (2026-12-24)

Two or three armies of 700 to 4,000 men a player, palisades, gates, production, one client on a bad line (ping 240 to
480 ms, 120 kB/s, 3 s of silence every 40 s), originals only, with the shipped scripts and with the mod "Renaissance
0.42" (`match.py --gamemod`). Each pair has the same seed and orders.

**What happens.** The planner walks round an obstacle and never comes back to its start (0x7DFE14 -> 0x7DF3FC ->
0x7DF0F4). The list of the way grows until "Out of memory" (1.9 to 2.9 GB, 2 to 5 s), the frame is given up, and the
next plan at this obstacle does the same.

- Cause: the outline of the obstacle lacks a cell. **Seen** in every outline that was read (number 2, once 3 too). How
  it is lost is **read**: `Trace` (0x7DF9D0) takes a failed outline back by the number of the cells alone and so
  erases cells of a neighbour.
- The numbers stay until something is built or destroyed there, so it can last: in one match of 18.7 min client 2 had
  80 halts of 2.6 s (227 s together) from minute 8 to the end, and 68 to 96 % of its units were more than 4 units
  away. An order to 2,992 men moved them by 10.0 on the host and by 0 on that client.
- How often: in 10 of 24 large matches with the shipped scripts and in 3 of 24 with the mod. The matches are not of
  one kind, so this does not tell scripts and mod apart. With three armies of 4,000 and the shipped scripts it came in
  7 of 7 matches (one of them with the refresh below).
- The port ends such a walk (`WalkSegment` in port/game/XTopology.pas). It is a program of its own, so original
  clients of a port host are not protected.

**A script can end it.** `_misc_UpdateTopology` over the whole map numbers every outline anew (0.4 to 0.5 s with
12,000 units, 4.1 s once on a copy that was caught). A trial: two halts of more than 1.5 s within 20 s, then refresh
once, at most once a minute.

| three armies of 4,000, the same orders, client 1 on a fast line | halts in a row | > 4 before | most after | 20 s later |
|---|---|---|---|---|
| shipped scripts | 3 of 5 s, then the match ended | 11 % | 84 % | - |
| shipped scripts | 5 of 2.7 s, then the stand stopped the match (memory) | 9 % | 80 % | - |
| with the refresh | 2, none after it; the same again 150 s later | 12 % | 77 % | 18 % |

The match of 18.7 min once more with the refresh: the walk came at the same minute, 2 halts instead of 80.
Between minute 8.5 and 13, 20 % of the units of client 2 were more than 4 units away instead of 89 % (14 % in the same
match with the shipped scripts, where no walk came).

`GetCurrentTime` leaves such a halt out; a script must take `_misc_GetRealTime`.

**The order that is too short (11.4, case 1), made on purpose.** On the host one to three men of a squad of the client
die and the squad is filled in the same tick: 4 of 4 fills left the client with one to three men without a place, and
8 of 8 orders to these squads opened the window on the host. The same with the mod. When `writemove.inc` announces the
men that have a place instead of all members, 0 of 8.

**A slow computer** (a pause of 100 ms after each frame, 1,500 men a player, one match each; > 4 units, client 1 / 2):

| slow copy | shipped scripts | with the mod |
|---|---|---|
| none | 5.8 / 6.9 % | 4.8 / 5.2 % |
| client 1 | 14.3 / 3.7 % | 17.4 / 3.9 % |
| host | 16.8 / 16.8 % | 15.3 / 15.8 % |
| host, seed 8 | 23.6 / 23.1 % | 22.2 / 21.2 % |
| all three | 13.2 / 14.0 % | 16.6 / 16.1 % |

A slow client is wrong only for itself, a slow host for everybody. It is the length of the frame that counts, not the
difference between the computers (4.2).

**One request can be too large.** The answer to a client that lacks an object (3.3) lists every number since the gap,
about 62 bytes each. With numbers raised by hand it had 2.5 MB, and the test server closed the connection of the
host. In play 12,400 numbers were used in 19 min.
