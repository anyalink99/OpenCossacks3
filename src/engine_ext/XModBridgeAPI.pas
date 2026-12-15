unit XModBridgeAPI;

{******************************************************************************
  Cossacks 3 Native Modding & External AI (c3ai) Bridge API
  =========================================================
  Dual-compiler clean unit:
    - Free Pascal 3.2.2 (x86_64-win64, -Mdelphi)
    - Borland Delphi 7.1 (DCC32.EXE, Win32)

  Provides:
    1. Fixed-width, 8-byte aligned C-ABI structs for native DLL mods
       (Rust / C++ / Python ctypes / Pascal) on Win64 and Win32.
    2. Real Windows Named Pipe JSON-Line RPC server
       (\\.\pipe\cossacks3_ai_bridge) running on a background worker thread
       with double-buffered state snapshots and a validated command queue.
    3. Command Validation & Determinism Guard (ownership, map bounds, finite
       float checks, replay read-only lock, network-mode guard, rate limits,
       rolling deterministic command-stream hash).
    4. Native plugin registry & DLL loader (C3Mod_QueryInfo/Init/OnTick/Shutdown).
    5. Live round-trip self-test (C3BridgeRunSelfTest).
******************************************************************************}

{$IFDEF FPC}
  {$MODE DELPHI}
  {$H+}
{$ELSE}
  {$H+}
{$ENDIF}

interface

uses
  Windows, SysUtils, Classes;

{$IFNDEF FPC}
type
  Int8 = ShortInt;
  UInt8 = Byte;
  Int16 = SmallInt;
  UInt16 = Word;
  Int32 = LongInt;
  UInt32 = LongWord;
  PtrInt = LongInt;
  PtrUInt = LongWord;
{$ENDIF}

const
  // Wire & ABI identification
  C3_BRIDGE_MAGIC                = $47423343; // 'C3BG' little-endian
  C3_BRIDGE_ABI_VERSION          = 1;
  C3_BRIDGE_PROTOCOL_VERSION     = 1;
  C3_BRIDGE_DEFAULT_PIPE         = '\\.\pipe\cossacks3_ai_bridge';

  // Capacity & structural limits
  C3_MAX_PLAYERS                 = 8;
  C3_MAX_RESOURCES               = 6;
  C3_MAX_UNIT_HANDLES_PER_CMD    = 64;
  C3_MAX_SNAPSHOT_UNITS          = 512;
  C3_CMD_QUEUE_CAPACITY          = 1024;
  C3_MAX_PLUGINS                 = 32;
  C3_MAX_JSON_LINE_BYTES         = 65536;
  C3_PIPE_IO_BUFFER_SIZE         = 65536;
  C3_MAX_SCHEDULE_AHEAD_TICKS    = 600; // 10 seconds at 60Hz

  // Header flags
  C3_HDR_FLAG_NONE               = $00000000;
  C3_HDR_FLAG_WIN64              = $00000001;
  C3_HDR_FLAG_REPLAY_SAFE        = $00000002;

  // Game modes
  C3_GAMEMODE_MENU               = 0;
  C3_GAMEMODE_SKIRMISH           = 1;
  C3_GAMEMODE_CAMPAIGN           = 2;
  C3_GAMEMODE_MULTIPLAYER        = 3;
  C3_GAMEMODE_REPLAY             = 4;

  // Player control modes
  C3_CTRL_NONE                   = 0;
  C3_CTRL_HUMAN                  = 1;
  C3_CTRL_BUILTIN_AI             = 2;
  C3_CTRL_EXTERNAL_AI            = 3;

  // Player flags
  C3_PLAYER_FLAG_ACTIVE          = $00000001;
  C3_PLAYER_FLAG_ALIVE           = $00000002;
  C3_PLAYER_FLAG_AI_CONTROLLED   = $00000004;
  C3_PLAYER_FLAG_FOG_REVEALED    = $00000008;

  // Entity kinds
  C3_ENTITY_UNKNOWN              = 0;
  C3_ENTITY_UNIT                 = 1;
  C3_ENTITY_BUILDING             = 2;
  C3_ENTITY_MINE                 = 3;
  C3_ENTITY_RESOURCE             = 4;

  // Entity flags
  C3_ENT_FLAG_BUILDING           = $00000001;
  C3_ENT_FLAG_HOUSE              = $00000002;
  C3_ENT_FLAG_WALL               = $00000004;
  C3_ENT_FLAG_MINE               = $00000008;
  C3_ENT_FLAG_PEASANT            = $00000010;
  C3_ENT_FLAG_MILITARY           = $00000020;
  C3_ENT_FLAG_IDLE               = $00000040;
  C3_ENT_FLAG_UNDER_CONSTRUCTION = $00000080;
  C3_ENT_FLAG_SELECTED           = $00000100;
  C3_ENT_FLAG_VISIBLE            = $00000200;

  // Unit & production command codes
  C3_CMD_NONE                    = 0;
  C3_CMD_MOVE                    = 1;
  C3_CMD_ATTACK_MOVE             = 2;
  C3_CMD_ATTACK_TARGET           = 3;
  C3_CMD_STOP                    = 4;
  C3_CMD_HOLD_POSITION           = 5;
  C3_CMD_PATROL                  = 6;
  C3_CMD_GATHER                  = 7;
  C3_CMD_BUILD                   = 8;
  C3_CMD_TRAIN                   = 9;
  C3_CMD_RESEARCH                = 10;
  C3_CMD_CANCEL_QUEUE            = 11;
  C3_CMD_SET_RALLY               = 12;
  C3_CMD_FORMATION               = 13;
  C3_CMD_MARKET_TRADE            = 14;
  C3_CMD_GARRISON                = 15;
  C3_CMD_MAX                     = 15;

  // Command flags
  C3_CMD_FLAG_QUEUED             = $00000001; // Shift-queue
  C3_CMD_FLAG_REPLAY_RECORDED    = $00000002; // Written to deterministic replay log
  C3_CMD_FLAG_FORCE              = $00000004;

  // Plugin capability bitmask
  C3_CAP_READ_STATE              = $00000001;
  C3_CAP_ISSUE_ORDERS            = $00000002;
  C3_CAP_TICK_HOOK               = $00000004;
  C3_CAP_REPLAY_SAFE             = $00000008;

  // Validation & Determinism Guard result codes
  C3_VAL_OK                      = 0;
  C3_VAL_ERR_BAD_HEADER          = 100;
  C3_VAL_ERR_INVALID_CMD         = 101;
  C3_VAL_ERR_INVALID_PLAYER      = 102;
  C3_VAL_ERR_PLAYER_NOT_ALLOWED  = 103;
  C3_VAL_ERR_PLAYER_DEAD         = 104;
  C3_VAL_ERR_NO_UNITS            = 105;
  C3_VAL_ERR_TOO_MANY_UNITS      = 106;
  C3_VAL_ERR_INVALID_HANDLE      = 107;
  C3_VAL_ERR_OWNERSHIP_VIOLATION = 108;
  C3_VAL_ERR_OUT_OF_BOUNDS       = 109;
  C3_VAL_ERR_INVALID_PARAMS      = 110;
  C3_VAL_ERR_REPLAY_LOCKED       = 111;
  C3_VAL_ERR_NETWORK_BLOCKED     = 112;
  C3_VAL_ERR_GAME_PAUSED         = 113;
  C3_VAL_ERR_STALE_TICK          = 114;
  C3_VAL_ERR_TICK_TOO_FAR        = 115;
  C3_VAL_ERR_RATE_LIMITED        = 116;
  C3_VAL_ERR_QUEUE_FULL          = 117;

  // Expected C-ABI struct byte sizes (identical on Win32 and Win64)
  C3_SIZEOF_BRIDGE_HEADER        = 32;
  C3_SIZEOF_PLAYER_SNAPSHOT      = 128;
  C3_SIZEOF_ENTITY_SNAPSHOT      = 64;
  C3_SIZEOF_GAME_TICK_SNAPSHOT   = 33888;
  C3_SIZEOF_UNIT_COMMAND         = 352;
  C3_SIZEOF_MOD_PLUGIN_INFO      = 320;
  C3_SIZEOF_BRIDGE_STATS         = 64;

type
  TC3ValidationResult = Int32;

  {----------------------------------------------------------------------------
    C-ABI Record 1: TC3BridgeHeader (32 bytes, 8-byte aligned)
  ----------------------------------------------------------------------------}
  PC3BridgeHeader = ^TC3BridgeHeader;
  TC3BridgeHeader = packed record
    Magic: UInt32;         // offset 0:  C3_BRIDGE_MAGIC ('C3BG')
    AbiVersion: UInt32;    // offset 4:  C3_BRIDGE_ABI_VERSION
    StructSize: UInt32;    // offset 8:  SizeOf(owning ABI struct)
    Flags: UInt32;         // offset 12: C3_HDR_FLAG_*
    TickNumber: Int64;     // offset 16: simulation tick counter
    MonotonicMs: Int64;    // offset 24: monotonic wall-clock milliseconds
  end;

  {----------------------------------------------------------------------------
    C-ABI Record 2: TC3PlayerSnapshot (128 bytes, 8-byte aligned)
  ----------------------------------------------------------------------------}
  PC3PlayerSnapshot = ^TC3PlayerSnapshot;
  TC3PlayerSnapshot = packed record
    PlayerId: Int32;                  // offset 0:  0..7
    TeamId: Int32;                    // offset 4:  alliance/team id
    NationId: Int32;                  // offset 8:  nation prototype index
    ControlMode: Int32;               // offset 12: C3_CTRL_*
    Flags: UInt32;                    // offset 16: C3_PLAYER_FLAG_*
    Population: Int32;                // offset 20
    PopLimit: Int32;                  // offset 24
    UnitCount: Int32;                 // offset 28
    PeasantCount: Int32;              // offset 32
    MilitaryCount: Int32;             // offset 36
    BuildingCount: Int32;             // offset 40
    IdlePeasantCount: Int32;          // offset 44
    Wood: Int32;                      // offset 48
    Food: Int32;                      // offset 52
    Stone: Int32;                     // offset 56
    Gold: Int32;                      // offset 60
    Iron: Int32;                      // offset 64
    Coal: Int32;                      // offset 68
    Score: Int32;                     // offset 72
    Reserved0: Int32;                 // offset 76 (explicit 8-byte alignment)
    BaseCenterX: Single;              // offset 80
    BaseCenterY: Single;              // offset 84
    Name: array[0..31] of AnsiChar;   // offset 88..119 (null-terminated UTF-8/ASCII)
    Reserved1: array[0..7] of Byte;   // offset 120..127 (pad to 128)
  end;

  {----------------------------------------------------------------------------
    C-ABI Record 3: TC3EntitySnapshot (64 bytes, 8-byte aligned)
  ----------------------------------------------------------------------------}
  PC3EntitySnapshot = ^TC3EntitySnapshot;
  TC3EntitySnapshot = packed record
    Handle: UInt32;         // offset 0:  engine entity handle (> 0)
    OwnerId: Int32;         // offset 4:  0..7 (or -1 for Gaia/neutral)
    TypeId: Int32;          // offset 8:  unit/building prototype id
    EntityKind: Int32;      // offset 12: C3_ENTITY_*
    Flags: UInt32;          // offset 16: C3_ENT_FLAG_*
    OrderCode: Int32;       // offset 20: active engine order code
    PosX: Single;           // offset 24
    PosY: Single;           // offset 28
    PosZ: Single;           // offset 32
    Health: Single;         // offset 36
    MaxHealth: Single;      // offset 40
    BuildProgress: Single;  // offset 44: 0.0 .. 1.0
    TargetHandle: UInt32;   // offset 48
    QueueLength: Int32;     // offset 52
    Reserved0: Int64;       // offset 56..63 (pad to 64)
  end;

  {----------------------------------------------------------------------------
    C-ABI Record 4: TC3GameTickSnapshot (33888 bytes, 8-byte aligned)
  ----------------------------------------------------------------------------}
  PC3GameTickSnapshot = ^TC3GameTickSnapshot;
  TC3GameTickSnapshot = packed record
    Header: TC3BridgeHeader;                                            // offset 0..31
    SnapshotGen: Int64;                                                 // offset 32
    GameTimeSec: Double;                                                // offset 40
    SpeedMultiplier: Single;                                            // offset 48
    MapWidth: Single;                                                   // offset 52
    MapHeight: Single;                                                  // offset 56
    GameMode: Int32;                                                    // offset 60: C3_GAMEMODE_*
    Paused: Int32;                                                      // offset 64: 0/1
    IsNetworkGame: Int32;                                               // offset 68: 0/1
    IsReplay: Int32;                                                    // offset 72: 0/1
    LocalPlayerId: Int32;                                               // offset 76
    PlayerCount: Int32;                                                 // offset 80: 0..8
    EntityCount: Int32;                                                 // offset 84: 0..512
    TotalEntityCount: Int32;                                            // offset 88
    StateChecksum: UInt32;                                              // offset 92: deterministic FNV-1a
    Players: array[0..C3_MAX_PLAYERS - 1] of TC3PlayerSnapshot;         // offset 96..1119
    Entities: array[0..C3_MAX_SNAPSHOT_UNITS - 1] of TC3EntitySnapshot; // offset 1120..33887
  end;

  {----------------------------------------------------------------------------
    C-ABI Record 5: TC3UnitCommand (352 bytes, 8-byte aligned)
  ----------------------------------------------------------------------------}
  PC3UnitCommand = ^TC3UnitCommand;
  TC3UnitCommand = packed record
    Header: TC3BridgeHeader;                                               // offset 0..31
    RequestId: UInt32;                                                     // offset 32
    CommandType: Int32;                                                    // offset 36: C3_CMD_*
    PlayerId: Int32;                                                       // offset 40: 0..7
    UnitCount: Int32;                                                      // offset 44: 0..64
    TargetHandle: UInt32;                                                  // offset 48
    ProtoTypeId: Int32;                                                    // offset 52
    Param0: Int32;                                                         // offset 56
    Param1: Int32;                                                         // offset 60
    TargetX: Single;                                                       // offset 64
    TargetY: Single;                                                       // offset 68
    TargetZ: Single;                                                       // offset 72
    Flags: UInt32;                                                         // offset 76: C3_CMD_FLAG_*
    ExecuteTick: Int64;                                                    // offset 80
    Reserved0: Int64;                                                      // offset 88
    UnitHandles: array[0..C3_MAX_UNIT_HANDLES_PER_CMD - 1] of UInt32;      // offset 96..351
  end;

  {----------------------------------------------------------------------------
    C-ABI Record 6: TC3ModPluginInfo (320 bytes, 8-byte aligned)
  ----------------------------------------------------------------------------}
  PC3ModPluginInfo = ^TC3ModPluginInfo;
  TC3ModPluginInfo = packed record
    Header: TC3BridgeHeader;                // offset 0..31
    PluginVersionMajor: UInt32;             // offset 32
    PluginVersionMinor: UInt32;             // offset 36
    PluginVersionPatch: UInt32;             // offset 40
    Capabilities: UInt32;                   // offset 44: C3_CAP_*
    PluginId: array[0..63] of AnsiChar;     // offset 48..111
    Name: array[0..63] of AnsiChar;         // offset 112..175
    Author: array[0..63] of AnsiChar;       // offset 176..239
    Description: array[0..71] of AnsiChar;  // offset 240..311
    Reserved0: Int64;                       // offset 312..319
  end;

  {----------------------------------------------------------------------------
    C-ABI Record 7: TC3BridgeStats (64 bytes, 8-byte aligned)
  ----------------------------------------------------------------------------}
  PC3BridgeStats = ^TC3BridgeStats;
  TC3BridgeStats = packed record
    RequestsTotal: Int64;       // offset 0
    OrdersAccepted: Int64;      // offset 8
    OrdersRejected: Int64;      // offset 16
    SnapshotsPublished: Int64;  // offset 24
    QueueDepth: Int32;          // offset 32
    QueueCapacity: Int32;       // offset 36
    ConnectedClients: Int32;    // offset 40
    PluginsLoaded: Int32;       // offset 44
    CmdStreamHash: UInt32;      // offset 48
    LastValidationCode: Int32;  // offset 52
    Reserved0: Int64;           // offset 56..63
  end;

  {----------------------------------------------------------------------------
    C-ABI Host Function Table & Native DLL Plugin Callbacks (cdecl)
    DLLs export: C3Mod_QueryInfo, C3Mod_Init, C3Mod_OnTick, C3Mod_Shutdown
  ----------------------------------------------------------------------------}
  PC3ModHostAPI = ^TC3ModHostAPI;

  TC3HostGetSnapshotFn = function(HostCtx: Pointer; OutSnapshot: PC3GameTickSnapshot): Int32; cdecl;
  TC3HostSubmitCommandFn = function(HostCtx: Pointer; const Cmd: PC3UnitCommand): Int32; cdecl;
  TC3HostGetStatsFn = function(HostCtx: Pointer; OutStats: PC3BridgeStats): Int32; cdecl;
  TC3HostLogFn = procedure(HostCtx: Pointer; Level: Int32; const Msg: PAnsiChar); cdecl;

  TC3ModHostAPI = packed record
    AbiVersion: UInt32;
    StructSize: UInt32;
    HostContext: Pointer;
    GetSnapshot: TC3HostGetSnapshotFn;
    SubmitCommand: TC3HostSubmitCommandFn;
    GetStats: TC3HostGetStatsFn;
    LogMessage: TC3HostLogFn;
  end;

  TC3ModQueryInfoFn = function(OutInfo: PC3ModPluginInfo): Int32; cdecl;
  TC3ModInitFn = function(const Host: PC3ModHostAPI): Int32; cdecl;
  TC3ModOnTickFn = procedure(const Snapshot: PC3GameTickSnapshot); cdecl;
  TC3ModShutdownFn = procedure; cdecl;

  {----------------------------------------------------------------------------
    Determinism & Validation Guard Configuration
  ----------------------------------------------------------------------------}
  TC3BridgeGuardConfig = record
    ControlledPlayerMask: UInt32; // Bit N = 1 allows external commands for player N
    MaxCommandsPerSecond: Int32;  // Sliding 1000ms window per player (default 120)
    MaxCommandsPerTick: Int32;    // Per simulation tick per player (default 16)
    EnforceUnitOwnership: Boolean;// Verify all UnitHandles belong to PlayerId
    EnforceMapBounds: Boolean;    // Verify spatial targets lie within [0..MapWidth/Height]
    AllowNetworkCommands: Boolean;// Default False (multiplayer determinism guard)
    AllowPausedCommands: Boolean; // Default False (no state mutation while paused)
    AllowReplayCommands: Boolean; // Default False (replays are strictly read-only)
  end;

  TC3BridgeLogCallback = procedure(Level: Int32; const Msg: AnsiString) of object;

  {----------------------------------------------------------------------------
    Internal Plugin Slot & Rate-Limit Tracking
  ----------------------------------------------------------------------------}
  TC3PluginEntry = record
    Active: Boolean;
    ModuleHandle: HMODULE;
    Info: TC3ModPluginInfo;
    OnTick: TC3ModOnTickFn;
    Shutdown: TC3ModShutdownFn;
  end;

  TC3PlayerRateWindow = record
    WindowStartMs: Int64;
    WindowCount: Int32;
    LastTick: Int64;
    TickCount: Int32;
  end;

  TC3ModBridgeServer = class;

  {----------------------------------------------------------------------------
    Background Windows Named Pipe JSON-Line RPC Worker Thread
  ----------------------------------------------------------------------------}
  TC3PipeServerThread = class(TThread)
  private
    FOwner: TC3ModBridgeServer;
    FStopEvent: THandle;
    function WaitIoOrStop(PipeHandle: THandle; var Ov: TOverlapped;
      out Transferred: DWORD): Boolean;
    function ReadPipeChunk(PipeHandle: THandle; var Buf; BufSize: DWORD;
      out BytesRead: DWORD): Boolean;
    function WritePipeAll(PipeHandle: THandle; const Data: AnsiString): Boolean;
    procedure ServeClientConnection(PipeHandle: THandle);
  protected
    procedure Execute; override;
  public
    constructor Create(AOwner: TC3ModBridgeServer; AStopEvent: THandle);
  end;

  {----------------------------------------------------------------------------
    TC3ModBridgeServer
    Main host object owning:
      - Double-buffered TC3GameTickSnapshot
      - Validated TC3UnitCommand ring queue
      - Determinism & validation guard
      - Native C-ABI plugin host
      - Background Windows Named Pipe JSON-Line RPC server
  ----------------------------------------------------------------------------}
  TC3ModBridgeServer = class(TObject)
  private
    FPipeName: AnsiString;
    FRunning: LongInt;
    FStopEvent: THandle;
    FWorkerThread: TC3PipeServerThread;

    // Double-buffered snapshots
    FSnapshotLock: TRTLCriticalSection;
    FSnapshots: array[0..1] of PC3GameTickSnapshot;
    FActiveSnapIndex: LongInt;
    FSnapshotGen: Int64;

    // Validated command ring buffer + rate limits
    FQueueLock: TRTLCriticalSection;
    FCmdQueue: array[0..C3_CMD_QUEUE_CAPACITY - 1] of TC3UnitCommand;
    FQueueHead: Int32;
    FQueueTail: Int32;
    FQueueCount: Int32;
    FRateWindows: array[0..C3_MAX_PLAYERS - 1] of TC3PlayerRateWindow;
    FGuardConfig: TC3BridgeGuardConfig;

    // Telemetry
    FRequestsTotal: Int64;
    FOrdersAccepted: Int64;
    FOrdersRejected: Int64;
    FSnapshotsPublished: Int64;
    FConnectedClients: LongInt;
    FCmdStreamHash: UInt32;
    FLastValidationCode: Int32;

    // Native C-ABI plugins
    FPluginLock: TRTLCriticalSection;
    FPlugins: array[0..C3_MAX_PLUGINS - 1] of TC3PluginEntry;
    FPluginCount: Int32;
    FHostAPI: TC3ModHostAPI;
    FLogCallback: TC3BridgeLogCallback;

    function FindEntityInSnapshot(const Snap: TC3GameTickSnapshot;
      Handle: UInt32; out EntityIdx: Int32): Boolean;
    function ValidateCommandLocked(const Snap: TC3GameTickSnapshot;
      var Cmd: TC3UnitCommand; out Detail: AnsiString): TC3ValidationResult;
    function HandleRpcPing(const ReqIdJson: AnsiString): AnsiString;
    function HandleRpcGetState(const ReqIdJson, ParamsJson: AnsiString): AnsiString;
    function HandleRpcIssueOrder(const ReqIdJson, ParamsJson: AnsiString): AnsiString;
    function HandleRpcGetStats(const ReqIdJson: AnsiString): AnsiString;
    function HandleRpcListPlugins(const ReqIdJson: AnsiString): AnsiString;
    procedure OnClientConnected;
    procedure OnClientDisconnected;
  public
    constructor Create(const APipeName: AnsiString = C3_BRIDGE_DEFAULT_PIPE);
    destructor Destroy; override;

    // Lifecycle
    function Start: Boolean;
    procedure Stop;
    function IsRunning: Boolean;

    // Engine simulation thread interface
    procedure PublishSnapshot(const Snapshot: TC3GameTickSnapshot);
    function ReadSnapshot(out OutSnapshot: TC3GameTickSnapshot): Boolean;
    function PopCommand(out OutCmd: TC3UnitCommand): Boolean;
    function PendingCommandCount: Int32;
    procedure ClearCommandQueue;

    // Command submission & determinism guard
    function SubmitCommand(const Cmd: TC3UnitCommand;
      out Detail: AnsiString): TC3ValidationResult;
    procedure SetGuardConfig(const Config: TC3BridgeGuardConfig);
    function GetGuardConfig: TC3BridgeGuardConfig;
    procedure ResetRateLimits;

    // JSON-Line RPC processor (also callable directly for unit testing)
    function ProcessJsonLine(const RequestLine: AnsiString): AnsiString;

    // Native C-ABI plugin host
    function RegisterInProcessPlugin(const Info: TC3ModPluginInfo;
      OnTick: TC3ModOnTickFn; Shutdown: TC3ModShutdownFn): Boolean;
    function LoadPluginDLL(const DllPath: AnsiString;
      out ErrorMsg: AnsiString): Boolean;
    procedure UnloadAllPlugins;
    procedure DispatchPluginTick;

    // Telemetry & Logging
    procedure GetStats(out Stats: TC3BridgeStats);
    procedure Log(Level: Int32; const Msg: AnsiString);

    property PipeName: AnsiString read FPipeName;
    property OnLog: TC3BridgeLogCallback read FLogCallback write FLogCallback;
  end;

// Utility & C-ABI helpers
function C3GetMonotonicMs: Int64;
procedure C3BridgeInitHeader(out Hdr: TC3BridgeHeader; StructSize: UInt32;
  TickNumber: Int64 = 0);
procedure C3BridgeDefaultGuardConfig(out Config: TC3BridgeGuardConfig);
function C3BridgeVerifyABILayout(out Report: AnsiString): Boolean;
function C3BridgeComputeSnapshotChecksum(const Snap: TC3GameTickSnapshot): UInt32;
function C3BridgeComputeCommandHash(const Cmd: TC3UnitCommand; Seed: UInt32): UInt32;
function C3BridgeCommandName(CmdType: Int32): AnsiString;
function C3BridgeCommandFromName(const Name: AnsiString): Int32;
function C3BridgeValidationReason(Code: TC3ValidationResult): AnsiString;
procedure C3CopyAnsiStringToBuf(const Src: AnsiString; Dest: PAnsiChar; BufSize: Int32);
function C3BufToAnsiString(const Src: PAnsiChar; MaxLen: Int32): AnsiString;

// Default global engine bridge singleton helpers
function C3GetDefaultBridge: TC3ModBridgeServer;
procedure C3ReleaseDefaultBridge;

// Live named-pipe round-trip self-test
function C3BridgeRunSelfTest(out Report: AnsiString;
  const CustomPipeName: AnsiString = ''): Boolean;

implementation

const
  FNV1A_OFFSET_BASIS = UInt32($811C9DC5);
  FNV1A_PRIME        = UInt32($01000193);

  ERROR_PIPE_CONNECTED_CODE   = 535;
  ERROR_IO_PENDING_CODE       = 997;
  ERROR_BROKEN_PIPE_CODE      = 109;
  ERROR_NO_DATA_CODE          = 232;
  ERROR_PIPE_BUSY_CODE        = 231;
  C3_PIPE_UNLIMITED_INSTANCES = 255;

var
  GDefaultBridge: TC3ModBridgeServer = nil;
  GQpcFreq: Int64 = 0;

function C3CancelIo(hFile: THandle): BOOL; stdcall; external kernel32 name 'CancelIo';

function C3InterlockedCompareExchange(var Target: LongInt;
  Exchange, Comperand: LongInt): LongInt;
begin
  {$IFDEF FPC}
  Result := InterlockedCompareExchange(Target, Exchange, Comperand);
  {$ELSE}
  Result := LongInt(Windows.InterlockedCompareExchange(
    Pointer(Target), Pointer(Exchange), Pointer(Comperand)));
  {$ENDIF}
end;

{------------------------------------------------------------------------------
  Low-level portable helpers (identical on Delphi 7 Win32 & FPC Win64)
------------------------------------------------------------------------------}

function C3GetMonotonicMs: Int64;
var
  Counter: Int64;
begin
  if GQpcFreq = 0 then
  begin
    if not QueryPerformanceFrequency(GQpcFreq) then
      GQpcFreq := -1;
  end;
  if (GQpcFreq > 0) and QueryPerformanceCounter(Counter) then
    Result := (Counter * 1000) div GQpcFreq
  else
  {$IFDEF FPC}
    Result := Int64(GetTickCount64);
  {$ELSE}
    Result := Int64(GetTickCount);
  {$ENDIF}
end;

function IsFiniteSingle(Value: Single): Boolean;
var
  Bits: UInt32;
begin
  Move(Value, Bits, SizeOf(Bits));
  Result := (Bits and $7F800000) <> $7F800000;
end;

function Fnv1aUpdate(Hash: UInt32; Data: Pointer; Len: Int32): UInt32;
var
  P: PByte;
  I: Int32;
begin
  Result := Hash;
  P := PByte(Data);
  for I := 0 to Len - 1 do
  begin
    Result := Result xor UInt32(P^);
    Result := UInt32(Result * FNV1A_PRIME);
    Inc(P);
  end;
end;

function InvariantIntToStr(Value: Int64): AnsiString;
begin
  System.Str(Value, Result);
end;

function InvariantUIntToStr(Value: UInt32): AnsiString;
var
  V64: Int64;
begin
  V64 := Int64(Value);
  System.Str(V64, Result);
end;

function InvariantFloatToStr(Value: Double; Decimals: Int32 = 3): AnsiString;
var
  S: AnsiString;
  Len: Int32;
begin
  System.Str(Value:0:Decimals, S);
  // Trim trailing fractional zeroes for compact JSON
  Len := Length(S);
  if Pos('.', S) > 0 then
  begin
    while (Len > 1) and (S[Len] = '0') and (S[Len - 1] <> '.') do
      Dec(Len);
    SetLength(S, Len);
  end;
  Result := S;
end;

function ParseInvariantInt64(const S: AnsiString; DefaultVal: Int64): Int64;
var
  Code: Integer;
  V: Int64;
begin
  System.Val(Trim(S), V, Code);
  if Code = 0 then
    Result := V
  else
    Result := DefaultVal;
end;

function ParseInvariantDouble(const S: AnsiString; DefaultVal: Double): Double;
var
  Code: Integer;
  V: Double;
begin
  System.Val(Trim(S), V, Code);
  if Code = 0 then
    Result := V
  else
    Result := DefaultVal;
end;

procedure C3CopyAnsiStringToBuf(const Src: AnsiString; Dest: PAnsiChar; BufSize: Int32);
var
  CopyLen: Int32;
begin
  if (Dest = nil) or (BufSize <= 0) then
    Exit;
  FillChar(Dest^, BufSize, 0);
  CopyLen := Length(Src);
  if CopyLen >= BufSize then
    CopyLen := BufSize - 1;
  if CopyLen > 0 then
    Move(Src[1], Dest^, CopyLen);
end;

function C3BufToAnsiString(const Src: PAnsiChar; MaxLen: Int32): AnsiString;
var
  Len: Int32;
begin
  Result := '';
  if (Src = nil) or (MaxLen <= 0) then
    Exit;
  Len := 0;
  while (Len < MaxLen) and (Src[Len] <> #0) do
    Inc(Len);
  SetLength(Result, Len);
  if Len > 0 then
    Move(Src^, Result[1], Len);
end;

function JsonEscape(const S: AnsiString): AnsiString;
var
  I: Int32;
  Ch: AnsiChar;
begin
  Result := '';
  for I := 1 to Length(S) do
  begin
    Ch := S[I];
    case Ch of
      '"':  Result := Result + '\"';
      '\':  Result := Result + '\\';
      #8:   Result := Result + '\b';
      #9:   Result := Result + '\t';
      #10:  Result := Result + '\n';
      #12:  Result := Result + '\f';
      #13:  Result := Result + '\r';
    else
      if Ord(Ch) < 32 then
        Result := Result + '\u00' + IntToHex(Ord(Ch), 2)
      else
        Result := Result + Ch;
    end;
  end;
end;

function JsonQuote(const S: AnsiString): AnsiString;
begin
  Result := '"' + JsonEscape(S) + '"';
end;

function JsonBool(Value: Boolean): AnsiString;
begin
  if Value then
    Result := 'true'
  else
    Result := 'false';
end;

{------------------------------------------------------------------------------
  Zero-dependency JSON object field extractor (supports strings, numbers,
  booleans, nested objects, and integer arrays)
------------------------------------------------------------------------------}

procedure SkipJsonWhitespace(const S: AnsiString; var Idx: Int32; Len: Int32);
begin
  while (Idx <= Len) and (S[Idx] in [' ', #9, #10, #13]) do
    Inc(Idx);
end;

function ReadJsonString(const S: AnsiString; var Idx: Int32; Len: Int32;
  out OutStr: AnsiString): Boolean;
var
  Ch: AnsiChar;
begin
  Result := False;
  OutStr := '';
  if (Idx > Len) or (S[Idx] <> '"') then
    Exit;
  Inc(Idx);
  while Idx <= Len do
  begin
    Ch := S[Idx];
    Inc(Idx);
    if Ch = '"' then
    begin
      Result := True;
      Exit;
    end;
    if Ch = '\' then
    begin
      if Idx > Len then
        Exit;
      Ch := S[Idx];
      Inc(Idx);
      case Ch of
        '"': OutStr := OutStr + '"';
        '\': OutStr := OutStr + '\';
        '/': OutStr := OutStr + '/';
        'b': OutStr := OutStr + #8;
        'f': OutStr := OutStr + #12;
        'n': OutStr := OutStr + #10;
        'r': OutStr := OutStr + #13;
        't': OutStr := OutStr + #9;
        'u':
          begin
            if Idx + 3 <= Len then
              Inc(Idx, 4);
            OutStr := OutStr + '?';
          end;
      else
        OutStr := OutStr + Ch;
      end;
    end
    else
      OutStr := OutStr + Ch;
  end;
end;

function SkipJsonValue(const S: AnsiString; var Idx: Int32; Len: Int32;
  out RawToken: AnsiString): Boolean;
var
  StartIdx: Int32;
  Depth: Int32;
  InStr: Boolean;
  Esc: Boolean;
  Ch: AnsiChar;
  Dummy: AnsiString;
begin
  Result := False;
  RawToken := '';
  SkipJsonWhitespace(S, Idx, Len);
  if Idx > Len then
    Exit;

  StartIdx := Idx;
  Ch := S[Idx];

  if Ch = '"' then
  begin
    if not ReadJsonString(S, Idx, Len, Dummy) then
      Exit;
    RawToken := Copy(S, StartIdx, Idx - StartIdx);
    Result := True;
    Exit;
  end;

  if (Ch = '{') or (Ch = '[') then
  begin
    Depth := 0;
    InStr := False;
    Esc := False;
    while Idx <= Len do
    begin
      Ch := S[Idx];
      Inc(Idx);
      if InStr then
      begin
        if Esc then
          Esc := False
        else if Ch = '\' then
          Esc := True
        else if Ch = '"' then
          InStr := False;
      end
      else
      begin
        if Ch = '"' then
          InStr := True
        else if (Ch = '{') or (Ch = '[') then
          Inc(Depth)
        else if (Ch = '}') or (Ch = ']') then
        begin
          Dec(Depth);
          if Depth = 0 then
          begin
            RawToken := Copy(S, StartIdx, Idx - StartIdx);
            Result := True;
            Exit;
          end;
        end;
      end;
    end;
    Exit;
  end;

  // Primitive: number, true, false, null
  while (Idx <= Len) and not (S[Idx] in [',', '}', ']', ' ', #9, #10, #13]) do
    Inc(Idx);
  RawToken := Copy(S, StartIdx, Idx - StartIdx);
  Result := Length(RawToken) > 0;
end;

function JsonFindFieldRaw(const JsonObj, Key: AnsiString;
  out RawValue: AnsiString): Boolean;
var
  Idx, Len: Int32;
  FieldName, ValToken: AnsiString;
begin
  Result := False;
  RawValue := '';
  Len := Length(JsonObj);
  Idx := 1;
  SkipJsonWhitespace(JsonObj, Idx, Len);
  if (Idx > Len) or (JsonObj[Idx] <> '{') then
    Exit;
  Inc(Idx);

  while Idx <= Len do
  begin
    SkipJsonWhitespace(JsonObj, Idx, Len);
    if (Idx > Len) or (JsonObj[Idx] = '}') then
      Exit;
    if not ReadJsonString(JsonObj, Idx, Len, FieldName) then
      Exit;
    SkipJsonWhitespace(JsonObj, Idx, Len);
    if (Idx > Len) or (JsonObj[Idx] <> ':') then
      Exit;
    Inc(Idx);
    if not SkipJsonValue(JsonObj, Idx, Len, ValToken) then
      Exit;
    if FieldName = Key then
    begin
      RawValue := ValToken;
      Result := True;
      Exit;
    end;
    SkipJsonWhitespace(JsonObj, Idx, Len);
    if (Idx <= Len) and (JsonObj[Idx] = ',') then
      Inc(Idx)
    else
      Exit;
  end;
end;

function JsonGetString(const JsonObj, Key, DefaultVal: AnsiString): AnsiString;
var
  Raw, Decoded: AnsiString;
  Idx: Int32;
begin
  Result := DefaultVal;
  if JsonFindFieldRaw(JsonObj, Key, Raw) and (Length(Raw) >= 2) and (Raw[1] = '"') then
  begin
    Idx := 1;
    if ReadJsonString(Raw, Idx, Length(Raw), Decoded) then
      Result := Decoded;
  end;
end;

function JsonGetInt64(const JsonObj, Key: AnsiString; DefaultVal: Int64): Int64;
var
  Raw: AnsiString;
begin
  if JsonFindFieldRaw(JsonObj, Key, Raw) then
    Result := ParseInvariantInt64(Raw, DefaultVal)
  else
    Result := DefaultVal;
end;

function JsonGetDouble(const JsonObj, Key: AnsiString; DefaultVal: Double): Double;
var
  Raw: AnsiString;
begin
  if JsonFindFieldRaw(JsonObj, Key, Raw) then
    Result := ParseInvariantDouble(Raw, DefaultVal)
  else
    Result := DefaultVal;
end;

function JsonGetBool(const JsonObj, Key: AnsiString; DefaultVal: Boolean): Boolean;
var
  Raw: AnsiString;
begin
  Result := DefaultVal;
  if JsonFindFieldRaw(JsonObj, Key, Raw) then
  begin
    Raw := LowerCase(Trim(Raw));
    if (Raw = 'true') or (Raw = '1') then
      Result := True
    else if (Raw = 'false') or (Raw = '0') then
      Result := False;
  end;
end;

function JsonParseUInt32Array(const RawArr: AnsiString;
  var OutValues: array of UInt32; MaxOut: Int32; out ParsedCount: Int32): Boolean;
var
  Idx, Len: Int32;
  Tok: AnsiString;
  V: Int64;
  Code: Integer;
begin
  Result := False;
  ParsedCount := 0;
  Len := Length(RawArr);
  Idx := 1;
  SkipJsonWhitespace(RawArr, Idx, Len);
  if (Idx > Len) or (RawArr[Idx] <> '[') then
    Exit;
  Inc(Idx);

  while Idx <= Len do
  begin
    SkipJsonWhitespace(RawArr, Idx, Len);
    if (Idx <= Len) and (RawArr[Idx] = ']') then
    begin
      Result := True;
      Exit;
    end;
    if not SkipJsonValue(RawArr, Idx, Len, Tok) then
      Exit;
    System.Val(Trim(Tok), V, Code);
    if (Code <> 0) or (V < 0) or (V > Int64($FFFFFFFF)) then
      Exit;
    if ParsedCount < MaxOut then
      OutValues[ParsedCount] := UInt32(V);
    Inc(ParsedCount);
    SkipJsonWhitespace(RawArr, Idx, Len);
    if (Idx <= Len) and (RawArr[Idx] = ',') then
      Inc(Idx)
    else if (Idx <= Len) and (RawArr[Idx] = ']') then
    begin
      Result := True;
      Exit;
    end
    else
      Exit;
  end;
end;

{------------------------------------------------------------------------------
  Public C-ABI & Protocol Helpers
------------------------------------------------------------------------------}

procedure C3BridgeInitHeader(out Hdr: TC3BridgeHeader; StructSize: UInt32;
  TickNumber: Int64);
begin
  FillChar(Hdr, SizeOf(Hdr), 0);
  Hdr.Magic := C3_BRIDGE_MAGIC;
  Hdr.AbiVersion := C3_BRIDGE_ABI_VERSION;
  Hdr.StructSize := StructSize;
  {$IFDEF CPUX86_64}
  Hdr.Flags := C3_HDR_FLAG_WIN64 or C3_HDR_FLAG_REPLAY_SAFE;
  {$ELSE}
  Hdr.Flags := C3_HDR_FLAG_REPLAY_SAFE;
  {$ENDIF}
  Hdr.TickNumber := TickNumber;
  Hdr.MonotonicMs := C3GetMonotonicMs;
end;

procedure C3BridgeDefaultGuardConfig(out Config: TC3BridgeGuardConfig);
begin
  Config.ControlledPlayerMask := $000000FF; // All 8 player slots eligible unless restricted
  Config.MaxCommandsPerSecond := 120;
  Config.MaxCommandsPerTick := 16;
  Config.EnforceUnitOwnership := True;
  Config.EnforceMapBounds := True;
  Config.AllowNetworkCommands := False;
  Config.AllowPausedCommands := False;
  Config.AllowReplayCommands := False;
end;

function C3BridgeVerifyABILayout(out Report: AnsiString): Boolean;
var
  Hdr: TC3BridgeHeader;
  Plr: TC3PlayerSnapshot;
  Ent: TC3EntitySnapshot;
  Snap: PC3GameTickSnapshot;
  Cmd: TC3UnitCommand;
  Plug: TC3ModPluginInfo;
  Stats: TC3BridgeStats;

  procedure CheckCond(Cond: Boolean; const LabelStr: AnsiString);
  begin
    if not Cond then
    begin
      Result := False;
      Report := Report + 'FAIL: ' + LabelStr + #13#10;
    end;
  end;

begin
  Result := True;
  Report := '';

  CheckCond(SizeOf(TC3BridgeHeader) = C3_SIZEOF_BRIDGE_HEADER,
    'SizeOf(TC3BridgeHeader)=' + InvariantIntToStr(SizeOf(TC3BridgeHeader)));
  CheckCond(SizeOf(TC3PlayerSnapshot) = C3_SIZEOF_PLAYER_SNAPSHOT,
    'SizeOf(TC3PlayerSnapshot)=' + InvariantIntToStr(SizeOf(TC3PlayerSnapshot)));
  CheckCond(SizeOf(TC3EntitySnapshot) = C3_SIZEOF_ENTITY_SNAPSHOT,
    'SizeOf(TC3EntitySnapshot)=' + InvariantIntToStr(SizeOf(TC3EntitySnapshot)));
  CheckCond(SizeOf(TC3GameTickSnapshot) = C3_SIZEOF_GAME_TICK_SNAPSHOT,
    'SizeOf(TC3GameTickSnapshot)=' + InvariantIntToStr(SizeOf(TC3GameTickSnapshot)));
  CheckCond(SizeOf(TC3UnitCommand) = C3_SIZEOF_UNIT_COMMAND,
    'SizeOf(TC3UnitCommand)=' + InvariantIntToStr(SizeOf(TC3UnitCommand)));
  CheckCond(SizeOf(TC3ModPluginInfo) = C3_SIZEOF_MOD_PLUGIN_INFO,
    'SizeOf(TC3ModPluginInfo)=' + InvariantIntToStr(SizeOf(TC3ModPluginInfo)));
  CheckCond(SizeOf(TC3BridgeStats) = C3_SIZEOF_BRIDGE_STATS,
    'SizeOf(TC3BridgeStats)=' + InvariantIntToStr(SizeOf(TC3BridgeStats)));

  // Verify 8-byte alignment of 64-bit fields across all ABI structs
  CheckCond((PtrUInt(@Hdr.TickNumber) - PtrUInt(@Hdr)) = 16, 'Hdr.TickNumber offset');
  CheckCond((PtrUInt(@Hdr.MonotonicMs) - PtrUInt(@Hdr)) = 24, 'Hdr.MonotonicMs offset');
  CheckCond((PtrUInt(@Plr.BaseCenterX) - PtrUInt(@Plr)) = 80, 'Plr.BaseCenterX offset');
  CheckCond((PtrUInt(@Plr.Name[0]) - PtrUInt(@Plr)) = 88, 'Plr.Name offset');
  CheckCond((PtrUInt(@Ent.Reserved0) - PtrUInt(@Ent)) = 56, 'Ent.Reserved0 offset');
  CheckCond((PtrUInt(@Cmd.ExecuteTick) - PtrUInt(@Cmd)) = 80, 'Cmd.ExecuteTick offset');
  CheckCond((PtrUInt(@Cmd.UnitHandles[0]) - PtrUInt(@Cmd)) = 96, 'Cmd.UnitHandles offset');
  CheckCond((PtrUInt(@Plug.PluginId[0]) - PtrUInt(@Plug)) = 48, 'Plug.PluginId offset');
  CheckCond((PtrUInt(@Plug.Reserved0) - PtrUInt(@Plug)) = 312, 'Plug.Reserved0 offset');
  CheckCond((PtrUInt(@Stats.Reserved0) - PtrUInt(@Stats)) = 56, 'Stats.Reserved0 offset');

  New(Snap);
  try
    CheckCond((PtrUInt(@Snap^.SnapshotGen) - PtrUInt(Snap)) = 32, 'Snap.SnapshotGen offset');
    CheckCond((PtrUInt(@Snap^.GameTimeSec) - PtrUInt(Snap)) = 40, 'Snap.GameTimeSec offset');
    CheckCond((PtrUInt(@Snap^.Players[0]) - PtrUInt(Snap)) = 96, 'Snap.Players offset');
    CheckCond((PtrUInt(@Snap^.Entities[0]) - PtrUInt(Snap)) = 1120, 'Snap.Entities offset');
  finally
    Dispose(Snap);
  end;

  if Result then
    Report := 'ABI layout verified: Header=32, Player=128, Entity=64, Snapshot=33888, UnitCommand=352, PluginInfo=320, Stats=64.';
end;

function C3BridgeComputeSnapshotChecksum(const Snap: TC3GameTickSnapshot): UInt32;
var
  PCount, ECount: Int32;
begin
  Result := FNV1A_OFFSET_BASIS;
  Result := Fnv1aUpdate(Result, @Snap.Header.TickNumber, SizeOf(Snap.Header.TickNumber));
  Result := Fnv1aUpdate(Result, @Snap.GameTimeSec, SizeOf(Snap.GameTimeSec));
  Result := Fnv1aUpdate(Result, @Snap.GameMode, SizeOf(Snap.GameMode));
  Result := Fnv1aUpdate(Result, @Snap.PlayerCount, SizeOf(Snap.PlayerCount));
  Result := Fnv1aUpdate(Result, @Snap.EntityCount, SizeOf(Snap.EntityCount));

  PCount := Snap.PlayerCount;
  if PCount > C3_MAX_PLAYERS then
    PCount := C3_MAX_PLAYERS;
  if PCount > 0 then
    Result := Fnv1aUpdate(Result, @Snap.Players[0], PCount * SizeOf(TC3PlayerSnapshot));

  ECount := Snap.EntityCount;
  if ECount > C3_MAX_SNAPSHOT_UNITS then
    ECount := C3_MAX_SNAPSHOT_UNITS;
  if ECount > 0 then
    Result := Fnv1aUpdate(Result, @Snap.Entities[0], ECount * SizeOf(TC3EntitySnapshot));
end;

function C3BridgeComputeCommandHash(const Cmd: TC3UnitCommand; Seed: UInt32): UInt32;
var
  UCount: Int32;
begin
  Result := Seed;
  if Result = 0 then
    Result := FNV1A_OFFSET_BASIS;
  Result := Fnv1aUpdate(Result, @Cmd.CommandType, SizeOf(Cmd.CommandType));
  Result := Fnv1aUpdate(Result, @Cmd.PlayerId, SizeOf(Cmd.PlayerId));
  Result := Fnv1aUpdate(Result, @Cmd.UnitCount, SizeOf(Cmd.UnitCount));
  Result := Fnv1aUpdate(Result, @Cmd.TargetHandle, SizeOf(Cmd.TargetHandle));
  Result := Fnv1aUpdate(Result, @Cmd.ProtoTypeId, SizeOf(Cmd.ProtoTypeId));
  Result := Fnv1aUpdate(Result, @Cmd.Param0, SizeOf(Cmd.Param0));
  Result := Fnv1aUpdate(Result, @Cmd.Param1, SizeOf(Cmd.Param1));
  Result := Fnv1aUpdate(Result, @Cmd.TargetX, SizeOf(Cmd.TargetX));
  Result := Fnv1aUpdate(Result, @Cmd.TargetY, SizeOf(Cmd.TargetY));
  Result := Fnv1aUpdate(Result, @Cmd.TargetZ, SizeOf(Cmd.TargetZ));
  Result := Fnv1aUpdate(Result, @Cmd.Flags, SizeOf(Cmd.Flags));
  Result := Fnv1aUpdate(Result, @Cmd.ExecuteTick, SizeOf(Cmd.ExecuteTick));
  UCount := Cmd.UnitCount;
  if UCount > C3_MAX_UNIT_HANDLES_PER_CMD then
    UCount := C3_MAX_UNIT_HANDLES_PER_CMD;
  if UCount > 0 then
    Result := Fnv1aUpdate(Result, @Cmd.UnitHandles[0], UCount * SizeOf(UInt32));
end;

function C3BridgeCommandName(CmdType: Int32): AnsiString;
begin
  case CmdType of
    C3_CMD_MOVE:          Result := 'move';
    C3_CMD_ATTACK_MOVE:   Result := 'attack_move';
    C3_CMD_ATTACK_TARGET: Result := 'attack_target';
    C3_CMD_STOP:          Result := 'stop';
    C3_CMD_HOLD_POSITION: Result := 'hold_position';
    C3_CMD_PATROL:        Result := 'patrol';
    C3_CMD_GATHER:        Result := 'gather';
    C3_CMD_BUILD:         Result := 'build';
    C3_CMD_TRAIN:         Result := 'train';
    C3_CMD_RESEARCH:      Result := 'research';
    C3_CMD_CANCEL_QUEUE:  Result := 'cancel_queue';
    C3_CMD_SET_RALLY:     Result := 'set_rally';
    C3_CMD_FORMATION:     Result := 'formation';
    C3_CMD_MARKET_TRADE:  Result := 'market_trade';
    C3_CMD_GARRISON:      Result := 'garrison';
  else
    Result := 'none';
  end;
end;

function C3BridgeCommandFromName(const Name: AnsiString): Int32;
var
  Low: AnsiString;
begin
  Low := LowerCase(Trim(Name));
  if Low = 'move' then Result := C3_CMD_MOVE
  else if Low = 'attack_move' then Result := C3_CMD_ATTACK_MOVE
  else if (Low = 'attack_target') or (Low = 'attack') then Result := C3_CMD_ATTACK_TARGET
  else if Low = 'stop' then Result := C3_CMD_STOP
  else if (Low = 'hold_position') or (Low = 'hold') then Result := C3_CMD_HOLD_POSITION
  else if Low = 'patrol' then Result := C3_CMD_PATROL
  else if Low = 'gather' then Result := C3_CMD_GATHER
  else if Low = 'build' then Result := C3_CMD_BUILD
  else if Low = 'train' then Result := C3_CMD_TRAIN
  else if Low = 'research' then Result := C3_CMD_RESEARCH
  else if Low = 'cancel_queue' then Result := C3_CMD_CANCEL_QUEUE
  else if Low = 'set_rally' then Result := C3_CMD_SET_RALLY
  else if Low = 'formation' then Result := C3_CMD_FORMATION
  else if Low = 'market_trade' then Result := C3_CMD_MARKET_TRADE
  else if Low = 'garrison' then Result := C3_CMD_GARRISON
  else Result := C3_CMD_NONE;
end;

function C3BridgeValidationReason(Code: TC3ValidationResult): AnsiString;
begin
  case Code of
    C3_VAL_OK:                      Result := 'ok';
    C3_VAL_ERR_BAD_HEADER:          Result := 'bad_header';
    C3_VAL_ERR_INVALID_CMD:         Result := 'invalid_command';
    C3_VAL_ERR_INVALID_PLAYER:      Result := 'invalid_player';
    C3_VAL_ERR_PLAYER_NOT_ALLOWED:  Result := 'player_not_allowed';
    C3_VAL_ERR_PLAYER_DEAD:         Result := 'player_dead';
    C3_VAL_ERR_NO_UNITS:            Result := 'no_units';
    C3_VAL_ERR_TOO_MANY_UNITS:      Result := 'too_many_units';
    C3_VAL_ERR_INVALID_HANDLE:      Result := 'invalid_handle';
    C3_VAL_ERR_OWNERSHIP_VIOLATION: Result := 'ownership_violation';
    C3_VAL_ERR_OUT_OF_BOUNDS:       Result := 'out_of_bounds';
    C3_VAL_ERR_INVALID_PARAMS:      Result := 'invalid_params';
    C3_VAL_ERR_REPLAY_LOCKED:       Result := 'replay_playback_read_only';
    C3_VAL_ERR_NETWORK_BLOCKED:     Result := 'multiplayer_determinism_guard';
    C3_VAL_ERR_GAME_PAUSED:         Result := 'game_paused';
    C3_VAL_ERR_STALE_TICK:          Result := 'execute_tick_in_past';
    C3_VAL_ERR_TICK_TOO_FAR:        Result := 'execute_tick_too_far_ahead';
    C3_VAL_ERR_RATE_LIMITED:        Result := 'rate_limited';
    C3_VAL_ERR_QUEUE_FULL:          Result := 'queue_full';
  else
    Result := 'unknown_error';
  end;
end;

{------------------------------------------------------------------------------
  C-ABI Host Callback Trampolines (cdecl -> TC3ModBridgeServer)
------------------------------------------------------------------------------}

function HostApiGetSnapshot(HostCtx: Pointer;
  OutSnapshot: PC3GameTickSnapshot): Int32; cdecl;
begin
  if (HostCtx = nil) or (OutSnapshot = nil) then
  begin
    Result := 0;
    Exit;
  end;
  if TC3ModBridgeServer(HostCtx).ReadSnapshot(OutSnapshot^) then
    Result := 1
  else
    Result := 0;
end;

function HostApiSubmitCommand(HostCtx: Pointer;
  const Cmd: PC3UnitCommand): Int32; cdecl;
var
  Detail: AnsiString;
begin
  if (HostCtx = nil) or (Cmd = nil) then
  begin
    Result := C3_VAL_ERR_BAD_HEADER;
    Exit;
  end;
  Result := TC3ModBridgeServer(HostCtx).SubmitCommand(Cmd^, Detail);
end;

function HostApiGetStats(HostCtx: Pointer;
  OutStats: PC3BridgeStats): Int32; cdecl;
begin
  if (HostCtx = nil) or (OutStats = nil) then
  begin
    Result := 0;
    Exit;
  end;
  TC3ModBridgeServer(HostCtx).GetStats(OutStats^);
  Result := 1;
end;

procedure HostApiLogMessage(HostCtx: Pointer; Level: Int32;
  const Msg: PAnsiChar); cdecl;
begin
  if (HostCtx <> nil) and (Msg <> nil) then
    TC3ModBridgeServer(HostCtx).Log(Level, AnsiString(Msg));
end;

{------------------------------------------------------------------------------
  TC3PipeServerThread (Overlapped Windows Named Pipe JSON-Line Worker)
------------------------------------------------------------------------------}

constructor TC3PipeServerThread.Create(AOwner: TC3ModBridgeServer;
  AStopEvent: THandle);
begin
  inherited Create(True);
  FreeOnTerminate := False;
  FOwner := AOwner;
  FStopEvent := AStopEvent;
end;

function TC3PipeServerThread.WaitIoOrStop(PipeHandle: THandle;
  var Ov: TOverlapped; out Transferred: DWORD): Boolean;
var
  WaitHandles: array[0..1] of THandle;
  WaitRes: DWORD;
begin
  Result := False;
  Transferred := 0;
  WaitHandles[0] := FStopEvent;
  WaitHandles[1] := Ov.hEvent;
  WaitRes := WaitForMultipleObjects(2, PWOHandleArray(@WaitHandles[0]), False, INFINITE);
  if WaitRes = WAIT_OBJECT_0 + 1 then
  begin
    if GetOverlappedResult(PipeHandle, Ov, Transferred, False) then
      Result := True;
  end
  else
  begin
    // Stop requested or wait failure: cancel pending overlapped I/O
    C3CancelIo(PipeHandle);
    Result := False;
  end;
end;

function TC3PipeServerThread.ReadPipeChunk(PipeHandle: THandle; var Buf;
  BufSize: DWORD; out BytesRead: DWORD): Boolean;
var
  Ov: TOverlapped;
  IoEvent: THandle;
  Err: DWORD;
begin
  Result := False;
  BytesRead := 0;
  IoEvent := CreateEventA(nil, True, False, nil);
  if IoEvent = 0 then
    Exit;
  try
    FillChar(Ov, SizeOf(Ov), 0);
    Ov.hEvent := IoEvent;
    if ReadFile(PipeHandle, Buf, BufSize, BytesRead, @Ov) then
    begin
      Result := BytesRead > 0;
    end
    else
    begin
      Err := GetLastError;
      if Err = ERROR_IO_PENDING_CODE then
      begin
        Result := WaitIoOrStop(PipeHandle, Ov, BytesRead) and (BytesRead > 0);
      end
      else
        Result := False;
    end;
  finally
    CloseHandle(IoEvent);
  end;
end;

function TC3PipeServerThread.WritePipeAll(PipeHandle: THandle;
  const Data: AnsiString): Boolean;
var
  TotalLen, Offset, Written, ChunkSize: DWORD;
  Ov: TOverlapped;
  IoEvent: THandle;
  Err: DWORD;
begin
  Result := True;
  TotalLen := DWORD(Length(Data));
  if TotalLen = 0 then
    Exit;
  IoEvent := CreateEventA(nil, True, False, nil);
  if IoEvent = 0 then
  begin
    Result := False;
    Exit;
  end;
  try
    Offset := 0;
    while Offset < TotalLen do
    begin
      ResetEvent(IoEvent);
      FillChar(Ov, SizeOf(Ov), 0);
      Ov.hEvent := IoEvent;
      Written := 0;
      ChunkSize := TotalLen - Offset;
      if WriteFile(PipeHandle, Data[Offset + 1], ChunkSize, Written, @Ov) then
      begin
        Inc(Offset, Written);
      end
      else
      begin
        Err := GetLastError;
        if Err = ERROR_IO_PENDING_CODE then
        begin
          if not WaitIoOrStop(PipeHandle, Ov, Written) then
          begin
            Result := False;
            Exit;
          end;
          Inc(Offset, Written);
        end
        else
        begin
          Result := False;
          Exit;
        end;
      end;
    end;
  finally
    CloseHandle(IoEvent);
  end;
end;

procedure TC3PipeServerThread.ServeClientConnection(PipeHandle: THandle);
var
  Chunk: array[0..4095] of AnsiChar;
  BytesRead: DWORD;
  Accum, Line, Response: AnsiString;
  NlPos, LineLen: Int32;
begin
  Accum := '';
  while (not Terminated) and (WaitForSingleObject(FStopEvent, 0) <> WAIT_OBJECT_0) do
  begin
    if not ReadPipeChunk(PipeHandle, Chunk[0], SizeOf(Chunk), BytesRead) then
      Break;

    if BytesRead > 0 then
    begin
      SetLength(Line, BytesRead);
      Move(Chunk[0], Line[1], BytesRead);
      Accum := Accum + Line;

      if Length(Accum) > C3_MAX_JSON_LINE_BYTES then
      begin
        Response := '{"id":null,"ok":false,"error":{"code":413,"reason":"line_too_long"}}' + #10;
        WritePipeAll(PipeHandle, Response);
        Accum := '';
        Continue;
      end;

      repeat
        NlPos := Pos(#10, Accum);
        if NlPos = 0 then
          Break;
        Line := Copy(Accum, 1, NlPos - 1);
        Delete(Accum, 1, NlPos);
        LineLen := Length(Line);
        if (LineLen > 0) and (Line[LineLen] = #13) then
          SetLength(Line, LineLen - 1);
        Line := Trim(Line);
        if Line <> '' then
        begin
          Response := FOwner.ProcessJsonLine(Line) + #10;
          if not WritePipeAll(PipeHandle, Response) then
            Exit;
        end;
      until False;
    end;
  end;
end;

procedure TC3PipeServerThread.Execute;
var
  PipeHandle: THandle;
  Ov: TOverlapped;
  ConnEvent: THandle;
  Connected: Boolean;
  Err, Dummy: DWORD;
begin
  while (not Terminated) and (WaitForSingleObject(FStopEvent, 0) <> WAIT_OBJECT_0) do
  begin
    PipeHandle := CreateNamedPipeA(
      PAnsiChar(FOwner.PipeName),
      PIPE_ACCESS_DUPLEX or FILE_FLAG_OVERLAPPED,
      PIPE_TYPE_BYTE or PIPE_READMODE_BYTE or PIPE_WAIT,
      C3_PIPE_UNLIMITED_INSTANCES,
      C3_PIPE_IO_BUFFER_SIZE,
      C3_PIPE_IO_BUFFER_SIZE,
      50,
      nil
    );

    if PipeHandle = INVALID_HANDLE_VALUE then
    begin
      if WaitForSingleObject(FStopEvent, 50) = WAIT_OBJECT_0 then
        Break;
      Continue;
    end;

    try
      ConnEvent := CreateEventA(nil, True, False, nil);
      if ConnEvent = 0 then
        Break;
      try
        FillChar(Ov, SizeOf(Ov), 0);
        Ov.hEvent := ConnEvent;
        Connected := False;

        if ConnectNamedPipe(PipeHandle, @Ov) then
          Connected := True
        else
        begin
          Err := GetLastError;
          if Err = ERROR_PIPE_CONNECTED_CODE then
            Connected := True
          else if Err = ERROR_IO_PENDING_CODE then
            Connected := WaitIoOrStop(PipeHandle, Ov, Dummy);
        end;

        if Connected and (not Terminated) and
           (WaitForSingleObject(FStopEvent, 0) <> WAIT_OBJECT_0) then
        begin
          FOwner.OnClientConnected;
          try
            ServeClientConnection(PipeHandle);
            FlushFileBuffers(PipeHandle);
          finally
            DisconnectNamedPipe(PipeHandle);
            FOwner.OnClientDisconnected;
          end;
        end;
      finally
        CloseHandle(ConnEvent);
      end;
    finally
      CloseHandle(PipeHandle);
    end;
  end;
end;

{------------------------------------------------------------------------------
  TC3ModBridgeServer
------------------------------------------------------------------------------}

constructor TC3ModBridgeServer.Create(const APipeName: AnsiString);
begin
  inherited Create;
  if APipeName <> '' then
    FPipeName := APipeName
  else
    FPipeName := C3_BRIDGE_DEFAULT_PIPE;

  FRunning := 0;
  FStopEvent := 0;
  FWorkerThread := nil;

  InitializeCriticalSection(FSnapshotLock);
  InitializeCriticalSection(FQueueLock);
  InitializeCriticalSection(FPluginLock);

  New(FSnapshots[0]);
  New(FSnapshots[1]);
  FillChar(FSnapshots[0]^, SizeOf(TC3GameTickSnapshot), 0);
  FillChar(FSnapshots[1]^, SizeOf(TC3GameTickSnapshot), 0);
  C3BridgeInitHeader(FSnapshots[0]^.Header, SizeOf(TC3GameTickSnapshot), 0);
  C3BridgeInitHeader(FSnapshots[1]^.Header, SizeOf(TC3GameTickSnapshot), 0);
  FActiveSnapIndex := 0;
  FSnapshotGen := 0;

  FQueueHead := 0;
  FQueueTail := 0;
  FQueueCount := 0;
  FillChar(FRateWindows, SizeOf(FRateWindows), 0);
  C3BridgeDefaultGuardConfig(FGuardConfig);

  FRequestsTotal := 0;
  FOrdersAccepted := 0;
  FOrdersRejected := 0;
  FSnapshotsPublished := 0;
  FConnectedClients := 0;
  FCmdStreamHash := FNV1A_OFFSET_BASIS;
  FLastValidationCode := C3_VAL_OK;

  FillChar(FPlugins, SizeOf(FPlugins), 0);
  FPluginCount := 0;

  FHostAPI.AbiVersion := C3_BRIDGE_ABI_VERSION;
  FHostAPI.StructSize := SizeOf(TC3ModHostAPI);
  FHostAPI.HostContext := Self;
  FHostAPI.GetSnapshot := HostApiGetSnapshot;
  FHostAPI.SubmitCommand := HostApiSubmitCommand;
  FHostAPI.GetStats := HostApiGetStats;
  FHostAPI.LogMessage := HostApiLogMessage;
end;

destructor TC3ModBridgeServer.Destroy;
begin
  Stop;
  UnloadAllPlugins;

  Dispose(FSnapshots[0]);
  Dispose(FSnapshots[1]);

  DeleteCriticalSection(FPluginLock);
  DeleteCriticalSection(FQueueLock);
  DeleteCriticalSection(FSnapshotLock);
  inherited Destroy;
end;

function TC3ModBridgeServer.Start: Boolean;
begin
  Result := False;
  if C3InterlockedCompareExchange(FRunning, 1, 0) <> 0 then
  begin
    Result := True;
    Exit;
  end;

  FStopEvent := CreateEventA(nil, True, False, nil);
  if FStopEvent = 0 then
  begin
    InterlockedExchange(FRunning, 0);
    Exit;
  end;

  FWorkerThread := TC3PipeServerThread.Create(Self, FStopEvent);
  {$IFDEF FPC}
  FWorkerThread.Start;
  {$ELSE}
  FWorkerThread.Resume;
  {$ENDIF}
  Result := True;
end;

procedure TC3ModBridgeServer.Stop;
begin
  if InterlockedExchange(FRunning, 0) = 0 then
    Exit;

  if FStopEvent <> 0 then
    SetEvent(FStopEvent);

  if FWorkerThread <> nil then
  begin
    FWorkerThread.Terminate;
    FWorkerThread.WaitFor;
    FWorkerThread.Free;
    FWorkerThread := nil;
  end;

  if FStopEvent <> 0 then
  begin
    CloseHandle(FStopEvent);
    FStopEvent := 0;
  end;
end;

function TC3ModBridgeServer.IsRunning: Boolean;
begin
  Result := FRunning <> 0;
end;

procedure TC3ModBridgeServer.OnClientConnected;
begin
  InterlockedIncrement(FConnectedClients);
end;

procedure TC3ModBridgeServer.OnClientDisconnected;
begin
  InterlockedDecrement(FConnectedClients);
end;

procedure TC3ModBridgeServer.PublishSnapshot(const Snapshot: TC3GameTickSnapshot);
var
  BackIdx: LongInt;
  Dest: PC3GameTickSnapshot;
begin
  // Prepare back buffer under lock-protected swap to guarantee tear-free snapshots
  EnterCriticalSection(FSnapshotLock);
  try
    BackIdx := 1 - FActiveSnapIndex;
    Dest := FSnapshots[BackIdx];
    Dest^ := Snapshot;
    Dest^.Header.Magic := C3_BRIDGE_MAGIC;
    Dest^.Header.AbiVersion := C3_BRIDGE_ABI_VERSION;
    Dest^.Header.StructSize := SizeOf(TC3GameTickSnapshot);
    Dest^.Header.MonotonicMs := C3GetMonotonicMs;
    Inc(FSnapshotGen);
    Dest^.SnapshotGen := FSnapshotGen;
    if Dest^.PlayerCount < 0 then Dest^.PlayerCount := 0;
    if Dest^.PlayerCount > C3_MAX_PLAYERS then Dest^.PlayerCount := C3_MAX_PLAYERS;
    if Dest^.EntityCount < 0 then Dest^.EntityCount := 0;
    if Dest^.EntityCount > C3_MAX_SNAPSHOT_UNITS then Dest^.EntityCount := C3_MAX_SNAPSHOT_UNITS;
    if Dest^.TotalEntityCount < Dest^.EntityCount then
      Dest^.TotalEntityCount := Dest^.EntityCount;
    Dest^.StateChecksum := C3BridgeComputeSnapshotChecksum(Dest^);
    FActiveSnapIndex := BackIdx;
    Inc(FSnapshotsPublished);
  finally
    LeaveCriticalSection(FSnapshotLock);
  end;
end;

function TC3ModBridgeServer.ReadSnapshot(out OutSnapshot: TC3GameTickSnapshot): Boolean;
begin
  EnterCriticalSection(FSnapshotLock);
  try
    OutSnapshot := FSnapshots[FActiveSnapIndex]^;
    Result := True;
  finally
    LeaveCriticalSection(FSnapshotLock);
  end;
end;

function TC3ModBridgeServer.FindEntityInSnapshot(const Snap: TC3GameTickSnapshot;
  Handle: UInt32; out EntityIdx: Int32): Boolean;
var
  I, Count: Int32;
begin
  Result := False;
  EntityIdx := -1;
  Count := Snap.EntityCount;
  if Count > C3_MAX_SNAPSHOT_UNITS then
    Count := C3_MAX_SNAPSHOT_UNITS;
  for I := 0 to Count - 1 do
  begin
    if Snap.Entities[I].Handle = Handle then
    begin
      EntityIdx := I;
      Result := True;
      Exit;
    end;
  end;
end;

function CommandRequiresUnits(CmdType: Int32): Boolean;
begin
  Result := (CmdType <> C3_CMD_MARKET_TRADE);
end;

function CommandHasSpatialTarget(CmdType: Int32): Boolean;
begin
  Result := (CmdType = C3_CMD_MOVE) or (CmdType = C3_CMD_ATTACK_MOVE) or
            (CmdType = C3_CMD_PATROL) or (CmdType = C3_CMD_BUILD) or
            (CmdType = C3_CMD_SET_RALLY);
end;

function CommandRequiresTargetHandle(CmdType: Int32): Boolean;
begin
  Result := (CmdType = C3_CMD_ATTACK_TARGET) or (CmdType = C3_CMD_GATHER) or
            (CmdType = C3_CMD_GARRISON);
end;

function CommandRequiresProtoId(CmdType: Int32): Boolean;
begin
  Result := (CmdType = C3_CMD_BUILD) or (CmdType = C3_CMD_TRAIN) or
            (CmdType = C3_CMD_RESEARCH);
end;

function TC3ModBridgeServer.ValidateCommandLocked(const Snap: TC3GameTickSnapshot;
  var Cmd: TC3UnitCommand; out Detail: AnsiString): TC3ValidationResult;
var
  I, J, EntIdx: Int32;
  NowMs: Int64;
  PlayerMaskBit: UInt32;
begin
  Detail := '';

  // 1. C-ABI header verification
  if (Cmd.Header.Magic <> C3_BRIDGE_MAGIC) or
     (Cmd.Header.AbiVersion <> C3_BRIDGE_ABI_VERSION) or
     (Cmd.Header.StructSize <> SizeOf(TC3UnitCommand)) then
  begin
    Detail := 'Invalid TC3BridgeHeader magic/version/struct_size';
    Result := C3_VAL_ERR_BAD_HEADER;
    Exit;
  end;

  // 2. Determinism & replay safety guards
  if (Snap.IsReplay <> 0) and (not FGuardConfig.AllowReplayCommands) then
  begin
    Detail := 'Replay playback is read-only; external orders rejected';
    Result := C3_VAL_ERR_REPLAY_LOCKED;
    Exit;
  end;

  if ((Snap.IsNetworkGame <> 0) or (Snap.GameMode = C3_GAMEMODE_MULTIPLAYER)) and
     (not FGuardConfig.AllowNetworkCommands) then
  begin
    Detail := 'Multiplayer determinism guard blocks external AI bridge commands';
    Result := C3_VAL_ERR_NETWORK_BLOCKED;
    Exit;
  end;

  if (Snap.Paused <> 0) and (not FGuardConfig.AllowPausedCommands) then
  begin
    Detail := 'Simulation is paused';
    Result := C3_VAL_ERR_GAME_PAUSED;
    Exit;
  end;

  if Cmd.ExecuteTick > 0 then
  begin
    if Cmd.ExecuteTick < Snap.Header.TickNumber then
    begin
      Detail := 'execute_tick is earlier than current simulation tick';
      Result := C3_VAL_ERR_STALE_TICK;
      Exit;
    end;
    if Cmd.ExecuteTick > Snap.Header.TickNumber + C3_MAX_SCHEDULE_AHEAD_TICKS then
    begin
      Detail := 'execute_tick exceeds maximum schedule-ahead horizon';
      Result := C3_VAL_ERR_TICK_TOO_FAR;
      Exit;
    end;
  end
  else
  begin
    // Default deterministic execution on next simulation tick
    Cmd.ExecuteTick := Snap.Header.TickNumber + 1;
  end;

  // 3. Command type & player bounds
  if (Cmd.CommandType < C3_CMD_MOVE) or (Cmd.CommandType > C3_CMD_MAX) then
  begin
    Detail := 'Unsupported command_type ' + InvariantIntToStr(Cmd.CommandType);
    Result := C3_VAL_ERR_INVALID_CMD;
    Exit;
  end;

  if (Cmd.PlayerId < 0) or (Cmd.PlayerId >= C3_MAX_PLAYERS) or
     ((Snap.PlayerCount > 0) and (Cmd.PlayerId >= Snap.PlayerCount)) then
  begin
    Detail := 'player_id out of range';
    Result := C3_VAL_ERR_INVALID_PLAYER;
    Exit;
  end;

  PlayerMaskBit := UInt32(1) shl UInt32(Cmd.PlayerId);
  if (FGuardConfig.ControlledPlayerMask and PlayerMaskBit) = 0 then
  begin
    Detail := 'Player ' + InvariantIntToStr(Cmd.PlayerId) + ' is not enabled in ControlledPlayerMask';
    Result := C3_VAL_ERR_PLAYER_NOT_ALLOWED;
    Exit;
  end;

  if (Snap.PlayerCount > Cmd.PlayerId) and
     ((Snap.Players[Cmd.PlayerId].Flags and C3_PLAYER_FLAG_ALIVE) = 0) then
  begin
    Detail := 'Player ' + InvariantIntToStr(Cmd.PlayerId) + ' is defeated or inactive';
    Result := C3_VAL_ERR_PLAYER_DEAD;
    Exit;
  end;

  // 4. Unit handle count, validity, duplicate check, and ownership verification
  if (Cmd.UnitCount < 0) or (Cmd.UnitCount > C3_MAX_UNIT_HANDLES_PER_CMD) then
  begin
    Detail := 'unit_count exceeds C3_MAX_UNIT_HANDLES_PER_CMD (64)';
    Result := C3_VAL_ERR_TOO_MANY_UNITS;
    Exit;
  end;

  if CommandRequiresUnits(Cmd.CommandType) and (Cmd.UnitCount = 0) then
  begin
    Detail := 'Command "' + C3BridgeCommandName(Cmd.CommandType) + '" requires at least 1 unit handle';
    Result := C3_VAL_ERR_NO_UNITS;
    Exit;
  end;

  for I := 0 to Cmd.UnitCount - 1 do
  begin
    if Cmd.UnitHandles[I] = 0 then
    begin
      Detail := 'Unit handle 0 is invalid';
      Result := C3_VAL_ERR_INVALID_HANDLE;
      Exit;
    end;
    for J := I + 1 to Cmd.UnitCount - 1 do
    begin
      if Cmd.UnitHandles[I] = Cmd.UnitHandles[J] then
      begin
        Detail := 'Duplicate unit handle ' + InvariantUIntToStr(Cmd.UnitHandles[I]);
        Result := C3_VAL_ERR_INVALID_HANDLE;
        Exit;
      end;
    end;
    if FGuardConfig.EnforceUnitOwnership and (Snap.EntityCount > 0) then
    begin
      if FindEntityInSnapshot(Snap, Cmd.UnitHandles[I], EntIdx) then
      begin
        if Snap.Entities[EntIdx].OwnerId <> Cmd.PlayerId then
        begin
          Detail := 'Unit handle ' + InvariantUIntToStr(Cmd.UnitHandles[I]) +
            ' is owned by player ' + InvariantIntToStr(Snap.Entities[EntIdx].OwnerId) +
            ', not player ' + InvariantIntToStr(Cmd.PlayerId);
          Result := C3_VAL_ERR_OWNERSHIP_VIOLATION;
          Exit;
        end;
      end
      else if Snap.EntityCount = Snap.TotalEntityCount then
      begin
        Detail := 'Unit handle ' + InvariantUIntToStr(Cmd.UnitHandles[I]) +
          ' does not exist in active tick snapshot';
        Result := C3_VAL_ERR_OWNERSHIP_VIOLATION;
        Exit;
      end;
    end;
  end;

  // 5. Coordinate finite & map bounds validation
  if (not IsFiniteSingle(Cmd.TargetX)) or (not IsFiniteSingle(Cmd.TargetY)) or
     (not IsFiniteSingle(Cmd.TargetZ)) then
  begin
    Detail := 'Non-finite (NaN/Inf) target coordinate';
    Result := C3_VAL_ERR_OUT_OF_BOUNDS;
    Exit;
  end;

  if FGuardConfig.EnforceMapBounds and CommandHasSpatialTarget(Cmd.CommandType) then
  begin
    if (Snap.MapWidth > 0.0) and ((Cmd.TargetX < 0.0) or (Cmd.TargetX > Snap.MapWidth)) then
    begin
      Detail := 'target_x out of map bounds [0, ' + InvariantFloatToStr(Snap.MapWidth, 1) + ']';
      Result := C3_VAL_ERR_OUT_OF_BOUNDS;
      Exit;
    end;
    if (Snap.MapHeight > 0.0) and ((Cmd.TargetY < 0.0) or (Cmd.TargetY > Snap.MapHeight)) then
    begin
      Detail := 'target_y out of map bounds [0, ' + InvariantFloatToStr(Snap.MapHeight, 1) + ']';
      Result := C3_VAL_ERR_OUT_OF_BOUNDS;
      Exit;
    end;
  end;

  // 6. Command-specific parameter validation
  if CommandRequiresTargetHandle(Cmd.CommandType) and (Cmd.TargetHandle = 0) then
  begin
    Detail := 'Command requires non-zero target_handle';
    Result := C3_VAL_ERR_INVALID_PARAMS;
    Exit;
  end;

  if CommandRequiresProtoId(Cmd.CommandType) and (Cmd.ProtoTypeId <= 0) then
  begin
    Detail := 'Command requires proto_id > 0';
    Result := C3_VAL_ERR_INVALID_PARAMS;
    Exit;
  end;

  // 7. Per-player rate limiting (sliding 1s window + per-tick cap)
  NowMs := C3GetMonotonicMs;
  if (FRateWindows[Cmd.PlayerId].WindowStartMs = 0) or
     (NowMs - FRateWindows[Cmd.PlayerId].WindowStartMs >= 1000) then
  begin
    FRateWindows[Cmd.PlayerId].WindowStartMs := NowMs;
    FRateWindows[Cmd.PlayerId].WindowCount := 0;
  end;

  if FRateWindows[Cmd.PlayerId].LastTick <> Snap.Header.TickNumber then
  begin
    FRateWindows[Cmd.PlayerId].LastTick := Snap.Header.TickNumber;
    FRateWindows[Cmd.PlayerId].TickCount := 0;
  end;

  if (FGuardConfig.MaxCommandsPerSecond > 0) and
     (FRateWindows[Cmd.PlayerId].WindowCount >= FGuardConfig.MaxCommandsPerSecond) then
  begin
    Detail := 'Exceeded MaxCommandsPerSecond (' +
      InvariantIntToStr(FGuardConfig.MaxCommandsPerSecond) + ')';
    Result := C3_VAL_ERR_RATE_LIMITED;
    Exit;
  end;

  if (FGuardConfig.MaxCommandsPerTick > 0) and
     (FRateWindows[Cmd.PlayerId].TickCount >= FGuardConfig.MaxCommandsPerTick) then
  begin
    Detail := 'Exceeded MaxCommandsPerTick (' +
      InvariantIntToStr(FGuardConfig.MaxCommandsPerTick) + ')';
    Result := C3_VAL_ERR_RATE_LIMITED;
    Exit;
  end;

  // 8. Queue capacity check
  if FQueueCount >= C3_CMD_QUEUE_CAPACITY then
  begin
    Detail := 'Command queue full';
    Result := C3_VAL_ERR_QUEUE_FULL;
    Exit;
  end;

  // Update rate window counters on accept
  Inc(FRateWindows[Cmd.PlayerId].WindowCount);
  Inc(FRateWindows[Cmd.PlayerId].TickCount);
  Result := C3_VAL_OK;
end;

function TC3ModBridgeServer.SubmitCommand(const Cmd: TC3UnitCommand;
  out Detail: AnsiString): TC3ValidationResult;
var
  Snap: PC3GameTickSnapshot;
  LocalCmd: TC3UnitCommand;
begin
  Detail := '';
  LocalCmd := Cmd;

  New(Snap);
  try
    ReadSnapshot(Snap^);

    EnterCriticalSection(FQueueLock);
    try
      Result := ValidateCommandLocked(Snap^, LocalCmd, Detail);
      FLastValidationCode := Result;
      if Result = C3_VAL_OK then
      begin
        LocalCmd.Flags := LocalCmd.Flags or C3_CMD_FLAG_REPLAY_RECORDED;
        FCmdQueue[FQueueTail] := LocalCmd;
        FQueueTail := (FQueueTail + 1) mod C3_CMD_QUEUE_CAPACITY;
        Inc(FQueueCount);
        Inc(FOrdersAccepted);
        FCmdStreamHash := C3BridgeComputeCommandHash(LocalCmd, FCmdStreamHash);
      end
      else
        Inc(FOrdersRejected);
    finally
      LeaveCriticalSection(FQueueLock);
    end;
  finally
    Dispose(Snap);
  end;
end;

function TC3ModBridgeServer.PopCommand(out OutCmd: TC3UnitCommand): Boolean;
begin
  EnterCriticalSection(FQueueLock);
  try
    if FQueueCount > 0 then
    begin
      OutCmd := FCmdQueue[FQueueHead];
      FQueueHead := (FQueueHead + 1) mod C3_CMD_QUEUE_CAPACITY;
      Dec(FQueueCount);
      Result := True;
    end
    else
    begin
      FillChar(OutCmd, SizeOf(OutCmd), 0);
      Result := False;
    end;
  finally
    LeaveCriticalSection(FQueueLock);
  end;
end;

function TC3ModBridgeServer.PendingCommandCount: Int32;
begin
  EnterCriticalSection(FQueueLock);
  try
    Result := FQueueCount;
  finally
    LeaveCriticalSection(FQueueLock);
  end;
end;

procedure TC3ModBridgeServer.ClearCommandQueue;
begin
  EnterCriticalSection(FQueueLock);
  try
    FQueueHead := 0;
    FQueueTail := 0;
    FQueueCount := 0;
  finally
    LeaveCriticalSection(FQueueLock);
  end;
end;

procedure TC3ModBridgeServer.SetGuardConfig(const Config: TC3BridgeGuardConfig);
begin
  EnterCriticalSection(FQueueLock);
  try
    FGuardConfig := Config;
  finally
    LeaveCriticalSection(FQueueLock);
  end;
end;

function TC3ModBridgeServer.GetGuardConfig: TC3BridgeGuardConfig;
begin
  EnterCriticalSection(FQueueLock);
  try
    Result := FGuardConfig;
  finally
    LeaveCriticalSection(FQueueLock);
  end;
end;

procedure TC3ModBridgeServer.ResetRateLimits;
begin
  EnterCriticalSection(FQueueLock);
  try
    FillChar(FRateWindows, SizeOf(FRateWindows), 0);
  finally
    LeaveCriticalSection(FQueueLock);
  end;
end;

{------------------------------------------------------------------------------
  JSON-Line RPC Handlers
------------------------------------------------------------------------------}

function TC3ModBridgeServer.HandleRpcPing(const ReqIdJson: AnsiString): AnsiString;
var
  Snap: PC3GameTickSnapshot;
  ArchStr: AnsiString;
begin
  {$IFDEF CPUX86_64}
  ArchStr := 'x86_64';
  {$ELSE}
  ArchStr := 'x86';
  {$ENDIF}

  New(Snap);
  try
    ReadSnapshot(Snap^);
    Result := '{"id":' + ReqIdJson + ',"ok":true,"result":{' +
      '"pong":true,' +
      '"protocol_version":' + InvariantIntToStr(C3_BRIDGE_PROTOCOL_VERSION) + ',' +
      '"abi_version":' + InvariantIntToStr(C3_BRIDGE_ABI_VERSION) + ',' +
      '"arch":' + JsonQuote(ArchStr) + ',' +
      '"pipe":' + JsonQuote(FPipeName) + ',' +
      '"tick":' + InvariantIntToStr(Snap^.Header.TickNumber) + ',' +
      '"monotonic_ms":' + InvariantIntToStr(C3GetMonotonicMs) +
      '}}';
  finally
    Dispose(Snap);
  end;
end;

function TC3ModBridgeServer.HandleRpcGetState(const ReqIdJson,
  ParamsJson: AnsiString): AnsiString;
var
  Snap: PC3GameTickSnapshot;
  IncludeEntities: Boolean;
  FilterPlayerId, Offset, Limit, I, Emitted, Matched: Int32;
  PlayersJson, EntitiesJson: AnsiString;
begin
  IncludeEntities := True;
  FilterPlayerId := -1;
  Offset := 0;
  Limit := 128;

  if ParamsJson <> '' then
  begin
    IncludeEntities := JsonGetBool(ParamsJson, 'include_entities', True);
    FilterPlayerId := Int32(JsonGetInt64(ParamsJson, 'player_id', -1));
    Offset := Int32(JsonGetInt64(ParamsJson, 'offset', 0));
    Limit := Int32(JsonGetInt64(ParamsJson, 'limit', 128));
  end;

  if Offset < 0 then Offset := 0;
  if Limit < 0 then Limit := 0;
  if Limit > C3_MAX_SNAPSHOT_UNITS then Limit := C3_MAX_SNAPSHOT_UNITS;

  New(Snap);
  try
    ReadSnapshot(Snap^);

    PlayersJson := '[';
    for I := 0 to Snap^.PlayerCount - 1 do
    begin
      if I > 0 then
        PlayersJson := PlayersJson + ',';
      PlayersJson := PlayersJson + '{' +
        '"player_id":' + InvariantIntToStr(Snap^.Players[I].PlayerId) + ',' +
        '"team_id":' + InvariantIntToStr(Snap^.Players[I].TeamId) + ',' +
        '"nation_id":' + InvariantIntToStr(Snap^.Players[I].NationId) + ',' +
        '"control_mode":' + InvariantIntToStr(Snap^.Players[I].ControlMode) + ',' +
        '"flags":' + InvariantUIntToStr(Snap^.Players[I].Flags) + ',' +
        '"name":' + JsonQuote(C3BufToAnsiString(@Snap^.Players[I].Name[0], 32)) + ',' +
        '"population":' + InvariantIntToStr(Snap^.Players[I].Population) + ',' +
        '"pop_limit":' + InvariantIntToStr(Snap^.Players[I].PopLimit) + ',' +
        '"unit_count":' + InvariantIntToStr(Snap^.Players[I].UnitCount) + ',' +
        '"peasant_count":' + InvariantIntToStr(Snap^.Players[I].PeasantCount) + ',' +
        '"military_count":' + InvariantIntToStr(Snap^.Players[I].MilitaryCount) + ',' +
        '"building_count":' + InvariantIntToStr(Snap^.Players[I].BuildingCount) + ',' +
        '"idle_peasants":' + InvariantIntToStr(Snap^.Players[I].IdlePeasantCount) + ',' +
        '"score":' + InvariantIntToStr(Snap^.Players[I].Score) + ',' +
        '"base_x":' + InvariantFloatToStr(Snap^.Players[I].BaseCenterX, 2) + ',' +
        '"base_y":' + InvariantFloatToStr(Snap^.Players[I].BaseCenterY, 2) + ',' +
        '"resources":{' +
          '"wood":' + InvariantIntToStr(Snap^.Players[I].Wood) + ',' +
          '"food":' + InvariantIntToStr(Snap^.Players[I].Food) + ',' +
          '"stone":' + InvariantIntToStr(Snap^.Players[I].Stone) + ',' +
          '"gold":' + InvariantIntToStr(Snap^.Players[I].Gold) + ',' +
          '"iron":' + InvariantIntToStr(Snap^.Players[I].Iron) + ',' +
          '"coal":' + InvariantIntToStr(Snap^.Players[I].Coal) +
        '}}';
    end;
    PlayersJson := PlayersJson + ']';

    EntitiesJson := '[';
    Emitted := 0;
    Matched := 0;
    if IncludeEntities then
    begin
      for I := 0 to Snap^.EntityCount - 1 do
      begin
        if (FilterPlayerId >= 0) and (Snap^.Entities[I].OwnerId <> FilterPlayerId) then
          Continue;
        if (Matched >= Offset) and (Emitted < Limit) then
        begin
          if Emitted > 0 then
            EntitiesJson := EntitiesJson + ',';
          EntitiesJson := EntitiesJson + '{' +
            '"handle":' + InvariantUIntToStr(Snap^.Entities[I].Handle) + ',' +
            '"owner_id":' + InvariantIntToStr(Snap^.Entities[I].OwnerId) + ',' +
            '"type_id":' + InvariantIntToStr(Snap^.Entities[I].TypeId) + ',' +
            '"kind":' + InvariantIntToStr(Snap^.Entities[I].EntityKind) + ',' +
            '"flags":' + InvariantUIntToStr(Snap^.Entities[I].Flags) + ',' +
            '"order":' + InvariantIntToStr(Snap^.Entities[I].OrderCode) + ',' +
            '"x":' + InvariantFloatToStr(Snap^.Entities[I].PosX, 2) + ',' +
            '"y":' + InvariantFloatToStr(Snap^.Entities[I].PosY, 2) + ',' +
            '"z":' + InvariantFloatToStr(Snap^.Entities[I].PosZ, 2) + ',' +
            '"hp":' + InvariantFloatToStr(Snap^.Entities[I].Health, 2) + ',' +
            '"max_hp":' + InvariantFloatToStr(Snap^.Entities[I].MaxHealth, 2) + ',' +
            '"build_progress":' + InvariantFloatToStr(Snap^.Entities[I].BuildProgress, 3) + ',' +
            '"target_handle":' + InvariantUIntToStr(Snap^.Entities[I].TargetHandle) + ',' +
            '"queue_length":' + InvariantIntToStr(Snap^.Entities[I].QueueLength) +
            '}';
          Inc(Emitted);
        end;
        Inc(Matched);
      end;
    end;
    EntitiesJson := EntitiesJson + ']';

    Result := '{"id":' + ReqIdJson + ',"ok":true,"result":{' +
      '"tick":' + InvariantIntToStr(Snap^.Header.TickNumber) + ',' +
      '"snapshot_gen":' + InvariantIntToStr(Snap^.SnapshotGen) + ',' +
      '"monotonic_ms":' + InvariantIntToStr(Snap^.Header.MonotonicMs) + ',' +
      '"game_time_sec":' + InvariantFloatToStr(Snap^.GameTimeSec, 3) + ',' +
      '"speed_multiplier":' + InvariantFloatToStr(Snap^.SpeedMultiplier, 3) + ',' +
      '"map_width":' + InvariantFloatToStr(Snap^.MapWidth, 2) + ',' +
      '"map_height":' + InvariantFloatToStr(Snap^.MapHeight, 2) + ',' +
      '"game_mode":' + InvariantIntToStr(Snap^.GameMode) + ',' +
      '"paused":' + JsonBool(Snap^.Paused <> 0) + ',' +
      '"is_network_game":' + JsonBool(Snap^.IsNetworkGame <> 0) + ',' +
      '"is_replay":' + JsonBool(Snap^.IsReplay <> 0) + ',' +
      '"local_player_id":' + InvariantIntToStr(Snap^.LocalPlayerId) + ',' +
      '"state_checksum":' + InvariantUIntToStr(Snap^.StateChecksum) + ',' +
      '"players":' + PlayersJson + ',' +
      '"entities_total":' + InvariantIntToStr(Snap^.TotalEntityCount) + ',' +
      '"entities_matched":' + InvariantIntToStr(Matched) + ',' +
      '"entities_offset":' + InvariantIntToStr(Offset) + ',' +
      '"entities":' + EntitiesJson +
      '}}';
  finally
    Dispose(Snap);
  end;
end;

function TC3ModBridgeServer.HandleRpcIssueOrder(const ReqIdJson,
  ParamsJson: AnsiString): AnsiString;
var
  Cmd: TC3UnitCommand;
  CmdName, UnitsRaw, Detail: AnsiString;
  ParsedUnits: Int32;
  ValRes: TC3ValidationResult;
  Stats: TC3BridgeStats;
  ReqIdInt: Int64;
begin
  if ParamsJson = '' then
  begin
    Result := '{"id":' + ReqIdJson + ',"ok":false,"error":{"code":' +
      InvariantIntToStr(C3_VAL_ERR_INVALID_PARAMS) +
      ',"reason":"invalid_params","detail":"Missing params object"}}';
    Exit;
  end;

  FillChar(Cmd, SizeOf(Cmd), 0);
  C3BridgeInitHeader(Cmd.Header, SizeOf(TC3UnitCommand), 0);

  ReqIdInt := ParseInvariantInt64(ReqIdJson, 0);
  if ReqIdInt >= 0 then
    Cmd.RequestId := UInt32(ReqIdInt and $FFFFFFFF);

  CmdName := JsonGetString(ParamsJson, 'command', '');
  if CmdName <> '' then
    Cmd.CommandType := C3BridgeCommandFromName(CmdName)
  else
    Cmd.CommandType := Int32(JsonGetInt64(ParamsJson, 'command_type', C3_CMD_NONE));

  Cmd.PlayerId := Int32(JsonGetInt64(ParamsJson, 'player_id', 0));
  Cmd.TargetHandle := UInt32(JsonGetInt64(ParamsJson, 'target_handle', 0));
  Cmd.ProtoTypeId := Int32(JsonGetInt64(ParamsJson, 'proto_id', 0));
  Cmd.Param0 := Int32(JsonGetInt64(ParamsJson, 'param0', 0));
  Cmd.Param1 := Int32(JsonGetInt64(ParamsJson, 'param1', 0));
  Cmd.TargetX := JsonGetDouble(ParamsJson, 'target_x', 0.0);
  Cmd.TargetY := JsonGetDouble(ParamsJson, 'target_y', 0.0);
  Cmd.TargetZ := JsonGetDouble(ParamsJson, 'target_z', 0.0);
  Cmd.Flags := UInt32(JsonGetInt64(ParamsJson, 'flags', 0));
  Cmd.ExecuteTick := JsonGetInt64(ParamsJson, 'execute_tick', 0);

  if JsonFindFieldRaw(ParamsJson, 'units', UnitsRaw) then
  begin
    if not JsonParseUInt32Array(UnitsRaw, Cmd.UnitHandles, C3_MAX_UNIT_HANDLES_PER_CMD, ParsedUnits) then
    begin
      Result := '{"id":' + ReqIdJson + ',"ok":false,"error":{"code":' +
        InvariantIntToStr(C3_VAL_ERR_INVALID_HANDLE) +
        ',"reason":"invalid_handle","detail":"Malformed units integer array"}}';
      Exit;
    end;
    Cmd.UnitCount := ParsedUnits;
  end;

  ValRes := SubmitCommand(Cmd, Detail);
  if ValRes = C3_VAL_OK then
  begin
    GetStats(Stats);
    Result := '{"id":' + ReqIdJson + ',"ok":true,"result":{' +
      '"accepted":true,' +
      '"validation_code":0,' +
      '"command":' + JsonQuote(C3BridgeCommandName(Cmd.CommandType)) + ',' +
      '"queue_depth":' + InvariantIntToStr(Stats.QueueDepth) + ',' +
      '"cmd_stream_hash":' + InvariantUIntToStr(Stats.CmdStreamHash) +
      '}}';
  end
  else
  begin
    Result := '{"id":' + ReqIdJson + ',"ok":false,"error":{' +
      '"code":' + InvariantIntToStr(ValRes) + ',' +
      '"reason":' + JsonQuote(C3BridgeValidationReason(ValRes)) + ',' +
      '"detail":' + JsonQuote(Detail) +
      '}}';
  end;
end;

function TC3ModBridgeServer.HandleRpcGetStats(const ReqIdJson: AnsiString): AnsiString;
var
  Stats: TC3BridgeStats;
  AbiReport: AnsiString;
  AbiOk: Boolean;
begin
  GetStats(Stats);
  AbiOk := C3BridgeVerifyABILayout(AbiReport);
  Result := '{"id":' + ReqIdJson + ',"ok":true,"result":{' +
    '"requests_total":' + InvariantIntToStr(Stats.RequestsTotal) + ',' +
    '"orders_accepted":' + InvariantIntToStr(Stats.OrdersAccepted) + ',' +
    '"orders_rejected":' + InvariantIntToStr(Stats.OrdersRejected) + ',' +
    '"snapshots_published":' + InvariantIntToStr(Stats.SnapshotsPublished) + ',' +
    '"queue_depth":' + InvariantIntToStr(Stats.QueueDepth) + ',' +
    '"queue_capacity":' + InvariantIntToStr(Stats.QueueCapacity) + ',' +
    '"connected_clients":' + InvariantIntToStr(Stats.ConnectedClients) + ',' +
    '"plugins_loaded":' + InvariantIntToStr(Stats.PluginsLoaded) + ',' +
    '"cmd_stream_hash":' + InvariantUIntToStr(Stats.CmdStreamHash) + ',' +
    '"last_validation_code":' + InvariantIntToStr(Stats.LastValidationCode) + ',' +
    '"abi_layout_valid":' + JsonBool(AbiOk) +
    '}}';
end;

function TC3ModBridgeServer.HandleRpcListPlugins(const ReqIdJson: AnsiString): AnsiString;
var
  I, Emitted: Int32;
  ItemsJson, VerStr: AnsiString;
begin
  ItemsJson := '[';
  Emitted := 0;
  EnterCriticalSection(FPluginLock);
  try
    for I := 0 to C3_MAX_PLUGINS - 1 do
    begin
      if FPlugins[I].Active then
      begin
        if Emitted > 0 then
          ItemsJson := ItemsJson + ',';
        VerStr := InvariantUIntToStr(FPlugins[I].Info.PluginVersionMajor) + '.' +
                  InvariantUIntToStr(FPlugins[I].Info.PluginVersionMinor) + '.' +
                  InvariantUIntToStr(FPlugins[I].Info.PluginVersionPatch);
        ItemsJson := ItemsJson + '{' +
          '"plugin_id":' + JsonQuote(C3BufToAnsiString(@FPlugins[I].Info.PluginId[0], 64)) + ',' +
          '"name":' + JsonQuote(C3BufToAnsiString(@FPlugins[I].Info.Name[0], 64)) + ',' +
          '"author":' + JsonQuote(C3BufToAnsiString(@FPlugins[I].Info.Author[0], 64)) + ',' +
          '"version":' + JsonQuote(VerStr) + ',' +
          '"capabilities":' + InvariantUIntToStr(FPlugins[I].Info.Capabilities) +
          '}';
        Inc(Emitted);
      end;
    end;
  finally
    LeaveCriticalSection(FPluginLock);
  end;
  ItemsJson := ItemsJson + ']';

  Result := '{"id":' + ReqIdJson + ',"ok":true,"result":{"plugins":' + ItemsJson + '}}';
end;

function TC3ModBridgeServer.ProcessJsonLine(const RequestLine: AnsiString): AnsiString;
var
  ReqIdRaw, MethodName, ParamsRaw: AnsiString;
begin
  EnterCriticalSection(FQueueLock);
  try
    Inc(FRequestsTotal);
  finally
    LeaveCriticalSection(FQueueLock);
  end;

  if not JsonFindFieldRaw(RequestLine, 'id', ReqIdRaw) then
    ReqIdRaw := 'null';

  MethodName := LowerCase(JsonGetString(RequestLine, 'method', ''));
  if not JsonFindFieldRaw(RequestLine, 'params', ParamsRaw) then
    ParamsRaw := '';

  if MethodName = 'ping' then
    Result := HandleRpcPing(ReqIdRaw)
  else if MethodName = 'get_state' then
    Result := HandleRpcGetState(ReqIdRaw, ParamsRaw)
  else if MethodName = 'issue_order' then
    Result := HandleRpcIssueOrder(ReqIdRaw, ParamsRaw)
  else if MethodName = 'get_stats' then
    Result := HandleRpcGetStats(ReqIdRaw)
  else if MethodName = 'list_plugins' then
    Result := HandleRpcListPlugins(ReqIdRaw)
  else
    Result := '{"id":' + ReqIdRaw + ',"ok":false,"error":{"code":404,"reason":"unknown_method","detail":' +
      JsonQuote('Unknown RPC method: ' + MethodName) + '}}';
end;

{------------------------------------------------------------------------------
  Native C-ABI Plugin Host
------------------------------------------------------------------------------}

function TC3ModBridgeServer.RegisterInProcessPlugin(const Info: TC3ModPluginInfo;
  OnTick: TC3ModOnTickFn; Shutdown: TC3ModShutdownFn): Boolean;
var
  I: Int32;
begin
  Result := False;
  if (Info.Header.Magic <> C3_BRIDGE_MAGIC) or
     (Info.Header.AbiVersion <> C3_BRIDGE_ABI_VERSION) or
     (Info.Header.StructSize <> SizeOf(TC3ModPluginInfo)) then
    Exit;

  EnterCriticalSection(FPluginLock);
  try
    for I := 0 to C3_MAX_PLUGINS - 1 do
    begin
      if not FPlugins[I].Active then
      begin
        FPlugins[I].Active := True;
        FPlugins[I].ModuleHandle := 0;
        FPlugins[I].Info := Info;
        FPlugins[I].OnTick := OnTick;
        FPlugins[I].Shutdown := Shutdown;
        Inc(FPluginCount);
        Result := True;
        Exit;
      end;
    end;
  finally
    LeaveCriticalSection(FPluginLock);
  end;
end;

function TC3ModBridgeServer.LoadPluginDLL(const DllPath: AnsiString;
  out ErrorMsg: AnsiString): Boolean;
var
  Lib: HMODULE;
  QueryFn: TC3ModQueryInfoFn;
  InitFn: TC3ModInitFn;
  TickFn: TC3ModOnTickFn;
  ShutFn: TC3ModShutdownFn;
  Info: TC3ModPluginInfo;
  I: Int32;
begin
  Result := False;
  ErrorMsg := '';

  Lib := LoadLibraryA(PAnsiChar(DllPath));
  if Lib = 0 then
  begin
    ErrorMsg := 'LoadLibraryA failed for "' + DllPath + '" (Win32 error ' +
      InvariantIntToStr(GetLastError) + ')';
    Exit;
  end;

  @QueryFn := GetProcAddress(Lib, 'C3Mod_QueryInfo');
  @InitFn := GetProcAddress(Lib, 'C3Mod_Init');
  @TickFn := GetProcAddress(Lib, 'C3Mod_OnTick');
  @ShutFn := GetProcAddress(Lib, 'C3Mod_Shutdown');

  if (@QueryFn = nil) or (@InitFn = nil) then
  begin
    ErrorMsg := 'Plugin DLL missing required exports C3Mod_QueryInfo / C3Mod_Init';
    FreeLibrary(Lib);
    Exit;
  end;

  FillChar(Info, SizeOf(Info), 0);
  if (QueryFn(@Info) = 0) or
     (Info.Header.Magic <> C3_BRIDGE_MAGIC) or
     (Info.Header.AbiVersion <> C3_BRIDGE_ABI_VERSION) or
     (Info.Header.StructSize <> SizeOf(TC3ModPluginInfo)) then
  begin
    ErrorMsg := 'Plugin ABI handshake failed (magic/version/size mismatch)';
    FreeLibrary(Lib);
    Exit;
  end;

  if InitFn(@FHostAPI) = 0 then
  begin
    ErrorMsg := 'Plugin C3Mod_Init returned failure';
    FreeLibrary(Lib);
    Exit;
  end;

  EnterCriticalSection(FPluginLock);
  try
    for I := 0 to C3_MAX_PLUGINS - 1 do
    begin
      if not FPlugins[I].Active then
      begin
        FPlugins[I].Active := True;
        FPlugins[I].ModuleHandle := Lib;
        FPlugins[I].Info := Info;
        FPlugins[I].OnTick := TickFn;
        FPlugins[I].Shutdown := ShutFn;
        Inc(FPluginCount);
        Result := True;
        Exit;
      end;
    end;
  finally
    LeaveCriticalSection(FPluginLock);
  end;

  ErrorMsg := 'Maximum plugin limit reached';
  if @ShutFn <> nil then
    ShutFn;
  FreeLibrary(Lib);
end;

procedure TC3ModBridgeServer.UnloadAllPlugins;
var
  I: Int32;
begin
  EnterCriticalSection(FPluginLock);
  try
    for I := 0 to C3_MAX_PLUGINS - 1 do
    begin
      if FPlugins[I].Active then
      begin
        if @FPlugins[I].Shutdown <> nil then
          FPlugins[I].Shutdown;
        if FPlugins[I].ModuleHandle <> 0 then
          FreeLibrary(FPlugins[I].ModuleHandle);
        FillChar(FPlugins[I], SizeOf(FPlugins[I]), 0);
      end;
    end;
    FPluginCount := 0;
  finally
    LeaveCriticalSection(FPluginLock);
  end;
end;

procedure TC3ModBridgeServer.DispatchPluginTick;
var
  Snap: PC3GameTickSnapshot;
  I: Int32;
  TickFn: TC3ModOnTickFn;
begin
  if FPluginCount = 0 then
    Exit;
  New(Snap);
  try
    ReadSnapshot(Snap^);
    EnterCriticalSection(FPluginLock);
    try
      for I := 0 to C3_MAX_PLUGINS - 1 do
      begin
        if FPlugins[I].Active then
        begin
          TickFn := FPlugins[I].OnTick;
          if @TickFn <> nil then
            TickFn(Snap);
        end;
      end;
    finally
      LeaveCriticalSection(FPluginLock);
    end;
  finally
    Dispose(Snap);
  end;
end;

procedure TC3ModBridgeServer.GetStats(out Stats: TC3BridgeStats);
begin
  FillChar(Stats, SizeOf(Stats), 0);
  EnterCriticalSection(FQueueLock);
  try
    Stats.RequestsTotal := FRequestsTotal;
    Stats.OrdersAccepted := FOrdersAccepted;
    Stats.OrdersRejected := FOrdersRejected;
    Stats.QueueDepth := FQueueCount;
    Stats.QueueCapacity := C3_CMD_QUEUE_CAPACITY;
    Stats.CmdStreamHash := FCmdStreamHash;
    Stats.LastValidationCode := FLastValidationCode;
  finally
    LeaveCriticalSection(FQueueLock);
  end;
  EnterCriticalSection(FSnapshotLock);
  try
    Stats.SnapshotsPublished := FSnapshotsPublished;
  finally
    LeaveCriticalSection(FSnapshotLock);
  end;
  Stats.ConnectedClients := FConnectedClients;
  Stats.PluginsLoaded := FPluginCount;
end;

procedure TC3ModBridgeServer.Log(Level: Int32; const Msg: AnsiString);
begin
  if Assigned(FLogCallback) then
    FLogCallback(Level, Msg);
end;

{------------------------------------------------------------------------------
  Global Default Singleton Helpers
------------------------------------------------------------------------------}

function C3GetDefaultBridge: TC3ModBridgeServer;
begin
  if GDefaultBridge = nil then
    GDefaultBridge := TC3ModBridgeServer.Create(C3_BRIDGE_DEFAULT_PIPE);
  Result := GDefaultBridge;
end;

procedure C3ReleaseDefaultBridge;
begin
  if GDefaultBridge <> nil then
  begin
    GDefaultBridge.Free;
    GDefaultBridge := nil;
  end;
end;

{------------------------------------------------------------------------------
  Live Windows Named Pipe Round-Trip Self-Test
------------------------------------------------------------------------------}

function PipeClientSendReceive(PipeHandle: THandle; const RequestJson: AnsiString;
  out ResponseJson: AnsiString): Boolean;
var
  WireReq: AnsiString;
  Written, BytesRead: DWORD;
  Ch: AnsiChar;
begin
  Result := False;
  ResponseJson := '';
  WireReq := RequestJson + #10;
  Written := 0;
  if not WriteFile(PipeHandle, WireReq[1], DWORD(Length(WireReq)), Written, nil) then
    Exit;
  if Written <> DWORD(Length(WireReq)) then
    Exit;

  while True do
  begin
    BytesRead := 0;
    if (not ReadFile(PipeHandle, Ch, 1, BytesRead, nil)) or (BytesRead = 0) then
      Exit;
    if Ch = #10 then
    begin
      Result := True;
      Exit;
    end;
    if Ch <> #13 then
      ResponseJson := ResponseJson + Ch;
    if Length(ResponseJson) > C3_MAX_JSON_LINE_BYTES then
      Exit;
  end;
end;

function C3BridgeRunSelfTest(out Report: AnsiString;
  const CustomPipeName: AnsiString): Boolean;
var
  Server: TC3ModBridgeServer;
  Snap: PC3GameTickSnapshot;
  PlugInfo: TC3ModPluginInfo;
  Guard: TC3BridgeGuardConfig;
  PoppedCmd: TC3UnitCommand;
  PipePath, AbiReport, Resp: AnsiString;
  ClientPipe: THandle;
  Attempt: Int32;

  procedure Fail(const Msg: AnsiString);
  begin
    Result := False;
    Report := Report + '[FAIL] ' + Msg + #13#10;
  end;

  procedure Pass(const Msg: AnsiString);
  begin
    Report := Report + '[PASS] ' + Msg + #13#10;
  end;

begin
  Result := True;
  Report := '';

  // Step 1: Verify C-ABI struct sizes and alignment
  if not C3BridgeVerifyABILayout(AbiReport) then
  begin
    Fail('ABI layout verification failed: ' + AbiReport);
    Exit;
  end;
  Pass(AbiReport);

  if CustomPipeName <> '' then
    PipePath := CustomPipeName
  else
    PipePath := C3_BRIDGE_DEFAULT_PIPE + '_selftest_' + InvariantIntToStr(GetCurrentProcessId);

  Server := TC3ModBridgeServer.Create(PipePath);
  New(Snap);
  try
    // Register a sample in-process C-ABI plugin
    FillChar(PlugInfo, SizeOf(PlugInfo), 0);
    C3BridgeInitHeader(PlugInfo.Header, SizeOf(TC3ModPluginInfo), 0);
    PlugInfo.PluginVersionMajor := 1;
    PlugInfo.PluginVersionMinor := 0;
    PlugInfo.PluginVersionPatch := 0;
    PlugInfo.Capabilities := C3_CAP_READ_STATE or C3_CAP_ISSUE_ORDERS or C3_CAP_REPLAY_SAFE;
    C3CopyAnsiStringToBuf('c3ai.selftest.plugin', @PlugInfo.PluginId[0], 64);
    C3CopyAnsiStringToBuf('C3AI SelfTest Mod', @PlugInfo.Name[0], 64);
    C3CopyAnsiStringToBuf('Cossacks-Deep', @PlugInfo.Author[0], 64);
    C3CopyAnsiStringToBuf('Built-in C-ABI verification plugin', @PlugInfo.Description[0], 72);
    if not Server.RegisterInProcessPlugin(PlugInfo, nil, nil) then
      Fail('Failed to register in-process C-ABI plugin')
    else
      Pass('Registered in-process C-ABI plugin');

    // Step 2: Publish realistic tick snapshot
    FillChar(Snap^, SizeOf(TC3GameTickSnapshot), 0);
    C3BridgeInitHeader(Snap^.Header, SizeOf(TC3GameTickSnapshot), 1200);
    Snap^.GameTimeSec := 20.0;
    Snap^.SpeedMultiplier := 1.0;
    Snap^.MapWidth := 1024.0;
    Snap^.MapHeight := 1024.0;
    Snap^.GameMode := C3_GAMEMODE_SKIRMISH;
    Snap^.Paused := 0;
    Snap^.IsNetworkGame := 0;
    Snap^.IsReplay := 0;
    Snap^.LocalPlayerId := 0;
    Snap^.PlayerCount := 2;

    // Player 0 (External AI)
    Snap^.Players[0].PlayerId := 0;
    Snap^.Players[0].TeamId := 1;
    Snap^.Players[0].NationId := 4;
    Snap^.Players[0].ControlMode := C3_CTRL_EXTERNAL_AI;
    Snap^.Players[0].Flags := C3_PLAYER_FLAG_ACTIVE or C3_PLAYER_FLAG_ALIVE or C3_PLAYER_FLAG_AI_CONTROLLED;
    Snap^.Players[0].Population := 18;
    Snap^.Players[0].PopLimit := 50;
    Snap^.Players[0].UnitCount := 2;
    Snap^.Players[0].PeasantCount := 1;
    Snap^.Players[0].MilitaryCount := 1;
    Snap^.Players[0].BuildingCount := 1;
    Snap^.Players[0].Wood := 2500;
    Snap^.Players[0].Food := 1800;
    Snap^.Players[0].Stone := 1200;
    Snap^.Players[0].Gold := 900;
    Snap^.Players[0].Iron := 400;
    Snap^.Players[0].Coal := 300;
    Snap^.Players[0].BaseCenterX := 150.0;
    Snap^.Players[0].BaseCenterY := 160.0;
    C3CopyAnsiStringToBuf('Prussia_c3ai', @Snap^.Players[0].Name[0], 32);

    // Player 1 (Opponent)
    Snap^.Players[1].PlayerId := 1;
    Snap^.Players[1].TeamId := 2;
    Snap^.Players[1].NationId := 7;
    Snap^.Players[1].ControlMode := C3_CTRL_BUILTIN_AI;
    Snap^.Players[1].Flags := C3_PLAYER_FLAG_ACTIVE or C3_PLAYER_FLAG_ALIVE;
    Snap^.Players[1].Population := 20;
    Snap^.Players[1].PopLimit := 50;
    Snap^.Players[1].UnitCount := 1;
    Snap^.Players[1].MilitaryCount := 1;
    Snap^.Players[1].Wood := 2000;
    Snap^.Players[1].Food := 2000;
    Snap^.Players[1].BaseCenterX := 850.0;
    Snap^.Players[1].BaseCenterY := 860.0;
    C3CopyAnsiStringToBuf('Russia_AI', @Snap^.Players[1].Name[0], 32);

    // Entities: 3 owned by player 0 (2 units + 1 townhall), 1 owned by player 1
    Snap^.EntityCount := 4;
    Snap^.TotalEntityCount := 4;

    Snap^.Entities[0].Handle := 1001;
    Snap^.Entities[0].OwnerId := 0;
    Snap^.Entities[0].TypeId := 101;
    Snap^.Entities[0].EntityKind := C3_ENTITY_UNIT;
    Snap^.Entities[0].Flags := C3_ENT_FLAG_PEASANT or C3_ENT_FLAG_IDLE or C3_ENT_FLAG_VISIBLE;
    Snap^.Entities[0].PosX := 155.5;
    Snap^.Entities[0].PosY := 162.25;
    Snap^.Entities[0].Health := 60.0;
    Snap^.Entities[0].MaxHealth := 60.0;
    Snap^.Entities[0].BuildProgress := 1.0;

    Snap^.Entities[1].Handle := 1002;
    Snap^.Entities[1].OwnerId := 0;
    Snap^.Entities[1].TypeId := 205;
    Snap^.Entities[1].EntityKind := C3_ENTITY_UNIT;
    Snap^.Entities[1].Flags := C3_ENT_FLAG_MILITARY or C3_ENT_FLAG_VISIBLE;
    Snap^.Entities[1].PosX := 170.0;
    Snap^.Entities[1].PosY := 180.0;
    Snap^.Entities[1].Health := 110.0;
    Snap^.Entities[1].MaxHealth := 110.0;
    Snap^.Entities[1].BuildProgress := 1.0;

    Snap^.Entities[2].Handle := 1003;
    Snap^.Entities[2].OwnerId := 0;
    Snap^.Entities[2].TypeId := 501;
    Snap^.Entities[2].EntityKind := C3_ENTITY_BUILDING;
    Snap^.Entities[2].Flags := C3_ENT_FLAG_BUILDING or C3_ENT_FLAG_VISIBLE;
    Snap^.Entities[2].PosX := 150.0;
    Snap^.Entities[2].PosY := 160.0;
    Snap^.Entities[2].Health := 2500.0;
    Snap^.Entities[2].MaxHealth := 2500.0;
    Snap^.Entities[2].BuildProgress := 1.0;

    Snap^.Entities[3].Handle := 2001;
    Snap^.Entities[3].OwnerId := 1;
    Snap^.Entities[3].TypeId := 205;
    Snap^.Entities[3].EntityKind := C3_ENTITY_UNIT;
    Snap^.Entities[3].Flags := C3_ENT_FLAG_MILITARY or C3_ENT_FLAG_VISIBLE;
    Snap^.Entities[3].PosX := 840.0;
    Snap^.Entities[3].PosY := 850.0;
    Snap^.Entities[3].Health := 110.0;
    Snap^.Entities[3].MaxHealth := 110.0;
    Snap^.Entities[3].BuildProgress := 1.0;

    Server.PublishSnapshot(Snap^);

    // Restrict AI bridge to Player 0 only
    C3BridgeDefaultGuardConfig(Guard);
    Guard.ControlledPlayerMask := $00000001; // Only player 0
    Guard.MaxCommandsPerTick := 4;
    Server.SetGuardConfig(Guard);

    // Step 3: Start Named Pipe Server
    if not Server.Start then
    begin
      Fail('Server.Start failed');
      Exit;
    end;

    // Connect live Windows Named Pipe client
    ClientPipe := INVALID_HANDLE_VALUE;
    Attempt := 1;
    while (Attempt <= 40) and (ClientPipe = INVALID_HANDLE_VALUE) do
    begin
      ClientPipe := CreateFileA(
        PAnsiChar(PipePath),
        GENERIC_READ or GENERIC_WRITE,
        0,
        nil,
        OPEN_EXISTING,
        0,
        0
      );
      if ClientPipe = INVALID_HANDLE_VALUE then
      begin
        if GetLastError = ERROR_PIPE_BUSY_CODE then
          WaitNamedPipeA(PAnsiChar(PipePath), 100)
        else
          Sleep(15);
      end;
      Inc(Attempt);
    end;

    if ClientPipe = INVALID_HANDLE_VALUE then
    begin
      Fail('Failed to connect WinAPI client to named pipe ' + PipePath +
        ' (err=' + InvariantIntToStr(GetLastError) + ')');
      Exit;
    end;
    Pass('Connected live named pipe client to ' + PipePath);

    try
      // Test A: ping
      if (not PipeClientSendReceive(ClientPipe, '{"id":1,"method":"ping"}', Resp)) or
         (Pos('"ok":true', Resp) = 0) or (Pos('"pong":true', Resp) = 0) or
         (Pos('"tick":1200', Resp) = 0) then
        Fail('ping failed: ' + Resp)
      else
        Pass('RPC ping -> ' + Resp);

      // Test B: get_state
      if (not PipeClientSendReceive(ClientPipe,
            '{"id":2,"method":"get_state","params":{"include_entities":true,"limit":16}}', Resp)) or
         (Pos('"ok":true', Resp) = 0) or (Pos('"Prussia_c3ai"', Resp) = 0) or
         (Pos('"wood":2500', Resp) = 0) or (Pos('"handle":1002', Resp) = 0) then
        Fail('get_state failed: ' + Resp)
      else
        Pass('RPC get_state returned tick=1200, resources, players, and 4 entities');

      // Test C: valid issue_order (move owned units 1001, 1002)
      if (not PipeClientSendReceive(ClientPipe,
            '{"id":3,"method":"issue_order","params":{"command":"move","player_id":0,' +
            '"units":[1001,1002],"target_x":412.5,"target_y":518.25}}', Resp)) or
         (Pos('"ok":true', Resp) = 0) or (Pos('"accepted":true', Resp) = 0) then
        Fail('valid move order failed: ' + Resp)
      else
        Pass('RPC issue_order (move) -> ' + Resp);

      // Verify simulation thread pops exact validated command
      if (not Server.PopCommand(PoppedCmd)) or
         (PoppedCmd.CommandType <> C3_CMD_MOVE) or
         (PoppedCmd.PlayerId <> 0) or
         (PoppedCmd.UnitCount <> 2) or
         (PoppedCmd.UnitHandles[0] <> 1001) or
         (PoppedCmd.UnitHandles[1] <> 1002) or
         (PoppedCmd.ExecuteTick <> 1201) or
         ((PoppedCmd.Flags and C3_CMD_FLAG_REPLAY_RECORDED) = 0) then
        Fail('PopCommand mismatch on queued move order')
      else
        Pass('Simulation thread popped validated TC3UnitCommand (tick=1201, replay_recorded=true)');

      // Test D: valid train order on owned building 1003 + build order with peasant 1001
      if (not PipeClientSendReceive(ClientPipe,
            '{"id":4,"method":"issue_order","params":{"command":"train","player_id":0,' +
            '"units":[1003],"proto_id":101,"param0":5}}', Resp)) or
         (Pos('"ok":true', Resp) = 0) then
        Fail('valid train order failed: ' + Resp)
      else
        Pass('RPC issue_order (train) accepted');

      if (not PipeClientSendReceive(ClientPipe,
            '{"id":41,"method":"issue_order","params":{"command":"build","player_id":0,' +
            '"units":[1001],"proto_id":502,"target_x":220.0,"target_y":240.0}}', Resp)) or
         (Pos('"ok":true', Resp) = 0) then
        Fail('valid build order failed: ' + Resp)
      else
        Pass('RPC issue_order (build) accepted');

      // Test E: ownership violation (player 0 trying to command enemy unit 2001)
      if (not PipeClientSendReceive(ClientPipe,
            '{"id":5,"method":"issue_order","params":{"command":"move","player_id":0,' +
            '"units":[2001],"target_x":300.0,"target_y":300.0}}', Resp)) or
         (Pos('"ok":false', Resp) = 0) or (Pos('"ownership_violation"', Resp) = 0) then
        Fail('ownership_violation guard failed: ' + Resp)
      else
        Pass('Guard blocked enemy unit ownership violation');

      // Test F: map bounds violation (target_x > 1024)
      if (not PipeClientSendReceive(ClientPipe,
            '{"id":6,"method":"issue_order","params":{"command":"move","player_id":0,' +
            '"units":[1001],"target_x":9999.0,"target_y":100.0}}', Resp)) or
         (Pos('"ok":false', Resp) = 0) or (Pos('"out_of_bounds"', Resp) = 0) then
        Fail('out_of_bounds guard failed: ' + Resp)
      else
        Pass('Guard blocked out-of-bounds target coordinate');

      // Test G: replay read-only determinism guard
      Snap^.IsReplay := 1;
      Server.PublishSnapshot(Snap^);
      if (not PipeClientSendReceive(ClientPipe,
            '{"id":7,"method":"issue_order","params":{"command":"stop","player_id":0,' +
            '"units":[1001]}}', Resp)) or
         (Pos('"ok":false', Resp) = 0) or (Pos('"replay_playback_read_only"', Resp) = 0) then
        Fail('replay determinism guard failed: ' + Resp)
      else
        Pass('Guard blocked command during replay playback');

      // Test H: multiplayer determinism guard
      Snap^.IsReplay := 0;
      Snap^.IsNetworkGame := 1;
      Server.PublishSnapshot(Snap^);
      if (not PipeClientSendReceive(ClientPipe,
            '{"id":8,"method":"issue_order","params":{"command":"stop","player_id":0,' +
            '"units":[1001]}}', Resp)) or
         (Pos('"ok":false', Resp) = 0) or (Pos('"multiplayer_determinism_guard"', Resp) = 0) then
        Fail('network determinism guard failed: ' + Resp)
      else
        Pass('Guard blocked command in network/multiplayer mode');

      // Test I: rate limit guard (MaxCommandsPerTick = 4; we already used 3 on tick 1200)
      Snap^.IsNetworkGame := 0;
      Server.PublishSnapshot(Snap^);
      PipeClientSendReceive(ClientPipe,
        '{"id":9,"method":"issue_order","params":{"command":"stop","player_id":0,"units":[1001]}}', Resp);
      if (not PipeClientSendReceive(ClientPipe,
            '{"id":11,"method":"issue_order","params":{"command":"stop","player_id":0,"units":[1001]}}', Resp)) or
         (Pos('"ok":false', Resp) = 0) or (Pos('"rate_limited"', Resp) = 0) then
        Fail('rate_limited guard failed: ' + Resp)
      else
        Pass('Guard enforced per-tick rate limit');

      // Test J: get_stats & list_plugins
      if (not PipeClientSendReceive(ClientPipe, '{"id":12,"method":"get_stats"}', Resp)) or
         (Pos('"ok":true', Resp) = 0) or (Pos('"orders_accepted":4', Resp) = 0) or
         (Pos('"orders_rejected":5', Resp) = 0) or (Pos('"abi_layout_valid":true', Resp) = 0) then
        Fail('get_stats verification failed: ' + Resp)
      else
        Pass('RPC get_stats -> ' + Resp);

      if (not PipeClientSendReceive(ClientPipe, '{"id":13,"method":"list_plugins"}', Resp)) or
         (Pos('"ok":true', Resp) = 0) or (Pos('"c3ai.selftest.plugin"', Resp) = 0) then
        Fail('list_plugins verification failed: ' + Resp)
      else
        Pass('RPC list_plugins verified registered C-ABI plugin');
    finally
      CloseHandle(ClientPipe);
    end;

    Server.Stop;
    Pass('Named pipe server stopped cleanly with zero hang');
  finally
    Dispose(Snap);
    Server.Free;
  end;
end;

initialization

finalization
  C3ReleaseDefaultBridge;

end.
