# Desynchronisation in the multiplayer of Cossacks 3

A static study: the program cossacks_gog.exe (addresses in hex), the scripts of the game and the source of the port.
Nothing here was measured in a running game, unless it says so. It is the base for a later protection by the port as
host.

Marks: **proven** = read in the machine code or the script text at the given place; **inferred** = follows from proven
facts, but not seen directly; **open** = not known. Script paths are relative to data/scripts, unless they start with
gui/. Line numbers are those of the shipped files. S1 to S9 are scenarios (section 7), T1 to T16 tests (section 9), A
to K ideas (section 8).

## 0. Summary

### The picture in five sentences

The game is not lockstep: the host decides, and sends its *decisions*. Every copy then walks, fights and builds by
itself, with its own frame time, its own camera and its own random numbers. Differences in positions and hit points
are therefore normal, also between original programs. They do little harm as long as every copy gives the same
**unique id** to the same object. If the ids once shift, that client is lost for good, and the game does not notice.

### Main findings

1. **Each copy counts the ids itself.** The id in a creation package is only compared and logged. One lost creation
   shifts all later ids (0x828554, readnew.inc:93-94). Section 4.4.
2. **One unreadable action throws away the rest of the host's tick package** (0x734DF0). The game has a cause of its
   own: the counter package with a squad the client does not know (progress.inc/readlansyncdata.inc:49-61). Sections
   3.2, 3.7.
3. **The built-in repair stops at the first id without a unit**, and every shot uses up such an id. After that the
   client asks again and again. In a battle the repair cannot work (miscext2.script:4124, writeproj.inc:35-36).
   Section 3.3.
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
2. writes one action 9 for all objects whose state tag was marked as changed (0x7333AC);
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
| Economy, resources, statistics | decides, sends ~10 times a second | shows the received values |
| Enemy search, target | decides, sends tag + target object (action 9) | none (units/unit.inc/nothing.inc:96-111) |
| Path of a unit | computes its own path | **computes its own path** to the same target position |
| Walking, collisions | own simulation, own frame time | **own simulation, own frame time** |
| Melee damage | applies it, decides about death | applies its own estimate, never lets a unit die from it |
| Shots | decides, sends start, target, random key | flies the same projectile, estimates its damage |
| Building progress | own builders' hits | own builders' hits, corrected by the hit point package |
| Death | decides, sends as state tag | plays it |
| Computer players, capture, famine, revolt | only here | nothing (scripts/lib/misc.script:2939) |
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
| ReadSyncUnitsParams | H>C | i i b i i | hit points of buildings, about once a second (section 3.4) | unknown id: log |
| ReadSync | C>H, H>C | section 3.5 | **never started** | – |
| ReadRes (progress.inc) | H>C | y w y y y i | every > 0.1 s real time | **deltas**, see 3.6 |
| ReadStats (progress.inc) | H>C | i ×10 | every > 20 s | absolute values |
| ReadLanSyncData (progress.inc) | H>C | w y y w… | every > 0.1 s | unknown squad: **out of step**, see 3.7 |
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
| hit points (ReadSyncUnitsParams) | about once a second | hit points | **buildings only** |
| stop position (sync_stp) | host's unit stops | walks to the host's point | only if still moving |
| game time | every 5 s | speed ±12.5 % | 4.6 |
| resources, statistics, counters | 0.1 s / 20 s / 0.1 s | values | 3.6, 3.7 |
| room checksum | join | refuses or logs | script code only, 4.10 |
| WriteSync / ReadSync | **never** | – | dead and broken, 3.5 |

There is no checksum of the game state, no comparison of positions and no comparison of unit hit points. A difference
that does not lead to an unknown id is never seen by anybody. **Proven** (search over all scripts and the reader).

### 3.2 What an error in a package does

`0x734DF0` runs the actions of a package one after another. If one returns False, or an exception is raised, the
reader writes "Invalid action format" and **leaves the package**. Everything behind it is lost: the package of a host
tick holds all creations, removals and orders of that tick and the action 9 at its end. **Proven.**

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
  (progress/progress.inc/nothing.inc:405-406, `_misc_SyncUnitsParams` miscext2.script:4303).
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

An unknown squad arises when ReadSquadNew was lost, or when the client removed the squad itself. **Proven** mechanism;
how often it happens is open (T3). It can hit an original client with an original host.

## 4. Sources of divergence

### 4.1 The camera

**The mechanism is proven in the machine code of the original. It is probably one of the largest sources; its weight
is open (T4).**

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
  `TXProgressPlayers`); with fewer they run in the frame. So the pace of path requests, resources and unit limits also
  depends on the processor.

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

| Generator | Seed | Shared | Used by |
| --- | --- | --- | --- |
| System.Random (script `random`) | clock at start | **no** | unit timers, spread, search angles, sounds, effects |
| RandomExt, 0x86DF8C.. (seed 0x9052B4) | set by script or engine | **at certain moments** | see below |
| map generator | map keys from the host | yes | map |
| player generator (FRandSeed, 0x78E… ) | System.Random | no | engine groups, unused |

`RandomExt` is one global number, x := (x·9301 + 49297) mod 233280. It is equal on all copies only between a "set" and
the following calls:

- before each `OnTagStates` the engine sets it to (tick seed + unique id) (0x7322F8..0x732307), the seed comes with
  action 9;
- each shot and each explosion sets it from the number in the package (lib/weapon.script:1051,
  projectile.inc/doexplode.inc:12);
- ReadDeath sets it for the slow-burning buildings.

Outside these places the animation code also draws from it (port/game/XAnimation.pas:460, 1010), as often as frames
and visible animations demand. Any script that uses RandomExt elsewhere gets different values.

Inside a block it still goes wrong when the **number of calls** differs. Example: in ReadDeath each copy tests its own
hit points before drawing (writedeath.inc:55, readdeath.inc:49). If one building differs, all following buildings get
other values.

The first units: with the option for more starting units, `random` moves each unit slightly at creation
(common.inc/dogenerate.inc:185-189). So **the copies already start with slightly different positions**. **Proven.**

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
- The client's formula leaves out the squad bonus and the head shot, and lowers hit points only if the unit survives
  (lib/miscext2.script:369-384, 501-505).
- Round damage of explosions: each copy lists the units near the explosion **by its own positions**, and stops after a
  certain number of hits, in list order (miscext2.script:562-603).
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
   objects at the end of the list, if there is no gap. The shifted middle stays shifted. For ever.

**S2. The endless request.** As S1 in a battle: the first id the client lacks was a shot. The answer says "does not
exist", the client creates nothing and asks again at each action 9, for each unknown unit. Both computers get slower.
The client's army is frozen or missing.

**S3. A resource off by a little.** One ReadRes is lost with a package. The client shows a wrong amount until a change
above 127. The player tries to buy; the host refuses. Not dangerous for the rest.

**S4. The stopped unit.** A unit stops on the client before the host's order arrives, or its path was blocked there.
The correction `sync_stp` works only while the unit still walks (units/unit.inc/ontagstates.inc:631-666). It stays at
the wrong place until its next order, perhaps to the end of the game. It then fights from there on the client's
screen.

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

## 9. Test plan for the stand (tools/port/net.py)

Compare for each copy, by id: type, owner, tag, target, target position, position, hit points; the next free id; the
game time; the NET ERROR lines of the log. In order of value.

| No | Experiment | Answers |
| --- | --- | --- |
| T1 | Battle of 2 × 200 shooting units, 10 min, originals only | do ids stay equal? how far do hit points drift? |
| T2 | T1 with port host and original client, and the reverse | is the port worse than the original? |
| T3 | T1 with much making and breaking of squads; count "Invalid action format" | does 3.7 happen in practice? |
| T4 | Two equal copies, camera on the army and away from it | weight of the camera (4.1) |
| T5 | Host sends the probe of 8.2 to an original client | does the answer come? is it right? |
| T6 | Host sends action 8 for a standing, a walking and a hidden unit | does an original accept it? jump, height, way |
| T7 | Limit of 15 and 60 frames per second on one client | weight of the frame time (4.2) |
| T8 | Remove one object on a client by hand; with and without a shot before it | the repair, the gap, the flood (3.3) |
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

1. Does the misaligned ReadLanSyncData (3.7) happen in normal play, or only after another error? (T3)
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
