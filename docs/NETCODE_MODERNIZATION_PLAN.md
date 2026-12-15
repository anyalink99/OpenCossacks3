# Cossacks 3 Netcode & Replay Modernization Blueprint (Win64)

**Target:** `x86_64-win64` (FPC 3.2.2 `-Px86_64 -Twin64 -Mdelphi`, per `tools/build_win64.py`) with full **Win32 (`cossacks.exe`, Delphi 7.1) <-> Win64 (`cossacks64.exe`, FPC 3.2.2)** cross-play compatibility.  
**Audited Scope:** `src/game/XLan.pas`, `src/game/XLanManager.pas`, `src/game/XLanCommands.pas`, `src/game/XLanPublicServer.pas`, `src/game/XLanLinuxPoll.inc`, `src/game/XRecordPackage.pas`, `src/game/XRecordManager.pas`, `src/game/XDScriptLan.pas`, `src/game/XInternet.pas`, `src/game/XSteamApp.pas`, `src/game/steamwrap.pas`, `src/game/XDScriptSteamAPP.pas`, `src/game/XProject.pas`, `src/game/XPlayer.pas`, `src/game/XDateTimeManager.pas`, `src/game/XGameObject.pas`, `src/game/XGameObjectsGrid.pas`, `src/game/XSpacePartition.pas`, `src/game/XStateMachine.pas`, `src/game/XAnimation.pas`, `src/framework/OSWCadencer.pas`, `src/framework/OSWGeometry.pas`, `src/framework/OSWSerializer.pas`, `src/compat/ScktComp.pas`, `src/compat/IdUDPServer.pas`, `src/compat/IdUDPClient.pas`, `src/compat/IdUDPBase.pas`, `src/compat/IdSocketHandle.pas`, `src/compat/XSteamStub64.pas`.

---

## Executive Summary

1. **Vanilla Cossacks 3 is NOT classic symmetric peer-to-peer lockstep.** It is a **host-authoritative, asymmetric state-delta + command-stream replay architecture** layered over raw TCP with **variable frame-rate simulation (`cmASAP`) and zero turn barriers**. Only the host runs authoritative global/group AI and state machines (`TXRecordManager.CanProgress` returns `False` on clients, `src/game/XRecordManager.pas:384-392`); clients ship input scripts (`scLanClientRecord` / `RecordCustom*`) to the host inside Command `1200` frames, while the host streams state-machine deltas, group orders, and `rmaPlayerPackage` object state tags down to clients every render frame.
2. **All internet multiplayer runs through a single TCP star-relay (`FPublicServerSocket`).** Despite `steamwrap.pas` resolving `SteamNetworking_*` and `SteamMatchmaking_*` as untyped `Pointer`s (`src/game/steamwrap.pas:296-374`), **zero** Steam P2P or Steam Lobby APIs are exposed in `src/game/XDScriptSteamAPP.pas`. Direct LAN hosting uses TCP port `31523` (`TServerSocket`) and UDP port `31524` (`TIdUDPClient` / `TIdUDPServer`) for `255.255.255.255` broadcast discovery—however, `FDiscoveryServer.Active` is **never set to `True`** anywhere in `src/game/`, leaving passive LAN discovery broken unless externally activated.
3. **Vanilla lag spikes, disconnects, and OOS desyncs have concrete, verifiable code causes:**
   - **Lag spikes:** Windows `TXPackage.WriteDataToSocket` spins forever on `WSAEWOULDBLOCK` (`src/game/XRecordPackage.pas:681-686`); `TSendDataThread.Execute` runs a 100%-CPU busy-wait loop calling `Synchronize(SafeDelete)` on the main thread for every packet (`src/game/XLan.pas:3449-3461`); `TCP_NODELAY` is invoked before async `FD_CONNECT` completes and is never set on Windows LAN host client sockets (`src/game/XLan.pas:875, 2727-2740`); clients replay TCP bursts via `goto NextQueued` running a full `Space.FUniqueObjects` scan per packet (`src/game/XRecordManager.pas:251-372`).
   - **Disconnects & crashes:** Zero TCP keepalives/heartbeats; `OnSocketError` immediately calls `TerminateGame(0)` (`src/game/XLan.pas:1622-1632`); `TSendDataThread` holds raw `TCustomWinSocket` pointers that become dangling when `TServerClientWinSocket.Close` frees them (`src/compat/ScktComp.pas:1020-1024`); `TXPackage.ReadDataFromSocket` lacks a maximum packet length check (`src/game/XRecordPackage.pas:771-775, 831-832`), permitting 32-bit integer overflow on `Count * 2`; `FRecordPackages` retains every frame packet in RAM for the entire match (`src/game/XRecordManager.pas:244, 263, 267`).
   - **OOS desyncs:** Guaranteed wire mismatch in `rmsaStackString` (`WriteString` 2-byte length at `XRecordManager.pas:1220` vs. `ReadShortString` 1-byte length at `XRecordManager.pas:1934`); independent variable `DeltaTime` integration on host vs. clients; `FUniqNullIndex` ID-recycling drift (`XRecordManager.pas:298-309`, `XSpacePartition.pas:5213-5216`); lossy 16-bit coordinate packing applied only on wire decode (`[-512, 512]`); and **zero per-tick world-state checksums** (`PublicSrvSendChecksum` only hashes script source text via `SMLCodeMD5Checksum`).
4. **32-bit <-> 64-bit wire layout is empirically compatible at the primitive level, but FP/handle semantics are NOT:** Compiling all 18 serialized wire types with both Delphi 7.1 (`DCC32.EXE`) and FPC 3.2.2 (`ppcx64.exe -Mdelphi`) confirms exact byte-for-byte size parity (`TPackageHeader = 14`, all small enums/sets `= 1`, `TDateTime = 8`). However, cross-play requires fixing `rmsaStackString`, resolving 32-bit script handles (`XDScriptLan.pas` / `gIntRegister0..7`), canonicalizing x87 vs. SSE2 quantization/rounding (`OSWGeometry.Round`, `Flt32ToFlt16`, `Sin`/`Cos`), and integrating `XDesyncInspector.pas` per-tick state hashes.

---

## 1. Exact Multiplayer, Lockstep & Replay Architecture (As-Built)

### 1.1 Component Stack & Inheritance Hierarchy

```
┌────────────────────────────────────────────────────────────────────────────┐
│  Game Scripts (.script)                                                    │
│   └─ XDScriptLan.pas (170+ functions) / XDScriptSteamAPP.pas / XGui.pas    │
├────────────────────────────────────────────────────────────────────────────┤
│  TXRecordManager  (src/game/XRecordManager.pas:18)                         │
│   • Frame action batching (Cmd 1200), Replay store/playback (FRecordPackages)│
│   • Host vs Client simulation gate (CanProgress, FReplayPass)              │
│   • Script MD5 checksum (SMLCodeMD5Checksum -> Cmd 484)                    │
├────────────────────────────────────────────────────────────────────────────┤
│  TXLanManager     (src/game/XLanManager.pas:20)                            │
│   • Match lifecycle state machine (lgsNone -> lgsStartWait ->              │
│     lgsReadyWait -> lgsPlaying) via Cmd 1110 / 1111 / 1120 / 1121          │
│   • Frame package ingress hook (Cmd 1200 -> FGameLock -> DoLanFramePackage)│
├────────────────────────────────────────────────────────────────────────────┤
│  TXLan            (src/game/XLan.pas:56)                                   │
│   • LAN Host TCP (FServerSocket:31523) / LAN+Public Client TCP             │
│     (FPublicServerSocket:31523 or custom)                                  │
│   • LAN UDP Discovery (FDiscoveryServer / FDiscoveryClient :31524)         │
│   • Public Server Lobby State (FPublicServer: TXLanPublicServer)           │
│   • Background Send Thread (FUpdateThread: TSendDataThread)                │
├────────────────────────────────────────────────────────────────────────────┤
│  TXPackage / TXPackageWriter (src/game/XRecordPackage.pas:21,101)          │
│   • 14-byte TPackageHeader framing + typed readers/writers + bitfields     │
│   • Global 32-slot writer pool (PackageWriters)                            │
├────────────────────────────────────────────────────────────────────────────┤
│  Win64 Compat Transport Layer (src/compat/)                                │
│   • ScktComp.pas: WinSock2 non-blocking TCP + WSAAsyncSelect hidden HWND   │
│   • IdUDPServer.pas / IdUDPClient.pas / IdUDPBase.pas / IdSocketHandle.pas │
│   • XSteamStub64.pas: PE-arch probing + steam_api64/offline fallback       │
│  Auxiliary HTTP: XInternet.pas (WinInet WinHTTPGet)                        │
└────────────────────────────────────────────────────────────────────────────┘
```

### 1.2 Simulation Cadence & Asymmetric "Lockstep" Execution Model

Cossacks 3 does **not** use a fixed-timestep lockstep turn loop. Every simulation step is driven by `TOSWCadencer` (`src/framework/OSWCadencer.pas:11`) running in `cmASAP` mode (`OSWCadencer.pas:376`) via a self-reposting hidden Win32 window message (`CadencerTickMessage`, `OSWCadencer.pas:238-239, 352`):

1. **Cadencer configuration (`src/game/XProject.pas:600-606`):**
   - `FCadencer.FMode = cmASAP`, `FTimeReference = cmPerformanceCounter` (`QueryPerformanceCounter`).
   - `FCadencer.FMaxDeltaTime := 1.0` (1 second clamp), while **`FFixedDeltaTime = 0`** and **`FFixedFrameRate = 0`** (variable wall-clock `DeltaTime = GetCurrentTime - FLastTime`, `OSWCadencer.pas:645-646`).
   - Optional `FrameSleepTime` (`FSleepLength`, default `-1`, `OSWCadencer.pas:373, 617`) loaded from project file (`XProject.pas:923`).
2. **Per-frame lifecycle (`OSWCadencer.pas:668-700`, `XProject.pas:773-832`):**
   - **Phase A — `DoProgressBegin` (`XProject.pas:819-824`):** Updates `FDeltaTime` and `Time`, then calls `FRecordManager.BeginFrame` (`XRecordManager.pas:195-203`), which advances `FRecordedTime := GetSpeedFactor * FDeltaTime + FRecordedTime` (using `TXDateTimeManager.GetSpeedFactor`, default `200`, `XDateTimeManager.pas:126, 153-156`) and on Linux pumps `PublicCallAction`.
   - **Phase B — Scene & Subscribers (`OSWCadencer.pas:674-697`):** Steps `FScene.Progress`, `FPlayers.DoProgress` (`XPlayer.pas:3650-3671`), triggers, scenarios, particles, and `TXProject.DoProgress` (`FGameManager.DoProgress`, sound, water).
     - **Host vs. Client Simulation Split:** Inside `TXPlayer.DoProgress` (`XPlayer.pas:2710-2718`) and `TXPlayer.DoProgressSecondThread` (`XPlayer.pas:2694-2700`), `DoProgressGlobalStateMachine` and `DoProgressGroupsStateMachine` execute **only if `FRecordManager.CanProgress or FProgressOnLan`**.
     - `TXRecordManager.CanProgress` (`XRecordManager.pas:384-392`) returns **`True` only for `lmOpenServer`/`lmCloseServer`**, and **`False` for `lmClient`**.
     - Meanwhile, `DoProgressDelayExecutes` and `FObjectPartition.DoProgress` (`XPlayer.pas:2682-2683, 2717-2718`) run unconditionally on **both** host and clients using each machine's local variable `DeltaTime`.
   - **Phase C — Script & Group Recording Gate (`FReplayPass = rmFrameBegin`):**
     - State execution passes through `TXRecordManager.ActionRecordExecuteStript` (`XRecordManager.pas:396-433`, invoked by `TXStateMachine.ExecuteState/ExecuteStateByIndex/Evaluate` at `XStateMachine.pas:627, 642, 657` and `TXDWSState.Execute/ExecuteTag` at `XStateMachine.pas:1417, 1433`):
       - **Host:** Always executes (`Result := True`), and records into `FWriter` (`rmaSynchronization`) if `scLanServerRecord in State.FFlags`.
       - **Client (`rmFrameBegin`):** Executes locally **only** if `scLanClientExecute in State.FFlags`, and records into `FWriter` to send upstream to the host if `scLanClientRecord in State.FFlags` (`XRecordManager.pas:420-424`).
       - **Client (`rmFrameEnd`):** While replaying a host packet, `ActionRecordExecuteStript` allows execution and records only `scLanServerRecord` states (`XRecordManager.pas:425`).
     - Group/formation/track mutations (`ActionRecordGroupPosition/Apply/ApplyExt/Grid/StretchBrush/Formation/AddTrack/ClearTrack/DeleteTrack`, `ActionRecordGameObjectTrackPoint`, `XRecordManager.pas:437-942`) execute directly on the host and write deltas into `FWriter`; on clients during `rmFrameBegin`, they return `False` (blocked) until replayed during `rmFrameEnd` from the host's Command `1200` packet.
   - **Phase D — `DoProgressEnd` -> `TXRecordManager.EndFrame` (`XProject.pas:828-831`, `XRecordManager.pas:207-380`):**
     - **Host path (`XRecordManager.pas:228-241, 267-271`):**
       1. Drains every packet in `FQueuedPackages` (client input commands) via `ActionExecutePackage(Packet)` and returns them to the pool.
       2. Calls `ActionRecordSynchPlayer` (`XRecordManager.pas:946-994`), scanning `Space.FUniqueObjects` backwards for `gotuNeedToRecord in Obj.FStateChanges` and writing one `rmaPlayerPackage` block containing `FRecordedAnimationSeed`, `Count`, and per-object `(ObjectID, Flags, FStatesTagDirect, optional STO/STP/STA)`.
       3. Broadcasts `FWriter` (Command `1200`) to all clients via `SendFramePackageThreaded(FWriter)` (default on Windows, `FSendDataThreadEnabled = True`, `XRecordManager.pas:171`) or `SendFramePackage(FWriter)`.
       4. Stores non-empty `FWriter` in `FRecordPackages` (`StorePackage`) and allocates a fresh `FWriter` (`MakePackage(1200)`).
     - **Client path (`XRecordManager.pas:242-266, 371-372`):**
       1. If `FWriter` has client-recorded actions (`GetSize > 0`), stores it in `FRecordPackages`, sends it to the host via `SendFramePackageThreaded` (`Receiver = FServerInfo.ID`, `XLanManager.pas:369`, `XLan.pas:3240-3243`), and allocates a new `FWriter`.
       2. Enters `NextQueued:` (`FReplayPass := rmFrameEnd`), pops `FQueuedPackages[0]`, executes `ActionExecutePackage(Packet)`, stores it in `FRecordPackages`, then executes the **entire `Space.FUniqueObjects` `gotuTagStates` pass** (`XRecordManager.pas:297-323`, seeding `AnimationSetRandomKey(FRecordedAnimationSeed + I)`), and if `FQueuedPackages.Count > 0` jumps back via **`goto NextQueued`** (`XRecordManager.pas:371-372`).
     - **Cleanup (`XRecordManager.pas:373-376`):** Checks `SMLCodeChanged` -> `PublicSrvSendChecksum`, flushes `DoRequestToDestroy` (`FDestructionQueue.Clean`), and resets `FReplayPass := rmFrameBegin`.

### 1.3 Wire Framing & Protocol Command Catalog

#### Packet Envelope (`src/game/XRecordPackage.pas:8-17`)
Every TCP message, UDP discovery datagram, and replay entry uses an identical 14-byte little-endian `packed record` header (`PackageHeaderSize = 14`):

| Offset | Field | Pascal Type | Size | Semantics |
|---:|---|---|---:|---|
| `$00` | `Size` | `Integer` | 4 B | Payload byte length (excludes 14-byte header) |
| `$04` | `Kind` | `Word` | 2 B | Command ID (`GetCommand`) |
| `$06` | `Sender` | `Integer` | 4 B | Source Client ID (LAN: IPv4 `S_addr`; Public Server: numeric user ID) |
| `$0A` | `Receiver` | `Integer` | 4 B | Destination Client ID (`0` = broadcast / server) |
| `$0E` | `Data[]` | `array of Byte` | `Size` B | Typed payload (`WriteInteger`, `WriteInt24`, `WriteString` [2B len], `WriteShortString` [1B len], `WritePackedFloat` [2B], bitfields) |

#### Complete Command ID Map

| Range / ID | Transport | Direction | Source Citation | Purpose |
|---|---|---|---|---|
| `1` | UDP `:31524` | Broadcast | `XLan.pas:3013, 3062` | LAN server discovery query (`RefreshServersList`) |
| `2` | UDP `:31524` | Broadcast / Unicast | `XLan.pas:564, 3016, 3022` | LAN server announce / reply (`TXLanServerInfoBase`) |
| `3` | UDP `:31524` | Broadcast | `XLan.pas:663, 736, 3035` | LAN server closed / locked removal |
| `4` | UDP `:31524` | Broadcast | `XLan.pas:3022, 3182` | LAN server metadata update (`UpdateMyServerInfo`) |
| `50` | TCP | Peer <-> Host | `XLan.pas:1856, 1965, 3257` | Binary `TOSWParserStruct` blob (`SendParser`) |
| `100` | TCP | Client <-> All | `XLan.pas:1798, 1889, 3154` | `TXLanClientInfo` update (`UpdateMyInfo`) |
| `101` | TCP | Client -> Host | `XLan.pas:499, 1656, 1805` | Join game handshake (`Password` + `TXLanClientInfo`) |
| `102` | TCP | Host -> Clients | `XLan.pas:1836, 1934` | New client joined session broadcast |
| `103` | TCP | Host -> Clients | `XLan.pas:1685, 1948` | Client disconnected broadcast |
| `200` | TCP | Host -> Clients | `XLan.pas:1959, 3192` | `TXLanServerInfoBase` update |
| `201` | TCP | Host -> Client | `XLan.pas:1825, 1895` | Join accepted (ServerInfo + full peer roster) |
| `202` | TCP | Host -> Client | `XLan.pas:1848, 1924` | Join rejected (bad password -> `TerminateGame(1)`) |
| `203` | TCP | Host -> Client | `XLan.pas:1929` | Forced disconnect (`TerminateGame(0)`) |
| `400..486` | TCP | Client <-> Public Server | `XLanCommands.pas:27-56`, `XLan.pas:1773, 1987-2709` | Master lobby/relay protocol (`cLTSCommand[0..86]`): auth (`410/411`), reg (`408/409`), sessions (`412..421, 431..432, 437..438, 445..446, 480..481`), chat (`404..407, 454..458`), session parser (`443/444`), ping (`401, 447/448, 482/483`), friends/clans/admins/stats (`450..479`), script MD5 checksum (`484/485/486`) |
| `1110` / `1111` | TCP | All <-> Host | `XLanManager.pas:163-195, 242` | Start-game barrier (`lcsStartWait` -> all ready -> `1111` -> `DoLanOnGenerate`) |
| `1120` / `1121` | TCP | All <-> Host | `XLanManager.pas:196-227, 261, 280, 300` | Map-loaded barrier (`lcsReadyWait` -> all ready -> `1121` -> `lgsPlaying` / `DoLanOnReady`) |
| `1200` | TCP | Host <-> Clients | `XLanManager.pas:149-162`, `XRecordManager.pas:157, 238, 246` | Frame action stream batch containing concatenated `TXRecordManagerAction` opcodes (`0..12`) |

#### Command `1200` Sub-Opcodes (`TXRecordManagerAction`, `src/game/XRecordManager.pas:10-16`)
`ActionExecutePackage` (`XRecordManager.pas:1734-1770`) loops reading 1-byte `TXRecordManagerAction` tags until `FReadPosition = GetSize`:
- `0 rmaCustomPackage`: Script-authored packet (`RecordCustomBegin*` .. `RecordCustomEnd`, bounded by `rmcaBegin`/`rmcaEnd`, `XRecordManager.pas:998-1066, 2015-2092`).
- `1..6, 10..12 rmaGroup*`: Formation, Position, Apply, ApplyExt, Grid, StretchBrush, AddTrack, ClearTrack, DeleteTrack (`XRecordManager.pas:437-892, 1450-1730`). Note: `rmaGroupPosition/Apply/ApplyExt` also transmit 24-bit `Player.FRandomSeed`.
- `7 rmaGameObjectPoint`: Waypoint snap `(UID, Angle, PathIndex, PosX, PosZ)` (`XRecordManager.pas:895-942, 1408-1446`).
- `8 rmaSynchronization`: State machine sync header (`rmoGroup/GameObject/Player/Gui` + target + `FRandomSeed`) followed by a `rmsaNone`-terminated stream of `rmsaState`, `rmsaStackInt/Float/String`, `rmsaRegisterInt/Float/String` (`XRecordManager.pas:1070-1318, 1846-2011`).
- `9 rmaPlayerPackage`: Per-frame dirty object state tags (`FRecordedAnimationSeed`, `Count`, per-object `UID + Flags + FStatesTagDirect + optional STO/STP/STA`, `XRecordManager.pas:946-994, 1774-1842`).

### 1.4 TCP vs. UDP Usage, NAT/Discovery Flow & Steam Integration

- **Public Internet Multiplayer (TCP Relay Star Topology):**
  - Client connects via `TXLan.PublicSrvEnter(Host, Port)` (`XLan.pas:866-876`) using `FPublicServerSocket` (`TClientSocket`, non-blocking `WSAAsyncSelect` on Windows in `src/compat/ScktComp.pas:868-882`).
  - Client authenticates (`410` `PublicSrvLogin` sending hardcoded core version `'1.0.0.7'`, `FClientBuildVersion`, email, password, CDKey — `XLan.pas:3292-3309`).
  - Host creates a session (`412` in `CreateGame`, `XLan.pas:541-549`); joiners send `414` + `101` (`ConnectGame`, `XLan.pas:496-502`).
  - **No NAT traversal or direct P2P exists.** Every game packet (`1200`, `1110..1121`, `50`, `100..203`) from host or client is sent through `FPublicServerSocket` (`XLan.pas:2769-2779`) and relayed in userspace by GSC's central TCP server using `(Header.Sender, Header.Receiver)`. Because all players maintain outbound TCP connections to the relay, NATs are traversed passively at the cost of **2× latency, central relay bandwidth bottlenecks, and complete dependence on relay uptime**.
- **Direct LAN Mode (TCP Host + UDP Broadcast Discovery):**
  - Host listens on TCP port `31523` (`FServerSocket.Open`, `XLan.pas:425, 561`) and broadcasts Command `2` to `255.255.255.255:31524` via `FDiscoveryClient` (`XLan.pas:564-572`).
  - Clients broadcast Command `1` to `255.255.255.255:31524` (`RefreshServersList`, `XLan.pas:3054-3073`), expecting hosts to reply via `OnDiscoveryRead` (`XLan.pas:2997-3049`).
  - **Discovery Defect:** `TXLan.Create` instantiates `FDiscoveryServer := TIdUDPServer.Create(nil)` and assigns `DefaultPort := 31524` and `OnUDPRead := OnDiscoveryRead` (`XLan.pas:421-427, 1590`), **but `FDiscoveryServer.Active := True` is never called anywhere in `src/`**. Thus the Win64 `TIdUDPListenerThread` (`src/compat/IdUDPServer.pas:237-248`) is never spawned and UDP port `31524` is never bound!
- **HTTP (`src/game/XInternet.pas`):** `WinHTTPGet` (`XInternet.pas:13-74`, exposed to scripts as `HTTPGetData` and `HTTPGetPars` in `XDScriptLan.pas:2354-2387`) performs synchronous WinInet `InternetOpenUrl`/`InternetReadFile` calls directly on the main thread.
- **Steam (`XSteamApp.pas`, `steamwrap.pas`, `XDScriptSteamAPP.pas`, `XSteamStub64.pas`):**
  - `XSteamApp.pas` only loads `steamapp.dll` for 3 functions (`InitSteam`, `SteamTriggerAchievements`, `SteamClearAchievements`, `XSteamApp.pas:61-63`) and mutates x87 CW (`Set8087CW($133F)`, line 176).
  - `steamwrap.pas` loads `steamwrap.dll` into a **32-bit `Cardinal` `SteamWrapHandle`** (`steamwrap.pas:17, 573`, truncating 64-bit `HMODULE` handles!). While it resolves `SteamNetworking_*` (`steamwrap.pas:296-317, 848-869`) and `SteamMatchmaking_*` (`steamwrap.pas:318-374`), **none** of those are exposed in `XDScriptSteamAPP.pas:481-657` (only auth tickets, `SteamUser_IsBehindNAT`, friends, stats, DLC, and Workshop UGC).
  - `src/compat/XSteamStub64.pas` already implements PE architecture probing (`ProbeDllArchitecture`), `steamwrap64.dll` / `steam_api64.dll` loading, and clean offline fallback stubs, but does not yet provide SteamNetworkingSockets / Lobby transport stubs.

### 1.5 Replay Recording & Playback Format

Replays are embedded directly inside standard `OSWMap13` map/save streams (`src/game/XProject.pas:1090-1143, 1164-1215, 1772-1780, 1879-1884`):

```
[OSWMap13 Version String] + [32-byte MapId]
[GameMapSnapShotBegin .. Bitmap .. GameMapSnapShotEnd]
[GameMapRecordBegin]
  ├─ MapType: TXGameMapType (1 byte; gmtReplay = 2 at XProject.pas:1773)
  ├─ TXRecordManager.SaveToStream (src/game/XRecordManager.pas:2171-2193):
  │    ├─ FParserSelectRecordManager.SaveToBinStream(Stream)  (recursive [NameLen:i32][Name][ValLen:i32][Val][ChildCnt:i32]..., OSWSerializer.pas:1591-1606)
  │    ├─ FRecordedTime: Double (8 bytes — total recorded duration in speed-scaled ticks)
  │    ├─ FOptimizedPackage: Integer (4 bytes — quantization level 0/1/2)
  │    ├─ FPackedMinimum: Single (4 bytes — default -512.0)
  │    ├─ FPackedMaximum: Single (4 bytes — default +512.0)
  │    ├─ Reserved: 96 zero bytes (XRecordManager.pas:2182; skipped via Seek(96) on load at line 2157)
  │    ├─ Count: Integer (4 bytes — number of TXPackage frames)
  │    └─ For I := 0 to Count - 1:
  │         ├─ PacketTime: Single (4 bytes — packet FRecordedTime timestamp)
  │         └─ Packet Bytes: [TPackageHeader (14 B)][Payload (Header.Size B)]
[GameMapRecordEnd]
[GameMapBegin .. Initial Map / Generator Params / Players / Scripts .. GameMapEnd]
```

**Replay Playback (`XRecordManager.pas:283-296, 361-368`):** On load with `gmtReplay`, `FPlaybackTime := FRecordedTime; FRecordedTime := 0` (`XRecordManager.pas:2152-2156`). Each frame, `BeginFrame` increments `FRecordedTime` by `SpeedFactor * FDeltaTime`, and `EndFrame` executes all packets where `FRecordedTime >= Packet.FRecordedTime` (re-running the full `TagStatesChangedExecuteState` object loop per packet via `goto NextRecorded`).  
*Minor latent bug:* `TXPackage.WriteDataToStream` (`XRecordPackage.pas:762-767`) checks `Result := GetSize = Stream.Write(FData[0], GetSize + PackageHeaderSize)`, which always evaluates `False` because `Stream.Write` returns `GetSize + 14` (callers ignore the return value).

---

## 2. Root-Cause Analysis: Vanilla Lag Spikes, Lobby Disconnects & OOS Desyncs

### 2.1 Lag Spikes & Frame Freezes

| # | Severity | File & Lines | Root Cause Mechanism |
|---|---|---|---|
| **L1** | Critical | `XRecordPackage.pas:681-686`, `ScktComp.pas:617-627` | **Blocking send spin-loop on `WSAEWOULDBLOCK`:** On Windows (`$IFNDEF LINUX`), `WriteDataToSocket` loops `repeat Written := Socket.SendBuf(...); if Written = -1 then Written := 0; Dec(Remaining, Written); until (Remaining <= 0) or not Socket.Connected`. Whenever a peer's TCP window fills, `SendBuf` returns `-1`, stalling the caller indefinitely. Our Win64 `ScktComp.pas:617-626` mitigates 100% CPU burn with a 5 ms `select()`, which still stalls the main thread / `TSendDataThread` for 5 ms per iteration while blocking all other peers in the `for I := ActiveConnections - 1 downto 0` broadcast loop (`XLan.pas:2787-2793`). |
| **L2** | Critical | `XLan.pas:3449-3472` | **`TSendDataThread` busy-wait & main-thread `Synchronize` choke:** `Execute` runs `while not Terminated do if FPendingSends.Count > 0 then ...` with **no sleep or event wait**, burning 100% of one CPU core continuously even when idle. Worse, for **every single outgoing packet**, it calls `Synchronize(SafeDelete)` (`XLan.pas:3454`), forcing a full cross-thread round-trip into the main Win32 message loop, and `ChangePriority` (`XLan.pas:3465-3472`) elevates the busy-spinning thread up to `tpHighest` (`Priority := Count div 10 + tpNormal`) and never lowers it back to `tpLowest`. |
| **L3** | High | `XLan.pas:436, 875, 1643, 2727-2740`, `ScktComp.pas:886-900, 1223-1236` | **Nagle's algorithm (`TCP_NODELAY`) broken on Windows:** `PublicSrvEnter` calls `SetSockOptNoDelay(True)` immediately after non-blocking `FPublicServerSocket.Open` (`XLan.pas:874-875`); if `connect()` returned `WSAEWOULDBLOCK` or `Active` is checked before `FD_CONNECT`, or on direct LAN `ConnectGame` (`XLan.pas:515`, which **never** calls `SetSockOptNoDelay`), Nagle + Delayed ACK adds 40–200 ms stalls to every small Command `1200` packet. On Windows LAN hosts (`FServerSocket`), `TCP_NODELAY` is **never set** on accepted `TServerClientWinSocket` handles (only the Linux branch sets it in `OnSocketConnect`, `XLan.pas:1643`). |
| **L4** | High | `XRecordManager.pas:251-323, 371-372` | **TCP Head-of-Line (HoL) burst catch-up freezes:** One dropped TCP segment stalls the entire relay stream for 1–2 RTOs; when the segment is retransmitted, 10–30 queued Command `1200` packets arrive together. Client `EndFrame` drains ALL of them in one render frame via `goto NextQueued`, executing the entire `Space.FUniqueObjects` loop (`for I := ObjectCount - 1 downto 0`, `XRecordManager.pas:305-323`) once per queued packet—causing multi-second freezes in late-game 8-player battles with 10,000+ units. |
| **L5** | High | `XRecordManager.pas:162-165, 238, 244, 263, 267, 2197-2207` | **Unbounded replay RAM growth & send-thread buffer race:** Every non-empty frame packet sent or received is pushed onto `FRecordPackages` and held in RAM for the entire match (`0` disk streaming/flushing). Simultaneously, `SendFramePackageThreaded` passes the raw `FWriter` object pointer to `TSendDataThread` (`XLan.pas:2850, 3507`), which mutates `Header.Sender`/`Header.Receiver` in-place (`XRecordPackage.pas:678-696`) while the main thread stores or serializes the exact same object in `FRecordPackages`. |
| **L6** | Medium | `XPlayer.pas:4267-4289`, `XProject.pas:731-732` | **Pseudo-multithreaded `TXProgressPlayers` stutter:** Enabled automatically on `>= 4` logical cores (`XProject.pas:723-733`), `TXProgressPlayers.Execute` polls every `10 ms`, sleeps `1 ms` per player, and marshals `DoProgressSecondThread` **back onto the main thread** via `Synchronize(Progress)` (`XPlayer.pas:4281`). It provides zero true parallelism while injecting 10+ ms scheduling jitter into host AI/group ticks. |
| **L7** | Medium | `XInternet.pas:13-74` | **Synchronous WinInet main-thread stalls:** `WinHTTPGet` blocks the render/network thread during DNS lookup, TCP handshake, and HTTP body reads (up to `ConnectTimeout + ReceiveTimeout`). |
| **L8** | Medium | `XRecordPackage.pas:387-388, 771-775, 831-832, 936-937` | **Byte-by-byte serialization & OOM/overflow DoS:** `ReadBuffer`/`WriteBuffer` copy payloads 1 byte at a time in reverse Pascal loops instead of `Move`. `ReadDataFromSocket` passes untrusted 32-bit `Header.Size` straight to `Grow(GetSize)` (`SetLength(FData, Count * 2 + 14)`), with no upper bound—a corrupted or malicious packet with `Size >= $40000000` overflows 32-bit `Count * 2` or triggers instant `EOutOfMemory`. |

### 2.2 Lobby Disconnects, Session Drops & NAT Failures

| # | Severity | File & Lines | Root Cause Mechanism |
|---|---|---|---|
| **D1** | Critical | `XLan.pas:1716-1738, 2365, 2512, 2699`, `ScktComp.pas:856-882` | **No TCP keepalives & single-slot `FPendingServerEvent` overwrite:** Neither `ScktComp.pas` nor `XLan.pas` sets `SO_KEEPALIVE` / `SIO_KEEPALIVE_VALS`, so stateful home NAT/CGNAT routers silently drop idle lobby TCP connections after 60–300 s. In `OnSocketRead`, `FPendingServerEvent` is a single `Integer` (`XLan.pas:110`); if a ping test (`448`), checksum challenge (`485`), and reconnect (`422`) arrive in the same `while Packet.ReadDataFromSocket` drain loop (`XLan.pas:1708-1715`), the later packet **overwrites `FPendingServerEvent`**, dropping the earlier response and triggering a server-side ping-timeout or checksum kick! |
| **D2** | Critical | `XLan.pas:1622-1632` | **Indiscriminate `TerminateGame(0)` on any socket error:** `TXLan.OnSocketError` calls `TerminateGame(0)` on *any* error event (`eeSend`, `eeReceive`, transient peer error on a host with 7 other healthy clients!) whenever `FCustErrHandler = False`. A single client error on a LAN host tears down the entire match for all players. |
| **D3** | Critical | `XLan.pas:2850, 2870, 3455`, `ScktComp.pas:1002-1025` | **`TSendDataThread` use-after-free on client disconnect:** `SendDataThreadedFrom` enqueues raw `TCustomWinSocket` pointers into `FUpdateThread.FPendingSends`. When a client disconnects, `TServerClientWinSocket.Close` (`ScktComp.pas:1020-1024`) frees the socket object immediately (or at end of dispatch), leaving queued `TSendData.Socket` entries dangling—causing Access Violations when `TSendDataThread.Execute` calls `WriteDataToSocket`. |
| **D4** | High | `XLanCommands.pas:94-110`, `XLan.pas:421-433, 1652, 1680` | **Broken LAN discovery & IPv4-as-ClientID collisions:** `FDiscoveryServer.Active` is never enabled; `XLanCommands` initialization resolves `gethostbyname(gethostname)` once at startup with no nil guard on `h_addr_list^` and picks an arbitrary NIC (often Docker/WSL/VPN virtual adapters). Using 32-bit IPv4 `S_addr` as `Client.ID` causes ID collisions and disconnect misrouting (`GetClientInfoByID(RemoteAddr.sin_addr.S_addr)`, `XLan.pas:1680`) behind NAT/VPNs or when running two test instances on `127.0.0.1`. |
| **D5** | High | `XLan.pas:846-862, 1716-1728` | **No mid-game snapshot resync on reconnect:** `PublicSrvReconnect` / `PublicSrvReconnectBySID` re-authenticates and sends `ConnectGame` (`414` + `101`), which only restores lobby membership (`201`). There is no mechanism to transfer current world state or replay delta log to a reconnecting peer, so any brief TCP drop permanently removes the player from an active match. |
| **D6** | Medium | `XInternet.pas:48-54, 69-70` | **Chunked HTTP failure & inverted handle cleanup:** `WinHTTPGet` aborts whenever `HTTP_QUERY_CONTENT_LENGTH` is absent (`ContentLength < 1`), failing against modern HTTP/1.1 `Transfer-Encoding: chunked` endpoints, and closes the parent `Internet` handle before closing child `Request`. |

### 2.3 Out-of-Sync (OOS) Desyncs

| # | Severity | File & Lines | Root Cause Mechanism |
|---|---|---|---|
| **S1** | Critical | `XRecordManager.pas:1210-1223` vs `1931-1935` | **Confirmed wire-protocol corruption in `rmsaStackString`:** `ActionRecordSynchStackString` encodes strings with `WriteString` (**2-byte `Word` length**, `XRecordPackage.pas:1028-1037`), whereas `ActionExecuteSynchronization` decodes them with `ReadShortString` (**1-byte `Byte` length**, `XRecordPackage.pas:497-508`). Any synchronized string stack variable misaligns the packet stream by 1 byte, causing `ActionExecuteSynchronization` to read garbage opcodes, fail with `Result := False`, and drop all remaining actions in that Command `1200` packet! |
| **S2** | Critical | `OSWCadencer.pas:645-646`, `XProject.pas:602`, `XPlayer.pas:2717-2718, 2732` | **Uncoordinated variable `DeltaTime` drift:** Host and clients advance unit locomotion (`FObjectPartition.DoProgress`), track interpolation (`XTrackPoint`), and scheduled delays (`DoProgressDelayExecutes`) at their own local frame rates (`FDeltaTime`). A 30 FPS client and 144 FPS host integrate different step counts and floating-point rounding trajectories; scheduled states (`Obj.FScheduledDelay <= 0`, `XPlayer.pas:2737`) fire on different frames relative to host updates. |
| **S3** | Critical | `XRecordManager.pas:298-309, 1785-1791`, `XSpacePartition.pas:5213-5216` | **`FUniqueID` slot-recycling cascade (`FUniqNullIndex`):** `EndFrame` sets `Space.FUniqNullIndex` to the lowest `nil` slot in `Space.FUniqueObjects`. If an object is destroyed one frame earlier/later on a client than on the host (due to S2 or dropped `rmsaStackString`), the next spawned unit/projectile receives a **different `FUniqueID`** on host vs. client. Every subsequent `ActionReadGameObject` referencing that ID either mutates the wrong unit or hits `GameObject = nil` -> `DoOnLanInvalidSynch` (`leInvalidSynch`). |
| **S4** | High | `XRecordManager.pas:468-518, 662-673, 927-941, 1417-1434`, `OSWGeometry.pas:9141-9155` | **Asymmetric lossy 16-bit quantization & clamping:** With default `FOptimizedPackage = 1`, `FPackedMinimum = -512`, `FPackedMaximum = 512` (`XRecordManager.pas:122-124`), positions/angles are quantized to 16 bits (`step = 1024/65535 ≈ 0.015625`) and **clamped** to `[-512, 512]`. Critically, the **host keeps unquantized 32-bit `Single` values locally** while clients apply the quantized values (plus `TerrainRayCast` + `3.25` Y-offset on decode, `XRecordManager.pas:1433-1434`), guaranteeing micro-divergence on large maps or long-running formations. |
| **S5** | High | `XLan.pas:1065-1078`, `XRecordManager.pas:373, 2372-2378, 2403-2408`, `XProject.pas:3016-3025` | **Zero runtime simulation-state checksum:** The only checksum in vanilla (`Cmd 484/485/486`) hashes static script source text (`SMLCodeMD5Checksum`). Desyncs go completely undetected until a missing `ObjectID` triggers `leInvalidSynch` minutes later, making root-cause triage impossible. |
| **S6** | High | `XRecordPackage.pas:169-186`, `XLanManager.pas:153-160`, `XRecordManager.pas:230-265` | **Asymmetric locking & thread-unsafe package pool:** `DoLanClientRead` acquires `FGameLock` before pushing to `FQueuedPackages`, but `EndFrame` pops/clears `FQueuedPackages` **without acquiring `FGameLock`**. Global `PackageWriters` (`CreatePackage`/`FreePackage`) has zero synchronization, risking pool corruption if any non-main thread (`IdUDPServer` threaded mode or worker) touches packets. |
| **S7** | Medium | `XPlayer.pas:4267-4289` | **Asynchronous `TXProgressPlayers` execution order:** Because `TXProgressPlayers` wakes on a `10 ms` OS timer and injects `Synchronize(Progress)` whenever `Application.ProcessMessages` runs (including *inside* `TOSWCadencer.Progress`, `OSWCadencer.pas:620`, or modal message dispatch), host AI/group state machines can fire mid-frame at non-deterministic points relative to `EndFrame`. |
| **S8** | Medium | `OSWGeometry.pas:7020-7031, 9141-9155`, `XSteamApp.pas:176`, `steamwrap.pas:1609` | **Cross-architecture x87 vs. SSE2 math divergence:** Detailed in Section 3.4 below. |

---

## 3. Concrete Win64 Modernization Roadmap

All new engine modules belong under `src/engine_ext/` following the dual-compiler (`{$IFDEF FPC}{$MODE DELPHI}{$H+}{$ENDIF}`, zero external runtime dependencies, built-in self-test) architecture established by `src/engine_ext/XPathfindMT.pas` and `src/engine_ext/XModBridgeAPI.pas`.

### 3.1 Integrating `XDesyncInspector.pas` Per-Tick Checksums

Create **`src/engine_ext/XDesyncInspector.pas`** as a lightweight, deterministic, zero-allocation-per-tick state fingerprinter and divergence investigator.

#### 3.1.1 Hierarchical Domain Checksum Design
Rather than a single opaque hash (which only tells you *that* a desync happened), compute a **256-bit hierarchical digest** per simulation tick using deterministic FNV-1a 64-bit / splitmix64 mixing over canonical integer/IEEE-754 bit representations:

```pascal
type
  TDesyncDomainHashes = packed record
    UnitsHash: UInt32;       // Live TXGameObjects sorted by FUniqueID (ID, OwnerIdx, GroupIdx,
                             //   QuantizedPosX/Z, StatesTagDirect, MoveCurrentIndex, Active)
    GroupsHash: UInt32;      // All TXPlayer.FGroups (PlayerIdx, GroupIdx, Count, Pos/TargetPos bits, FRandomSeed)
    PlayersHash: UInt32;     // All TXPlayers (PlayerIdx, ControlMode, FRandomSeed, FProgressCounter, ScheduledCount)
    RngAndTimeHash: UInt32;  // AnimationRandomKey, FRecordedTime quantized ms, TXDateTimeManager.FDateTime bits
    SpaceIdsHash: UInt32;    // FUniqueObjects.Count, FUniqNullIndex, live-slot bitset hash
    CommandsHash: UInt32;    // Rolling hash of all Cmd 1200 action bytes executed during this tick
  end; // 24 bytes

  TTickChecksumRecord = packed record
    SimTick: UInt32;         // Monotonic fixed-step tick index
    MasterHash: UInt64;      // 64-bit fold of all 6 domain hashes + PrevMasterHash
    Domains: TDesyncDomainHashes;
    Flags: UInt32;           // Bit 0: Win64, Bit 1: FixedStep, Bit 2: HostAuthoritative
  end; // 40 bytes exact on Win32 & Win64
```

- **Canonical Float Hashing (Win32 <-> Win64 safe):** Before hashing any `Single` coordinate or angle, normalize `-0.0` to `+0.0` and quantize to fixed integer grid units (`Int32(Trunc(V * 64.0))` for world coordinates, `Int32(Trunc(Angle * 1024.0))` for radians), avoiding false positives from 1-ULP SSE2 vs. x87 noise while catching real gameplay drift within 1/64th of a world unit.
- **Rolling History Ring Buffer:** Maintain a fixed 128-tick ring buffer (`array[0..127] of TTickChecksumRecord`, ~5 KB RAM) plus a lightweight per-tick entity summary ring for the last 8 ticks.

#### 3.1.2 Wire Protocol & Hook Points
Add three backward-compatible command IDs (only negotiated when `ProtocolVersion >= 200003` or `CAP_DESYNC_INSPECTOR` flag is set):

| Cmd ID | Direction | Payload | Purpose |
|---:|---|---|---|
| `1210` | Host <-> Clients | `TTickChecksumRecord` (40 B) | Sent every `N` ticks (default `N = 1` in debug/CI, `N = 5` in ranked multiplayer -> 8 bytes/tick = **240 B/s** at 30 Hz!). |
| `1211` | Peer -> Host | `DivergedTick: UInt32; DomainMask: UInt32` | Triggered immediately on first `MasterHash` mismatch; requests detailed snapshot of the offending domain(s). |
| `1212` | Host -> Peer | Chunked deterministic entity/group diff | Binary + JSON diagnostic dump saved to `logs/desync_<MatchID>_tick<N>.json` identifying the **exact first diverged tick, subsystem, and `TXGameObject.FUniqueID`**. |

- **Engine Hook Integration:**
  - Call `XDesyncInspector.OnTickComplete(SimTick, Project)` at the end of `TXRecordManager.EndFrame` (`src/game/XRecordManager.pas:375`) right after `DoRequestToDestroy` and before resetting `FReplayPass := rmFrameBegin`.
  - In `rgmReplay` mode (`XRecordManager.pas:283-296`), optionally emit/compare `TTickChecksumRecord` per tick against an embedded or sidecar `.tickhash` golden file—turning every saved replay into an automated **Win32 vs. Win64 determinism regression test**!
  - Expose read-only inspection metrics to `XModBridgeAPI.pas` (`C3_BRIDGE_MAGIC`) and `XDScriptLan.pas` (`LanGetLastSyncTick`, `LanGetDesyncDomainMask`) without altering vanilla script signatures.

### 3.2 Fixed-Timestep Simulation & Adaptive Input-Delay Smoothing

To eliminate both variable-`DeltaTime` desyncs (S2) and TCP burst freezes (L4):

1. **Decouple Fixed Simulation Tick from Variable Render FPS:**
   - Introduce an opt-in fixed-step accumulator in `TXProject` / `OSWCadencer` (`FIXED_SIM_HZ = 30`, `FIXED_DT = 1.0 / 30.0`, configurable `[Netcode] SimTickHz=30`) enabled automatically whenever `FGameMode in [rgmLan, rgmReplay]` and `ProtocolVersion >= 200003`.
   - Disable `TXProgressPlayers` (`SetProgressPlayersThread(False)`, `XProject.pas:2817`) during `rgmLan` and `rgmReplay` so host AI/group state machines execute deterministically inside the main fixed-step loop instead of racing via `Synchronize` (eliminates L6 & S7).
   - Keep `XDisplayModern.pas` rendering at native 60/144/240 Hz with visual camera/animation interpolation between ticks.
2. **Tick-Stamped Frame Packages (Command `1201`):**
   - Wrap Command `1200` action payloads with a 12-byte tick header: `SimTick: UInt32`, `AckTick: UInt32`, `HostTimeMs: UInt32` (falling back seamlessly to raw Command `1200` when paired with a legacy `200002` peer).
3. **Adaptive Input-Delay & Client Jitter-Buffer Controller (`TAdaptiveNetPacer`):**
   - Measure per-peer RTT via embedded `AckTick` echoes (or dedicated 12-byte ping/pong every 250 ms) using RFC 3550 EWMA smoothing:
     $$\text{SRTT}_{k} = \frac{7}{8}\text{SRTT}_{k-1} + \frac{1}{8}\text{RTT}_{k}, \qquad \text{RTTVAR}_{k} = \frac{3}{4}\text{RTTVAR}_{k-1} + \frac{1}{4}\left|\text{RTT}_{k} - \text{SRTT}_{k}\right|$$
   - Compute target command input delay (in simulation ticks) with hysteresis:
     $$D_{\text{target}} = \operatorname{clamp}\!\left(\left\lceil\frac{\text{SRTT}/2 + 2\cdot\text{RTTVAR}}{\text{TickMs}}\right\rceil + 1,\; 2,\; 12\right)$$
     - **Fast ramp-up:** Increase `D_active` after 3 consecutive ticks of buffer underflow (prevents micro-stalls on Wi-Fi/LTE jitter).
     - **Slow decay:** Decrease `D_active` by 1 tick only after 150 consecutive stable ticks (5 s at 30 Hz) with headroom `>= 1.5` ticks (prevents oscillation).
   - **Smooth Client Catch-Up (replacing `goto NextQueued` freezes):**
     - Instead of draining all `FQueuedPackages` in one frame (`XRecordManager.pas:371-372`), hold packets in a tick-indexed jitter buffer of depth `D_active`.
     - If buffer depth is `D_active + 1..3`, speed up local tick cadence subtly (`1.03x..1.08x` via `OSWCadencer` accumulator) for invisible catch-up; cap hard catch-up to at most **2 simulation ticks per render frame** so the UI and camera remain responsive even after a 500 ms network hiccup.
4. **Replace `TSendDataThread` & Fix Non-Blocking I/O:**
   - Replace the busy-wait spin loop (`XLan.pas:3449-3461`) with a `TEvent` / Win32 `CreateEvent` + `WaitForMultipleObjects` queue protected by a `TCriticalSection`—**zero `Synchronize` calls**, **0% idle CPU**.
   - Deep-copy or reference-count outgoing packet bytes (`TBytes`) at enqueue time so `Header.Sender`/`Header.Receiver` mutation never races with `FRecordPackages` (fixes L5).
   - Replace raw `TCustomWinSocket` pointers in `TSendData` with `(SocketGenID: UInt64)` tokens validated under lock before `send()`, eliminating use-after-free crashes on disconnect (fixes D3).
   - Port the Linux non-blocking partial-send queue (`CreateSendingPackage` / `OnCanSend` / `FD_WRITE`, `XRecordPackage.pas:687-694`, `XLan.pas:1743-1767`) to Windows `ScktComp.pas`, removing the Windows `WSAEWOULDBLOCK` spin-loop (fixes L1).
   - Apply `TCP_NODELAY = 1` inside `TClientWinSocket.HandleSocketMessage(FD_CONNECT)` and `TServerWinSocket.HandleSocketMessage(FD_ACCEPT)` (`ScktComp.pas:935, 1230`), plus `SIO_KEEPALIVE_VALS` (`keepalivetime = 15000 ms`, `keepaliveinterval = 3000 ms`) (fixes L3 & D1).
   - Stream `FRecordPackages` asynchronously to a temporary disk file (`.local/replay_spool.tmp` or user temp dir) in 256 KB chunks rather than pinning every match packet in RAM forever (fixes L5).

### 3.3 Optional UDP Hole-Punching / Relay Transport & LAN Discovery Modernization

Introduce a clean transport interface **`IXNetTransport`** (`src/engine_ext/XNetTransport.pas`) beneath `TXLan` so `XLanManager` and `XRecordManager` remain agnostic to the underlying wire transport:

```
                   ┌───────────────────────────────────────┐
                   │     TXLan / IXNetTransport Facade     │
                   └───────┬──────────────┬────────────────┘
            ┌──────────────┘              │                └──────────────────┐
            ▼                             ▼                                   ▼
  ┌───────────────────┐     ┌──────────────────────────┐       ┌──────────────────────────┐
  │ TTcpTransport     │     │ TUdpPunchTransport       │       │ TSteamNet64Transport     │
  │ (Legacy / LAN v1) │     │ (Direct P2P + Relay v2)  │       │ (Optional steam_api64)   │
  │ • Hardened        │     │ • WinSock2 SOCK_DGRAM    │       │ • ISteamNetworkingSockets│
  │   ScktComp Win64  │     │ • 2-channel reliable ARQ │       │   (Valve SDR relay,      │
  │ • FD_WRITE queue  │     │   (Ch0: reliable-ordered │       │    zero IP exposure,     │
  │ • TCP_NODELAY +   │     │    Ch1: unreliable ping) │       │    automatic NAT bypass) │
  │   Keepalive       │     │ • RFC 5389 STUN probe +  │       │ • Wired via              │
  │ • 100% compatible │     │   UDP hole-punching      │       │   XSteamStub64.pas       │
  │   with vanilla    │     │ • Auto-fallback to       │       │ • Graceful fallback to   │
  │   Win32 peers     │     │   community UDP/TCP relay│       │   TUdpPunch/TTcp offline │
  └───────────────────┘     └──────────────────────────┘       └──────────────────────────┘
```

#### Concrete Transport Upgrades
1. **LAN Discovery & Identity Fix (Immediate Win):**
   - Activate `FDiscoveryServer.Active := True` (`XLan.pas:427`) when entering the LAN browser or hosting (`CreateGame`), and deactivate cleanly in `TerminateGame` / `Destroy`.
   - Replace `gethostbyname(gethostname)` (`XLanCommands.pas:94-110`) with Win32 `GetAdaptersAddresses(AF_INET, ...)` to enumerate all active non-loopback IPv4 interfaces and broadcast discovery packets on each subnet's directed broadcast address in addition to `255.255.255.255`.
   - Decouple `TXLanClientInfoBase.ID` from IPv4 `S_addr` when `ProtocolVersion >= 200003`: host assigns monotonic `UInt32` peer IDs (`1, 2, 3...`) in Command `201`, eliminating NAT/VPN/localhost IP collisions (fixes D4).
2. **Optional UDP Hole-Punching + Relay (`TUdpPunchTransport`):**
   - **Zero-HoL Reliability:** Implement a compact, dual-compiler reliable-UDP framing layer (12-byte UDP header: `Magic[2]`, `SessionToken[2]`, `Channel[1]`, `Flags[1]`, `Seq[2]`, `Ack[2]`, `AckBits[2]`, MTU-capped at `1200` bytes to avoid IPv4/IPv6 fragmentation) with selective ACK + fast retransmit (2 dup-ACKs) and pacing.
   - **NAT Traversal Flow:**
     1. Both host and joiner send a 20-byte RFC 5389 STUN Binding Request from their bound game UDP socket to discover their public `(MappedIP, MappedPort)` and NAT mapping behavior (Endpoint-Independent vs. Symmetric).
     2. Peers exchange candidate endpoints `(LocalIP:Port, MappedIP:Port)` via the lobby server (new Command `488` or session parser `443/444`) or an out-of-band join code.
     3. Simultaneous UDP punch bursts (10 packets at 50 ms intervals, HMAC-tagged with `SessionToken`) open pinholes through Cone/Address-Restricted/Port-Restricted NATs (~80–85% direct success rate).
     4. If punch fails after 1,500 ms (e.g., dual Symmetric NAT / CGNAT), transparently route UDP packets through a stateless community UDP relay (or fall back to `TTcpTransport` / Valve SDR via `steam_api64.dll`), keeping the exact same `TXPackage` stream above the transport layer.
3. **Async HTTP (`XInternet.pas`):**
   - Fix `WinHTTPGet` to support chunked responses (read until `BytesRead = 0`, enforcing `MaxFileSize` dynamically on accumulated bytes rather than rejecting `ContentLength < 1`), close `Request` before `Internet`, and provide an async worker option so lobby news/stats fetches never hitch the game loop.

### 3.4 32-bit <-> 64-bit Cross-Play Wire-Format Verification

#### 3.4.1 Empirically Verified Wire Type Matrix (Delphi 7.1 Win32 vs. FPC 3.2.2 Win64 `-Mdelphi`)

Compiled and executed with both `decomp/recovered/tools/Delphi71/bin/DCC32.EXE` (Win32) and `.local/fpc64/fpc/3.2.2/bin/x86_64-win64/ppcx64.exe -Mdelphi` (Win64) during this audit:

| Wire-Serialized Type | Source Location | Delphi 7.1 (Win32) | FPC 3.2.2 `-Mdelphi` (Win64) | Parity |
|---|---|---:|---:|---|
| `TPackageHeader` (`packed record`) | `XRecordPackage.pas:12-17` | 14 B | 14 B | **MATCH** |
| `TAuthenticationResult` (enum) | `XLanCommands.pas:6-7` | 1 B | 1 B | **MATCH** |
| `TServerClientStates` (set of 4) | `XLanCommands.pas:22` | 1 B | 1 B | **MATCH** |
| `TXLanClientMode` / `TXLanClientState` | `XLanManager.pas:8-9` | 1 B / 1 B | 1 B / 1 B | **MATCH** |
| `TXRecordManagerAction` (enum of 13) | `XRecordManager.pas:10-12` | 1 B | 1 B | **MATCH** |
| `TXRecordManagerObject` / `CustAction` / `SynchAction` | `XRecordManager.pas:13-16` | 1 B / 1 B / 1 B | 1 B / 1 B / 1 B | **MATCH** |
| `TXGameObjectTagUpdates` (set of 5) | `XGameObject.pas:10-11` | 1 B | 1 B | **MATCH** |
| `TXGridFormat` (enum of 5) | `XTypes.pas:51` | 1 B | 1 B | **MATCH** |
| `TXGridDefragModes` (set of 4) | `XGameObjectsGrid.pas:7-8` | 1 B | 1 B | **MATCH** |
| `Integer` / `Single` / `Boolean` / `TDateTime` | System RTL | 4 / 4 / 1 / 8 B | 4 / 4 / 1 / 8 B | **MATCH** |
| `TAffineVector` / `TPackedAffineVector` | `OSWGeometry.pas` | 12 B / 6 B | 12 B / 6 B | **MATCH** |
| `TOSWParserStruct` binary stream | `OSWSerializer.pas:1591-1631` | `i32` len + UTF8/ANSI + `i32` count | Identical | **MATCH** |

> [!IMPORTANT]
> To guard against accidental compiler-flag drift (e.g., `-Z4` or `{$PACKSET 4}`), add compile-time `{$IF SizeOf(...) <> N}{$MESSAGE FATAL ...}{$ENDIF}` assertions (or a startup `VerifyNetWireABI` self-check) covering every row above, and convert all `WriteBuffer(EnumOrSet, SizeOf(...))` call sites to explicit `WriteByte(Byte(...))` / `ReadByte` for unambiguous wire widths.

#### 3.4.2 Non-Size Cross-Play Hazards (Must Fix for 32-bit <-> 64-bit Interop)

Even though all 18 primitive sizes match, **five semantic differences** will break Win32 <-> Win64 cross-play if left unfixed:

1. **Buggy `rmsaStackString` Length Prefix (`XRecordManager.pas:1220` vs `1934`):**
   - Must align both sides to `WriteString`/`ReadString` (or `WriteShortString`/`ReadShortString` when negotiating legacy `ProtocolVersion = 200002` with unpatched Win32 retail clients).
2. **64-bit Script Handle & Register Truncation (`XRecordManager.pas:1262-1269`, `XDScriptLan.pas:681, 1450, 1559, 1567, 2378`):**
   - `ActionRecordSynchRegisterInt` casts `Integer(gIntRegister0..7)` (32-bit on wire). If a script passes a 64-bit pointer in `gIntRegister*` or uses `DScriptLanSelectParser` (`Result := PtrInt(FActiveParser)` truncated to 32-bit `Integer`), Win64 crashes on high-memory allocations (> 4 GB).
   - **Fix:** Route all `XDScriptLan.pas` parser/object handles through the 32-bit `TScriptHandleTable` specified in `docs/SCRIPT_VM_X64_AUDIT.md` (Phase 0), ensuring handles are always dense 32-bit IDs identical in width to Win32, while never transmitting raw memory pointers over the wire.
3. **x87 (80-bit) vs. SSE2 (32/64-bit) Floating-Point & Rounding Divergence:**
   - **Quantization (`OSWGeometry.pas:7020-7031, 9141-9155`, `XRecordPackage.pas:984-996`):** Win32 Delphi 7 computes `F := (Value - Min) / (Max - Min); Round(F * 65535)` with 80-bit x87 intermediates and `FLD / FISTP` (round-to-nearest-even under `Set8087CW($133F)` set by `XSteamApp.pas:176` & `steamwrap.pas:1609`). Win64 FPC computes in 32-bit SSE2 `Single` + `System.Round`.
   - **Transcendentals (`XRecordManager.pas:1437-1438`):** `Sin(Angle)` and `Cos(Angle)` use x87 `FSIN`/`FCOS` on Win32 vs. FPC SSE2 software approximation on Win64.
   - **Host-Client Quantization Asymmetry (S4):** Even Win32 <-> Win32 diverges because the host keeps full-precision floats locally while clients receive 16-bit packed values.
   - **Fix:**
     - Enforce identical IEEE-754 round-to-nearest-even + masked exceptions in Win64 SSE2 `MXCSR` (`SetMXCSR($1F80)` at startup, mirroring `Set8087CW($133F)`).
     - In `Flt32ToFlt16` / `WritePackedFloat`, perform intermediate math in `Double` (`Double(Value - MinValue) / Double(MaxValue - MinValue) * 65535.0`) + explicit deterministic round-half-to-even (`Floor(x + 0.5)` / IEEE nearest-even) and **apply the unpacked quantized value back on the host too** when `FOptimizedPackage > 0` (or default `FOptimizedPackage = 0` for `ProtocolVersion >= 200003` where 32-bit `Single` floats fit easily in modern broadband budgets!).
     - Use a deterministic polynomial/LUT `DetSin`/`DetCos` (shared identically on Win32 & Win64) for `ActionExecuteGameObjectTrackPoint` and simulation movement.
4. **Steam Handle & ABI Safety (`steamwrap.pas:17, 573`, `XSteamApp.pas:31`):**
   - `steamwrap.pas:17` declares `SteamWrapHandle: Cardinal` (32-bit), which truncates Win64 `HMODULE` handles. Route Win64 builds through `XSteamStub64.pas` (`THandle`) so `SteamWrap` never corrupts module handles or loads PE32 DLLs (`ERROR_BAD_EXE_FORMAT`).
5. **Protocol Capability Negotiation (`XLan.pas:340`):**
   - Keep `TXLanServerInfoBase.ProtocolVersion = 200002` as the legacy baseline for unpatched Win32 retail interoperability.
   - Introduce `ProtocolVersion = 200003` (carrying a 32-bit `CapabilityFlags` mask in extended handshake Command `101`/`201` trailer or `FServerInfo`):
     - `CAP_FIXED_STEP_30HZ` (`$0001`)
     - `CAP_DESYNC_INSPECTOR` (`$0002`)
     - `CAP_TICK_FRAMING_1201` (`$0004`)
     - `CAP_UNQUANTIZED_FLOATS` (`$0008`)
     - `CAP_UDP_PUNCH_TRANSPORT` (`$0010`)
     - `CAP_SESSION_PEER_IDS` (`$0020`)
   - When a `200003` Win64 client joins a legacy `200002` Win32 host (or vice versa), it automatically negotiates `200002` compatibility mode while keeping local safety fixes (non-blocking send queue, `TCP_NODELAY`, `MAX_PACKET_SIZE`, crash-safe socket tokens) active!

---

## 4. Phased Implementation Plan & Verification Gates

| Phase | Deliverables | Key Files Touched (Future Implementation) | Exit / Verification Gate |
|---|---|---|---|
| **Phase 0: Stability & Wire-Safety Hotfixes** | Fix `rmsaStackString` mismatch; add `MAX_PACKET_SIZE` (4 MB) bounds check + `Move`-based `ReadBuffer`/`WriteBuffer`; replace `TSendDataThread` spin-loop with event-driven queue + deep-copied buffers + socket generation tokens; set `TCP_NODELAY` & `SIO_KEEPALIVE_VALS` on `FD_CONNECT`/`FD_ACCEPT`; port `FD_WRITE` send queue to Windows `ScktComp.pas`; fix `FPendingServerEvent` bitmask/queue; activate `FDiscoveryServer` + multi-NIC LAN broadcast; fix `XInternet.WinHTTPGet` chunked transfer. | `XRecordPackage.pas`, `XRecordManager.pas`, `XLan.pas`, `XLanCommands.pas`, `ScktComp.pas`, `XInternet.pas` | Dual-build PASS (`DCC32` + `ppcx64`); 2-instance loopback LAN stress test (10,000 packets, artificial packet loss/throttling, abrupt peer kill): **0% idle CPU on send thread, 0 AVs, 0 OOMs**. |
| **Phase 1: `XDesyncInspector.pas` & Cross-Arch Replay CI Gate** | Implement `src/engine_ext/XDesyncInspector.pas` (6-domain FNV-1a/xxHash64 digest, 128-tick ring, Cmd `1210/1211/1212`, JSON divergence dump, built-in self-test); wire hook in `XRecordManager.EndFrame`; add compile-time wire-ABI `SizeOf` checks; fix `SetMXCSR($1F80)` + deterministic quantization/trig; stream `FRecordPackages` to disk spool; integrate `TScriptHandleTable` for `XDScriptLan.pas`. | `src/engine_ext/XDesyncInspector.pas` (new), `XRecordManager.pas`, `OSWGeometry.pas`, `XDScriptLan.pas` | Record a 15-minute 4-player skirmish replay on **Win32 `cossacks.exe`**, replay on **Win64 `cossacks64.exe`** (and reverse): **100% tick-by-tick `MasterHash` match** across all ticks; synthetic 1-unit HP mutation triggers `Cmd 1211` and pinpoints the exact `FUniqueID` on tick `T`. |
| **Phase 2: Fixed-Timestep (`30 Hz`) & Adaptive Input-Delay Smoothing** | Add `ProtocolVersion = 200003` capability negotiation; add fixed `30 Hz` accumulator in `OSWCadencer` / `TXProject` for `rgmLan`/`rgmReplay`; disable `TXProgressPlayers` in MP/replay; add Command `1201` tick-stamped frames + `TAdaptiveNetPacer` jitter buffer (EWMA `SRTT`/`RTTVAR`, `D_active in [2..12]`, `1.03x..1.08x` smooth catch-up, max 2 sim ticks/render frame). | `OSWCadencer.pas`, `XProject.pas`, `XLan.pas`, `XLanManager.pas`, `XRecordManager.pas`, `src/engine_ext/XNetPacer.pas` (new) | Simulated WAN test via Clumsy/netem (**120 ms RTT, ±40 ms jitter, 2% packet loss**): zero multi-second catch-up freezes, 99th-percentile render frame time `< 25 ms`, zero `leInvalidSynch` events over 60-minute match. |
| **Phase 3: Optional UDP Hole-Punching, Relay & SteamNetworking64** | Extract `IXNetTransport` (`src/engine_ext/XNetTransport.pas`); implement `TUdpPunchTransport` (2-channel reliable UDP + RFC 5389 STUN + simultaneous punch + stateless UDP relay fallback); optionally wire `ISteamNetworkingSockets` through `XSteamStub64.pas` when `steam_api64.dll` is present; add mid-game snapshot+delta reconnect (`PublicSrvReconnect` recovery). | `src/engine_ext/XNetTransport.pas` (new), `XLan.pas`, `XSteamStub64.pas`, `steamwrap.pas` | Direct P2P connection established across two distinct NATs without port forwarding; automatic relay fallback under simulated Symmetric NAT within `<= 1.5 s`; Win32 `200002` peer seamlessly falls back to `TTcpTransport`. |
