unit XReplayHudController;

{******************************************************************************
  XReplayHudController - In-Game Replay Toolbar, Timeline Scrubber & Observer HUD
  ===============================================================================
  Designed for Cossacks 3 (Act 2 engine modernization).
  Compiles cleanly with 0 errors and 0 warnings under BOTH:
    - Free Pascal 3.2.2 (x86_64-win64, -Mdelphi)
    - Borland Delphi 7.1 (DCC32.EXE, i386-win32)

  Dependencies: Standard RTL only (SysUtils, Classes).
  Zero VCL / LCL / OpenGL / XReplayScrubber compile-time dependencies!

  Architecture:
    1. Decoupled Transport Layer (IReplayTransport + TReplayDelegateTransport)
       - Plugs directly into XReplayScrubber.TReplayScrubber or TXRecordManager
         via either interface implementation or method-of-object callbacks.
       - Includes TMemoryReplayTransport for deterministic tests and previews.
    2. Interactive Timeline & Transport Controller (TReplayHudController)
       - Play/Pause (Space), 8 speed presets (0.25x..32.0x via + / - / Numpad),
         speed reset (Backspace / Ctrl+0).
       - Bi-directional skip: Left/Right (+/-10s), Shift+Left/Right (+/-30s),
         Ctrl+Left/Right (+/-60s), Home/End (start/end), and single-tick frame
         stepping via ',' (-1 tick) and '.' (+1 tick, auto-pause).
       - Timeline scrubber hover preview (HandleTimelineHover), click-to-seek
         (HandleTimelineClick), and drag-scrubbing (Begin/Update/EndTimelineDrag)
         with strict [0.0, 1.0] / [0, TotalTicks] clamping and bookmark snapping.
       - Battle/Event Bookmark navigation via '[' (previous) and ']' (next),
         plus custom user bookmarks ('B').
       - Optional mouse toolbar hit-testing via TReplayToolbarLayout.
    3. Pro RTS Observer Overlay Data (TObserverHudState & TObserverPlayerSnapshot)
       - Player POV & Fog-of-War selector: F1..F8 (Player 1..8 POV),
         F9 / '0' (Full Map Observer View), 'F' (Fog-of-War toggle).
       - 6 sorted comparison tabs: otOverview, otEconomy, otArmy, otProduction,
         otAPM, otUpgrades (Tab / Shift+Tab / 1..6), with authentic Cossacks 3
         6-resource economy (Food, Wood, Stone, Gold, Iron, Coal) and 17th/18th
         Century upgrade tracking.
       - Compact timeline bar formatter ('[====|------] 12:34 / 30:00 | 4.0x | POV: All')
         and fixed-width aligned observer table formatter (FormatObserverPanel).
    4. Built-In Deterministic Self-Test (RunReplayHudSelfTest)
       - Exercises every hotkey, speed preset, bi-directional skip, single-tick
         step, drag-seek clamping, bookmark jump, POV/FoW toggle, observer tab
         sorting/formatting, and delegate transport wiring.
******************************************************************************}

{$IFDEF FPC}
  {$MODE DELPHI}
  {$H+}
{$ELSE}
  {$H+}
{$ENDIF}
{$R-}
{$Q-}

interface

uses
  SysUtils, Classes;

const
  REPLAY_HUD_VERSION              = '1.0.0';
  REPLAY_DEFAULT_TPS              = 20.0;
  REPLAY_MAX_PLAYERS              = 8;
  REPLAY_SPEED_PRESET_COUNT       = 8;
  REPLAY_DEFAULT_SPEED_INDEX      = 2; { 1.0x }

  REPLAY_SKIP_SMALL_SEC           = 10.0;
  REPLAY_SKIP_MEDIUM_SEC          = 30.0;
  REPLAY_SKIP_LARGE_SEC           = 60.0;

  REPLAY_DEFAULT_TIMELINE_WIDTH   = 11;
  REPLAY_DEFAULT_BOOKMARK_SNAP    = 0.015;

  { 8 standard RTS replay playback speed presets }
  REPLAY_SPEED_PRESETS: array[0..REPLAY_SPEED_PRESET_COUNT - 1] of Double = (
    0.25, 0.5, 1.0, 2.0, 4.0, 8.0, 16.0, 32.0
  );

  { Cross-compiler Win32 Virtual-Key constants (no Windows.pas dependency) }
  REPLAY_VK_NONE                  = $00;
  REPLAY_VK_BACK                  = $08;
  REPLAY_VK_TAB                   = $09;
  REPLAY_VK_SPACE                 = $20;
  REPLAY_VK_END                   = $23;
  REPLAY_VK_HOME                  = $24;
  REPLAY_VK_LEFT                  = $25;
  REPLAY_VK_RIGHT                 = $27;

  REPLAY_VK_0                     = $30;
  REPLAY_VK_1                     = $31;
  REPLAY_VK_2                     = $32;
  REPLAY_VK_3                     = $33;
  REPLAY_VK_4                     = $34;
  REPLAY_VK_5                     = $35;
  REPLAY_VK_6                     = $36;
  REPLAY_VK_7                     = $37;
  REPLAY_VK_8                     = $38;
  REPLAY_VK_9                     = $39;

  REPLAY_VK_B                     = $42;
  REPLAY_VK_F                     = $46;
  REPLAY_VK_H                     = $48;
  REPLAY_VK_O                     = $4F;

  REPLAY_VK_ADD                   = $6B; { Numpad + }
  REPLAY_VK_SUBTRACT              = $6D; { Numpad - }

  REPLAY_VK_F1                    = $70;
  REPLAY_VK_F2                    = $71;
  REPLAY_VK_F3                    = $72;
  REPLAY_VK_F4                    = $73;
  REPLAY_VK_F5                    = $74;
  REPLAY_VK_F6                    = $75;
  REPLAY_VK_F7                    = $76;
  REPLAY_VK_F8                    = $77;
  REPLAY_VK_F9                    = $78;

  REPLAY_VK_OEM_PLUS              = $BB; { = / + }
  REPLAY_VK_OEM_COMMA             = $BC; { , / < }
  REPLAY_VK_OEM_MINUS             = $BD; { - / _ }
  REPLAY_VK_OEM_PERIOD            = $BE; { . / > }
  REPLAY_VK_OEM_4                 = $DB; // '[{'
  REPLAY_VK_OEM_6                 = $DD; // ']}'

type
  { --------------------------------------------------------------------------
    1. Bookmarks & Transport Abstraction
    -------------------------------------------------------------------------- }
  TReplayBookmarkKind = (
    rbkBattle,
    rbkAgeAdvance,
    rbkTownFall,
    rbkWonder,
    rbkCustom
  );

  TReplayBookmark = record
    Tick: Int64;
    Kind: TReplayBookmarkKind;
    LabelText: AnsiString;
    WorldX: Single;
    WorldY: Single;
    PlayerMask: LongWord;
    Intensity: Single;
  end;
  TReplayBookmarkArray = array of TReplayBookmark;

  { Clean transport contract: implement directly on XReplayScrubber.TReplayScrubber
    or bridge via TReplayDelegateTransport callbacks. }
  IReplayTransport = interface(IInterface)
    ['{6A4E3B7D-9F1C-4C2A-8B5D-7E3A2F1C9057}']
    function GetCurrentTick: Int64;
    function GetTotalTicks: Int64;
    function GetTicksPerSecond: Double;
    function GetIsPaused: Boolean;
    procedure SetPaused(APaused: Boolean);
    function GetPlaybackSpeed: Double;
    procedure SetPlaybackSpeed(ASpeed: Double);
    function SeekToTick(ATargetTick: Int64): Boolean;
    function StepTicks(ADeltaTicks: Int64): Boolean;
    function GetSeekInProgress: Boolean;
    function GetSeekProgress: Single;
    function GetBookmarkCount: Integer;
    function GetBookmark(AIndex: Integer; out ABookmark: TReplayBookmark): Boolean;
  end;

  { Callback signatures for TReplayDelegateTransport }
  TReplayInt64Getter    = function: Int64 of object;
  TReplayDoubleGetter   = function: Double of object;
  TReplayBoolGetter     = function: Boolean of object;
  TReplayBoolSetter     = procedure(AValue: Boolean) of object;
  TReplayDoubleSetter   = procedure(AValue: Double) of object;
  TReplaySeekFunc       = function(ATargetTick: Int64): Boolean of object;
  TReplayStepFunc       = function(ADeltaTicks: Int64): Boolean of object;
  TReplaySingleGetter   = function: Single of object;
  TReplayIntGetter      = function: Integer of object;
  TReplayBookmarkGetter = function(AIndex: Integer; out ABookmark: TReplayBookmark): Boolean of object;

  { Callback-based adapter implementing IReplayTransport so XReplayScrubber or
    TXRecordManager can plug in without inheritance changes. }
  TReplayDelegateTransport = class(TInterfacedObject, IReplayTransport)
  private
    FOnGetCurrentTick: TReplayInt64Getter;
    FOnGetTotalTicks: TReplayInt64Getter;
    FOnGetTicksPerSecond: TReplayDoubleGetter;
    FOnGetIsPaused: TReplayBoolGetter;
    FOnSetPaused: TReplayBoolSetter;
    FOnGetPlaybackSpeed: TReplayDoubleGetter;
    FOnSetPlaybackSpeed: TReplayDoubleSetter;
    FOnSeekToTick: TReplaySeekFunc;
    FOnStepTicks: TReplayStepFunc;
    FOnGetSeekInProgress: TReplayBoolGetter;
    FOnGetSeekProgress: TReplaySingleGetter;
    FOnGetBookmarkCount: TReplayIntGetter;
    FOnGetBookmark: TReplayBookmarkGetter;
  public
    function GetCurrentTick: Int64;
    function GetTotalTicks: Int64;
    function GetTicksPerSecond: Double;
    function GetIsPaused: Boolean;
    procedure SetPaused(APaused: Boolean);
    function GetPlaybackSpeed: Double;
    procedure SetPlaybackSpeed(ASpeed: Double);
    function SeekToTick(ATargetTick: Int64): Boolean;
    function StepTicks(ADeltaTicks: Int64): Boolean;
    function GetSeekInProgress: Boolean;
    function GetSeekProgress: Single;
    function GetBookmarkCount: Integer;
    function GetBookmark(AIndex: Integer; out ABookmark: TReplayBookmark): Boolean;

    property OnGetCurrentTick: TReplayInt64Getter read FOnGetCurrentTick write FOnGetCurrentTick;
    property OnGetTotalTicks: TReplayInt64Getter read FOnGetTotalTicks write FOnGetTotalTicks;
    property OnGetTicksPerSecond: TReplayDoubleGetter read FOnGetTicksPerSecond write FOnGetTicksPerSecond;
    property OnGetIsPaused: TReplayBoolGetter read FOnGetIsPaused write FOnGetIsPaused;
    property OnSetPaused: TReplayBoolSetter read FOnSetPaused write FOnSetPaused;
    property OnGetPlaybackSpeed: TReplayDoubleGetter read FOnGetPlaybackSpeed write FOnGetPlaybackSpeed;
    property OnSetPlaybackSpeed: TReplayDoubleSetter read FOnSetPlaybackSpeed write FOnSetPlaybackSpeed;
    property OnSeekToTick: TReplaySeekFunc read FOnSeekToTick write FOnSeekToTick;
    property OnStepTicks: TReplayStepFunc read FOnStepTicks write FOnStepTicks;
    property OnGetSeekInProgress: TReplayBoolGetter read FOnGetSeekInProgress write FOnGetSeekInProgress;
    property OnGetSeekProgress: TReplaySingleGetter read FOnGetSeekProgress write FOnGetSeekProgress;
    property OnGetBookmarkCount: TReplayIntGetter read FOnGetBookmarkCount write FOnGetBookmarkCount;
    property OnGetBookmark: TReplayBookmarkGetter read FOnGetBookmark write FOnGetBookmark;
  end;

  { Self-contained in-memory transport for tests, dry runs, and UI previews }
  TMemoryReplayTransport = class(TInterfacedObject, IReplayTransport)
  private
    FCurrentTick: Int64;
    FTotalTicks: Int64;
    FTicksPerSecond: Double;
    FIsPaused: Boolean;
    FPlaybackSpeed: Double;
    FSeekInProgress: Boolean;
    FSeekProgress: Single;
    FBookmarks: TReplayBookmarkArray;
    FSeekCount: Integer;
    FRewindCount: Integer;
    FForwardSeekCount: Integer;
    FStepCount: Integer;
    FFractionalTick: Double;
  public
    constructor Create(ATotalTicks: Int64; ATicksPerSecond: Double = REPLAY_DEFAULT_TPS);

    { IReplayTransport }
    function GetCurrentTick: Int64;
    function GetTotalTicks: Int64;
    function GetTicksPerSecond: Double;
    function GetIsPaused: Boolean;
    procedure SetPaused(APaused: Boolean);
    function GetPlaybackSpeed: Double;
    procedure SetPlaybackSpeed(ASpeed: Double);
    function SeekToTick(ATargetTick: Int64): Boolean;
    function StepTicks(ADeltaTicks: Int64): Boolean;
    function GetSeekInProgress: Boolean;
    function GetSeekProgress: Single;
    function GetBookmarkCount: Integer;
    function GetBookmark(AIndex: Integer; out ABookmark: TReplayBookmark): Boolean;

    { Helpers }
    procedure ClearBookmarks;
    function AddBookmark(const ABookmark: TReplayBookmark): Integer;
    procedure SetSeekState(AInProgress: Boolean; AProgress: Single);
    procedure AdvanceRealtime(ADeltaSeconds: Double);

    property CurrentTick: Int64 read FCurrentTick write FCurrentTick;
    property TotalTicks: Int64 read FTotalTicks write FTotalTicks;
    property TicksPerSecond: Double read FTicksPerSecond write FTicksPerSecond;
    property IsPaused: Boolean read FIsPaused write FIsPaused;
    property PlaybackSpeed: Double read FPlaybackSpeed write FPlaybackSpeed;
    property SeekCount: Integer read FSeekCount;
    property RewindCount: Integer read FRewindCount;
    property ForwardSeekCount: Integer read FForwardSeekCount;
    property StepCount: Integer read FStepCount;
  end;

  { --------------------------------------------------------------------------
    2. Input, Commands, Timeline Preview & Toolbar Hit-Testing
    -------------------------------------------------------------------------- }
  TReplayKeyMod = (rkmCtrl, rkmShift, rkmAlt);
  TReplayKeyMods = set of TReplayKeyMod;

  TReplayHudCommand = (
    rhcNone,
    rhcTogglePause,
    rhcSpeedUp,
    rhcSpeedDown,
    rhcSpeedReset,
    rhcSkipBackSmall,
    rhcSkipForwardSmall,
    rhcSkipBackMedium,
    rhcSkipForwardMedium,
    rhcSkipBackLarge,
    rhcSkipForwardLarge,
    rhcStepBackTick,
    rhcStepForwardTick,
    rhcJumpStart,
    rhcJumpEnd,
    rhcPrevBookmark,
    rhcNextBookmark,
    rhcAddBookmark,
    rhcPovPlayer1,
    rhcPovPlayer2,
    rhcPovPlayer3,
    rhcPovPlayer4,
    rhcPovPlayer5,
    rhcPovPlayer6,
    rhcPovPlayer7,
    rhcPovPlayer8,
    rhcPovObserverAll,
    rhcToggleFogOfWar,
    rhcToggleHudVisibility,
    rhcToggleObserverPanel,
    rhcNextObserverTab,
    rhcPrevObserverTab,
    rhcTabOverview,
    rhcTabEconomy,
    rhcTabArmy,
    rhcTabProduction,
    rhcTabAPM,
    rhcTabUpgrades
  );

  TTimelineHoverPreview = record
    IsValid: Boolean;
    NormX: Single;
    TargetTick: Int64;
    TimestampSec: Double;
    FormattedTime: AnsiString;
    DeltaTicks: Int64;
    DeltaSec: Double;
    FormattedDelta: AnsiString;
    HasNearbyBookmark: Boolean;
    NearbyBookmarkIndex: Integer;
    NearbyBookmark: TReplayBookmark;
  end;

  TReplayToolbarButton = (
    rtbNone,
    rtbPlayPause,
    rtbSpeedDown,
    rtbSpeedUp,
    rtbSkipBack,
    rtbSkipForward,
    rtbStepBack,
    rtbStepForward,
    rtbPrevBookmark,
    rtbNextBookmark,
    rtbTimelineBar,
    rtbFogToggle,
    rtbPovAll
  );

  TReplayRect = record
    Left: Single;
    Top: Single;
    Right: Single;
    Bottom: Single;
  end;

  TReplayToolbarLayout = record
    PlayPauseRect: TReplayRect;
    SpeedDownRect: TReplayRect;
    SpeedUpRect: TReplayRect;
    SkipBackRect: TReplayRect;
    SkipForwardRect: TReplayRect;
    StepBackRect: TReplayRect;
    StepForwardRect: TReplayRect;
    PrevBookmarkRect: TReplayRect;
    NextBookmarkRect: TReplayRect;
    TimelineBarRect: TReplayRect;
    FogToggleRect: TReplayRect;
    PovAllRect: TReplayRect;
  end;

  { --------------------------------------------------------------------------
    3. Pro RTS Observer Overlay Data (TObserverHudState)
    -------------------------------------------------------------------------- }
  TObserverTab = (
    otOverview,
    otEconomy,
    otArmy,
    otProduction,
    otAPM,
    otUpgrades
  );

  TReplayPovMode = (
    rpmObserverAll,
    rpmPlayerPov
  );

  TReplayFogMode = (
    rfmFullMap,
    rfmSelectedPlayerPov,
    rfmTeamPov
  );

  TObserverPlayerSnapshot = record
    PlayerSlot: Integer;        { 1..REPLAY_MAX_PLAYERS }
    PlayerName: AnsiString;
    NationName: AnsiString;
    TeamId: Integer;
    ColorARGB: LongWord;
    IsActive: Boolean;
    IsDefeated: Boolean;
    IsAI: Boolean;

    { Overview }
    TotalScore: Integer;
    Population: Integer;
    PopCap: Integer;
    TownCenters: Integer;
    Peasants: Integer;
    IdlePeasants: Integer;
    MilitaryUnits: Integer;

    { Economy: Cossacks 3 6-resource model }
    Food: Integer;
    Wood: Integer;
    Stone: Integer;
    Gold: Integer;
    Iron: Integer;
    Coal: Integer;
    IncomePerMin: Integer;
    TotalResourcesGathered: Int64;

    { Army }
    InfantryCount: Integer;
    CavalryCount: Integer;
    ArtilleryCount: Integer;
    NavalCount: Integer;
    ArmyValue: Integer;
    Kills: Integer;
    Losses: Integer;

    { Production }
    ActiveQueueCount: Integer;
    BarracksCount: Integer;
    StablesCount: Integer;
    ArtilleryDepotsCount: Integer;
    UnitsTrainedTotal: Integer;
    ActiveProductionSummary: AnsiString;

    { APM }
    CurrentAPM: Integer;
    AverageAPM: Integer;
    PeakAPM: Integer;
    EffectiveAPM: Integer;
    TotalCommands: Integer;

    { Upgrades / Tech }
    Century: Integer;           { 17 or 18 }
    UpgradesCompleted: Integer;
    UpgradesInProgress: Integer;
    UpgradeInvestmentGold: Integer;
    ActiveUpgradeSummary: AnsiString;
  end;
  TObserverPlayerArray = array of TObserverPlayerSnapshot;

  TObserverHudState = record
    HudVisible: Boolean;
    ObserverPanelVisible: Boolean;
    ActiveTab: TObserverTab;
    PovMode: TReplayPovMode;
    SelectedPlayerSlot: Integer; { 0 = All/Observer, 1..8 = Player }
    FogMode: TReplayFogMode;
    SortDefeatedLast: Boolean;

    PlayerCount: Integer;
    Players: array[1..REPLAY_MAX_PLAYERS] of TObserverPlayerSnapshot;

    CurrentTick: Int64;
    TotalTicks: Int64;
    TicksPerSecond: Double;
    NormalizedProgress: Single;
    IsPaused: Boolean;
    PlaybackSpeed: Double;
    SpeedPresetIndex: Integer;
    SeekInProgress: Boolean;
    SeekProgress: Single;

    IsHoveringTimeline: Boolean;
    HoverNormX: Single;
    HoverTick: Int64;
    HoverTimeText: AnsiString;

    IsDraggingTimeline: Boolean;
    DragNormX: Single;
    DragTick: Int64;

    BookmarkCount: Integer;
    ActiveBookmarkIndex: Integer;
  end;

  { Controller notification callbacks }
  TReplayBookmarkEvent   = procedure(Sender: TObject; const ABookmark: TReplayBookmark) of object;
  TReplayPovChangedEvent = procedure(Sender: TObject; APovMode: TReplayPovMode;
                                     APlayerSlot: Integer; AFogMode: TReplayFogMode) of object;
  TReplayCommandEvent    = procedure(Sender: TObject; ACommand: TReplayHudCommand) of object;

  { --------------------------------------------------------------------------
    4. Main Replay HUD & Observer Controller
    -------------------------------------------------------------------------- }
  TReplayHudController = class(TObject)
  private
    FTransport: IReplayTransport;
    FState: TObserverHudState;
    FCustomBookmarks: TReplayBookmarkArray;

    FAutoPauseOnStep: Boolean;
    FLiveScrubWhileDragging: Boolean;
    FWrapBookmarks: Boolean;
    FSkipSmallSec: Double;
    FSkipMediumSec: Double;
    FSkipLargeSec: Double;
    FBookmarkSnapToleranceNorm: Single;
    FBookmarkPrevGraceSec: Double;

    FDragOriginTick: Int64;
    FDragWasPaused: Boolean;
    FLastHoverPreview: TTimelineHoverPreview;
    FLastCommand: TReplayHudCommand;
    FCustomBookmarkCounter: Integer;

    FOnBookmarkJumped: TReplayBookmarkEvent;
    FOnPovChanged: TReplayPovChangedEvent;
    FOnCommandExecuted: TReplayCommandEvent;

    function GetSafeTps: Double;
    function GetSafeTotalTicks: Int64;
    function GetSafeCurrentTick: Int64;
    function GetSafePlaybackSpeed: Double;
    function GetSafeIsPaused: Boolean;
    procedure NotifyPovChanged;
    procedure NotifyBookmarkJumped(const ABookmark: TReplayBookmark);
    procedure NotifyCommandExecuted(ACommand: TReplayHudCommand);
    function BuildMergedSortedBookmarks: TReplayBookmarkArray;
    function FindNearestBookmarkIndex(const ABookmarks: TReplayBookmarkArray;
                                      ANormX: Single): Integer;
    function FindActiveBookmarkIndex(const ABookmarks: TReplayBookmarkArray;
                                     ACurrentTick: Int64): Integer;
    function GetActiveTab: TObserverTab;
    function GetPovMode: TReplayPovMode;
    function GetSelectedPlayerSlot: Integer;
    function GetFogMode: TReplayFogMode;
    function GetHudVisible: Boolean;
    function GetObserverPanelVisible: Boolean;
    function GetSortDefeatedLast: Boolean;
    procedure SetSortDefeatedLast(AValue: Boolean);
    function GetIsDraggingTimeline: Boolean;
    function GetIsHoveringTimeline: Boolean;
  public
    constructor Create(const ATransport: IReplayTransport = nil);
    destructor Destroy; override;

    procedure SetTransport(const ATransport: IReplayTransport);
    procedure SyncFromTransport;

    { Playback & Speed Controls }
    function TogglePause: Boolean;
    procedure SetPaused(APaused: Boolean);
    function SpeedUp: Double;
    function SpeedDown: Double;
    function ResetSpeed: Double;
    function SetSpeedPresetIndex(AIndex: Integer): Double;
    function SetSpeed(ASpeed: Double): Double;
    function GetSpeedPresetIndex: Integer;

    { Bi-Directional Seek, Skip & Single-Tick Stepping }
    function SeekToTick(ATargetTick: Int64): Int64;
    function SkipBySeconds(ADeltaSeconds: Double): Int64;
    function SkipByTicks(ADeltaTicks: Int64): Int64;
    function StepSingleTick(ADelta: Integer): Int64;
    function JumpToStart: Int64;
    function JumpToEnd: Int64;

    { Timeline Scrubber Bar Interaction }
    function NormXToTick(ANormX: Single): Int64;
    function TickToNormX(ATick: Int64): Single;
    function HandleTimelineHover(ANormX: Single): TTimelineHoverPreview;
    procedure HandleTimelineHoverLeave;
    function HandleTimelineClick(ANormX: Single): Int64;
    function BeginTimelineDrag(ANormX: Single): TTimelineHoverPreview;
    function UpdateTimelineDrag(ANormX: Single): TTimelineHoverPreview;
    function EndTimelineDrag(ANormX: Single; ACommit: Boolean = True): Int64;
    procedure CancelTimelineDrag;

    { Bookmarks }
    procedure ClearCustomBookmarks;
    function AddCustomBookmark(ATick: Int64; const ALabel: AnsiString;
                               AKind: TReplayBookmarkKind = rbkCustom;
                               AWorldX: Single = 0.0; AWorldY: Single = 0.0;
                               APlayerMask: LongWord = 0;
                               AIntensity: Single = 1.0): Integer;
    function AddBookmarkAtCurrentTick(const ALabel: AnsiString = ''): Integer;
    function GetAllBookmarks: TReplayBookmarkArray;
    function GetBookmarkCount: Integer;
    function JumpToNextBookmark(out ABookmark: TReplayBookmark): Boolean; overload;
    function JumpToNextBookmark: Boolean; overload;
    function JumpToPreviousBookmark(out ABookmark: TReplayBookmark): Boolean; overload;
    function JumpToPreviousBookmark: Boolean; overload;
    function JumpToBookmarkIndex(AIndex: Integer; out ABookmark: TReplayBookmark): Boolean;

    { Hotkeys & Toolbar Hit-Testing }
    function ResolveHotkeyCommand(AVirtualKey: Word; AModifiers: TReplayKeyMods): TReplayHudCommand;
    function HandleKeyDown(AVirtualKey: Word; AModifiers: TReplayKeyMods): Boolean;
    function ExecuteCommand(ACommand: TReplayHudCommand): Boolean;
    function HandleToolbarClick(const ALayout: TReplayToolbarLayout;
                                AX, AY: Single): TReplayToolbarButton;

    { Observer POV, Fog-of-War & Telemetry }
    procedure ClearPlayers;
    function SetPlayerSnapshot(const ASnapshot: TObserverPlayerSnapshot): Boolean;
    function GetPlayerSnapshot(ASlot: Integer; out ASnapshot: TObserverPlayerSnapshot): Boolean;
    function GetActivePlayerCount: Integer;
    function SelectPlayerPov(ASlot: Integer): Boolean;
    procedure SelectObserverAll;
    function ToggleFogOfWar: TReplayFogMode;
    procedure SetFogMode(AFogMode: TReplayFogMode);
    procedure SelectObserverTab(ATab: TObserverTab);
    function NextObserverTab: TObserverTab;
    function PrevObserverTab: TObserverTab;
    function ToggleHudVisibility: Boolean;
    function ToggleObserverPanelVisibility: Boolean;
    function GetSortedPlayersForTab(ATab: TObserverTab): TObserverPlayerArray;
    function GetObserverHudState: TObserverHudState;

    { HUD Text Formatting }
    function FormatPovLabel: AnsiString;
    function FormatFogLabel: AnsiString;
    function FormatTimelineBar(ABarWidth: Integer = REPLAY_DEFAULT_TIMELINE_WIDTH): AnsiString;
    function FormatTimelineBarEx(ABarWidth: Integer = 24;
                                 AShowBookmarks: Boolean = True;
                                 AShowHover: Boolean = True): AnsiString;
    procedure FormatObserverPanelLines(ATab: TObserverTab; AOutLines: TStrings);
    function FormatObserverPanel(ATab: TObserverTab): AnsiString;
    function FormatActiveObserverPanel: AnsiString;

    property Transport: IReplayTransport read FTransport write SetTransport;
    property ActiveTab: TObserverTab read GetActiveTab write SelectObserverTab;
    property PovMode: TReplayPovMode read GetPovMode;
    property SelectedPlayerSlot: Integer read GetSelectedPlayerSlot;
    property FogMode: TReplayFogMode read GetFogMode write SetFogMode;
    property HudVisible: Boolean read GetHudVisible;
    property ObserverPanelVisible: Boolean read GetObserverPanelVisible;
    property SortDefeatedLast: Boolean read GetSortDefeatedLast write SetSortDefeatedLast;
    property AutoPauseOnStep: Boolean read FAutoPauseOnStep write FAutoPauseOnStep;
    property LiveScrubWhileDragging: Boolean read FLiveScrubWhileDragging write FLiveScrubWhileDragging;
    property WrapBookmarks: Boolean read FWrapBookmarks write FWrapBookmarks;
    property SkipSmallSec: Double read FSkipSmallSec write FSkipSmallSec;
    property SkipMediumSec: Double read FSkipMediumSec write FSkipMediumSec;
    property SkipLargeSec: Double read FSkipLargeSec write FSkipLargeSec;
    property BookmarkSnapToleranceNorm: Single read FBookmarkSnapToleranceNorm write FBookmarkSnapToleranceNorm;
    property BookmarkPrevGraceSec: Double read FBookmarkPrevGraceSec write FBookmarkPrevGraceSec;
    property IsDraggingTimeline: Boolean read GetIsDraggingTimeline;
    property IsHoveringTimeline: Boolean read GetIsHoveringTimeline;
    property LastHoverPreview: TTimelineHoverPreview read FLastHoverPreview;
    property LastCommand: TReplayHudCommand read FLastCommand;

    property OnBookmarkJumped: TReplayBookmarkEvent read FOnBookmarkJumped write FOnBookmarkJumped;
    property OnPovChanged: TReplayPovChangedEvent read FOnPovChanged write FOnPovChanged;
    property OnCommandExecuted: TReplayCommandEvent read FOnCommandExecuted write FOnCommandExecuted;
  end;

{ ----------------------------------------------------------------------------
  5. Standalone Helpers & Built-In Self-Test
  ---------------------------------------------------------------------------- }
function MakeReplayRect(ALeft, ATop, ARight, ABottom: Single): TReplayRect;
function PointInReplayRect(const ARect: TReplayRect; AX, AY: Single): Boolean;
function MakeBookmark(ATick: Int64; AKind: TReplayBookmarkKind;
                      const ALabel: AnsiString;
                      AWorldX: Single = 0.0; AWorldY: Single = 0.0;
                      APlayerMask: LongWord = 0;
                      AIntensity: Single = 1.0): TReplayBookmark;
function MakeEmptyPlayerSnapshot(ASlot: Integer): TObserverPlayerSnapshot;
function GetPlayerTotalResources(const ASnap: TObserverPlayerSnapshot): Int64;
function GetPlayerKDRatio(const ASnap: TObserverPlayerSnapshot): Double;

function FormatReplayTimestamp(ASeconds: Double): AnsiString;
function FormatReplayDeltaTime(ADeltaSeconds: Double): AnsiString;
function FormatReplaySpeed(ASpeed: Double): AnsiString;
function ObserverTabToName(ATab: TObserverTab): AnsiString;
function BookmarkKindToName(AKind: TReplayBookmarkKind): AnsiString;
function ReplayCommandToName(ACommand: TReplayHudCommand): AnsiString;

function RunReplayHudSelfTest(out AReport: AnsiString): Boolean; overload;
function RunReplayHudSelfTest: Boolean; overload;

implementation

{ ============================================================================
  Internal Locale-Independent Math & Formatting Utilities
  ============================================================================ }

function ClampSingle(AValue, AMin, AMax: Single): Single;
begin
  if AValue < AMin then
    Result := AMin
  else if AValue > AMax then
    Result := AMax
  else
    Result := AValue;
end;

function ClampInt64(AValue, AMin, AMax: Int64): Int64;
begin
  if AValue < AMin then
    Result := AMin
  else if AValue > AMax then
    Result := AMax
  else
    Result := AValue;
end;

function ClampInt(AValue, AMin, AMax: Integer): Integer;
begin
  if AValue < AMin then
    Result := AMin
  else if AValue > AMax then
    Result := AMax
  else
    Result := AValue;
end;

function PadTwoDigits(AValue: Int64): AnsiString;
begin
  if AValue < 0 then
    AValue := 0;
  if AValue < 10 then
    Result := '0' + IntToStr(AValue)
  else
    Result := IntToStr(AValue);
end;

{ Locale-independent fixed-decimal formatter using '.' (immune to Regional Settings) }
function FormatFixedDot(AValue: Double; ADecimals: Integer): AnsiString;
var
  Neg: Boolean;
  Scale: Int64;
  Scaled: Int64;
  IntPart: Int64;
  FracPart: Int64;
  FracStr: AnsiString;
  I: Integer;
begin
  if ADecimals < 0 then
    ADecimals := 0
  else if ADecimals > 4 then
    ADecimals := 4;

  Neg := AValue < 0.0;
  if Neg then
    AValue := -AValue;

  Scale := 1;
  for I := 1 to ADecimals do
    Scale := Scale * 10;

  Scaled := Round(AValue * Scale);
  if Scaled = 0 then
    Neg := False;

  IntPart := Scaled div Scale;
  FracPart := Scaled mod Scale;

  Result := IntToStr(IntPart);
  if ADecimals > 0 then
  begin
    FracStr := IntToStr(FracPart);
    while Length(FracStr) < ADecimals do
      FracStr := '0' + FracStr;
    Result := Result + '.' + FracStr;
  end;

  if Neg then
    Result := '-' + Result;
end;

function PadRightStr(const AStr: AnsiString; AWidth: Integer): AnsiString;
var
  Len: Integer;
begin
  Len := Length(AStr);
  if Len >= AWidth then
  begin
    if AWidth <= 0 then
      Result := ''
    else if Len > AWidth then
    begin
      if AWidth >= 4 then
        Result := Copy(AStr, 1, AWidth - 2) + '..'
      else
        Result := Copy(AStr, 1, AWidth);
    end
    else
      Result := AStr;
  end
  else
    Result := AStr + StringOfChar(' ', AWidth - Len);
end;

function PadLeftStr(const AStr: AnsiString; AWidth: Integer): AnsiString;
var
  Len: Integer;
begin
  Len := Length(AStr);
  if Len >= AWidth then
    Result := AStr
  else
    Result := StringOfChar(' ', AWidth - Len) + AStr;
end;

function FormatCompactInt(AValue: Int64): AnsiString;
var
  Neg: Boolean;
  AbsVal: Int64;
begin
  Neg := AValue < 0;
  if Neg then
    AbsVal := -AValue
  else
    AbsVal := AValue;

  if AbsVal >= 1000000 then
    Result := FormatFixedDot(AbsVal / 1000000.0, 1) + 'M'
  else if AbsVal >= 10000 then
    Result := FormatFixedDot(AbsVal / 1000.0, 1) + 'k'
  else
    Result := IntToStr(AbsVal);

  if Neg then
    Result := '-' + Result;
end;

function NearestSpeedPresetIndex(ASpeed: Double): Integer;
var
  I: Integer;
  BestIdx: Integer;
  BestDiff: Double;
  Diff: Double;
begin
  BestIdx := 0;
  BestDiff := Abs(ASpeed - REPLAY_SPEED_PRESETS[0]);
  for I := 1 to REPLAY_SPEED_PRESET_COUNT - 1 do
  begin
    Diff := Abs(ASpeed - REPLAY_SPEED_PRESETS[I]);
    if Diff < BestDiff then
    begin
      BestDiff := Diff;
      BestIdx := I;
    end;
  end;
  Result := BestIdx;
end;

{ ============================================================================
  Standalone Helper Implementations
  ============================================================================ }

function MakeReplayRect(ALeft, ATop, ARight, ABottom: Single): TReplayRect;
begin
  Result.Left := ALeft;
  Result.Top := ATop;
  Result.Right := ARight;
  Result.Bottom := ABottom;
end;

function PointInReplayRect(const ARect: TReplayRect; AX, AY: Single): Boolean;
begin
  Result := (AX >= ARect.Left) and (AX <= ARect.Right) and
            (AY >= ARect.Top) and (AY <= ARect.Bottom);
end;

function MakeBookmark(ATick: Int64; AKind: TReplayBookmarkKind;
                      const ALabel: AnsiString;
                      AWorldX: Single; AWorldY: Single;
                      APlayerMask: LongWord;
                      AIntensity: Single): TReplayBookmark;
begin
  if ATick < 0 then
    ATick := 0;
  Result.Tick := ATick;
  Result.Kind := AKind;
  Result.LabelText := ALabel;
  Result.WorldX := AWorldX;
  Result.WorldY := AWorldY;
  Result.PlayerMask := APlayerMask;
  Result.Intensity := AIntensity;
end;

function MakeEmptyPlayerSnapshot(ASlot: Integer): TObserverPlayerSnapshot;
begin
  Result.PlayerSlot := ASlot;
  Result.PlayerName := '';
  Result.NationName := '';
  Result.TeamId := 0;
  Result.ColorARGB := 0;
  Result.IsActive := False;
  Result.IsDefeated := False;
  Result.IsAI := False;
  Result.TotalScore := 0;
  Result.Population := 0;
  Result.PopCap := 0;
  Result.TownCenters := 0;
  Result.Peasants := 0;
  Result.IdlePeasants := 0;
  Result.MilitaryUnits := 0;
  Result.Food := 0;
  Result.Wood := 0;
  Result.Stone := 0;
  Result.Gold := 0;
  Result.Iron := 0;
  Result.Coal := 0;
  Result.IncomePerMin := 0;
  Result.TotalResourcesGathered := 0;
  Result.InfantryCount := 0;
  Result.CavalryCount := 0;
  Result.ArtilleryCount := 0;
  Result.NavalCount := 0;
  Result.ArmyValue := 0;
  Result.Kills := 0;
  Result.Losses := 0;
  Result.ActiveQueueCount := 0;
  Result.BarracksCount := 0;
  Result.StablesCount := 0;
  Result.ArtilleryDepotsCount := 0;
  Result.UnitsTrainedTotal := 0;
  Result.ActiveProductionSummary := '';
  Result.CurrentAPM := 0;
  Result.AverageAPM := 0;
  Result.PeakAPM := 0;
  Result.EffectiveAPM := 0;
  Result.TotalCommands := 0;
  Result.Century := 17;
  Result.UpgradesCompleted := 0;
  Result.UpgradesInProgress := 0;
  Result.UpgradeInvestmentGold := 0;
  Result.ActiveUpgradeSummary := '';
end;

function MakeEmptyHoverPreview: TTimelineHoverPreview;
begin
  Result.IsValid := False;
  Result.NormX := 0.0;
  Result.TargetTick := 0;
  Result.TimestampSec := 0.0;
  Result.FormattedTime := '';
  Result.DeltaTicks := 0;
  Result.DeltaSec := 0.0;
  Result.FormattedDelta := '';
  Result.HasNearbyBookmark := False;
  Result.NearbyBookmarkIndex := -1;
  Result.NearbyBookmark := MakeBookmark(0, rbkCustom, '');
end;

function GetPlayerTotalResources(const ASnap: TObserverPlayerSnapshot): Int64;
begin
  Result := Int64(ASnap.Food) + Int64(ASnap.Wood) + Int64(ASnap.Stone) +
            Int64(ASnap.Gold) + Int64(ASnap.Iron) + Int64(ASnap.Coal);
end;

function GetPlayerKDRatio(const ASnap: TObserverPlayerSnapshot): Double;
begin
  if ASnap.Losses <= 0 then
    Result := ASnap.Kills
  else
    Result := ASnap.Kills / ASnap.Losses;
end;

function FormatReplayTimestamp(ASeconds: Double): AnsiString;
var
  TotalSec: Int64;
  Hours: Int64;
  Mins: Int64;
  Secs: Int64;
begin
  if ASeconds < 0.0 then
    ASeconds := 0.0;
  TotalSec := Trunc(ASeconds + 0.0001);
  Hours := TotalSec div 3600;
  Mins := (TotalSec mod 3600) div 60;
  Secs := TotalSec mod 60;
  if Hours > 0 then
    Result := IntToStr(Hours) + ':' + PadTwoDigits(Mins) + ':' + PadTwoDigits(Secs)
  else
    Result := PadTwoDigits(Mins) + ':' + PadTwoDigits(Secs);
end;

function FormatReplayDeltaTime(ADeltaSeconds: Double): AnsiString;
var
  SignChar: AnsiString;
begin
  if ADeltaSeconds < -0.0001 then
  begin
    SignChar := '-';
    ADeltaSeconds := -ADeltaSeconds;
  end
  else
    SignChar := '+';
  Result := SignChar + FormatReplayTimestamp(ADeltaSeconds);
end;

function FormatReplaySpeed(ASpeed: Double): AnsiString;
var
  Tenths: Double;
begin
  if ASpeed < 0.0 then
    ASpeed := 0.0;
  Tenths := ASpeed * 10.0;
  if Abs(Tenths - Round(Tenths)) > 0.001 then
    Result := FormatFixedDot(ASpeed, 2) + 'x'
  else
    Result := FormatFixedDot(ASpeed, 1) + 'x';
end;

function ObserverTabToName(ATab: TObserverTab): AnsiString;
begin
  case ATab of
    otOverview:   Result := 'Overview';
    otEconomy:    Result := 'Economy';
    otArmy:       Result := 'Army';
    otProduction: Result := 'Production';
    otAPM:        Result := 'APM';
    otUpgrades:   Result := 'Upgrades';
  else
    Result := 'Overview';
  end;
end;

function BookmarkKindToName(AKind: TReplayBookmarkKind): AnsiString;
begin
  case AKind of
    rbkBattle:     Result := 'Battle';
    rbkAgeAdvance: Result := 'Century';
    rbkTownFall:   Result := 'TownFall';
    rbkWonder:     Result := 'Wonder';
    rbkCustom:     Result := 'Bookmark';
  else
    Result := 'Bookmark';
  end;
end;

function ReplayCommandToName(ACommand: TReplayHudCommand): AnsiString;
begin
  case ACommand of
    rhcNone:                 Result := 'None';
    rhcTogglePause:          Result := 'TogglePause';
    rhcSpeedUp:              Result := 'SpeedUp';
    rhcSpeedDown:            Result := 'SpeedDown';
    rhcSpeedReset:           Result := 'SpeedReset';
    rhcSkipBackSmall:        Result := 'SkipBack10s';
    rhcSkipForwardSmall:     Result := 'SkipForward10s';
    rhcSkipBackMedium:       Result := 'SkipBack30s';
    rhcSkipForwardMedium:    Result := 'SkipForward30s';
    rhcSkipBackLarge:        Result := 'SkipBack60s';
    rhcSkipForwardLarge:     Result := 'SkipForward60s';
    rhcStepBackTick:         Result := 'StepBackTick';
    rhcStepForwardTick:      Result := 'StepForwardTick';
    rhcJumpStart:            Result := 'JumpStart';
    rhcJumpEnd:              Result := 'JumpEnd';
    rhcPrevBookmark:         Result := 'PrevBookmark';
    rhcNextBookmark:         Result := 'NextBookmark';
    rhcAddBookmark:          Result := 'AddBookmark';
    rhcPovPlayer1:           Result := 'PovPlayer1';
    rhcPovPlayer2:           Result := 'PovPlayer2';
    rhcPovPlayer3:           Result := 'PovPlayer3';
    rhcPovPlayer4:           Result := 'PovPlayer4';
    rhcPovPlayer5:           Result := 'PovPlayer5';
    rhcPovPlayer6:           Result := 'PovPlayer6';
    rhcPovPlayer7:           Result := 'PovPlayer7';
    rhcPovPlayer8:           Result := 'PovPlayer8';
    rhcPovObserverAll:       Result := 'PovObserverAll';
    rhcToggleFogOfWar:       Result := 'ToggleFogOfWar';
    rhcToggleHudVisibility:  Result := 'ToggleHudVisibility';
    rhcToggleObserverPanel:  Result := 'ToggleObserverPanel';
    rhcNextObserverTab:      Result := 'NextObserverTab';
    rhcPrevObserverTab:      Result := 'PrevObserverTab';
    rhcTabOverview:          Result := 'TabOverview';
    rhcTabEconomy:           Result := 'TabEconomy';
    rhcTabArmy:              Result := 'TabArmy';
    rhcTabProduction:        Result := 'TabProduction';
    rhcTabAPM:               Result := 'TabAPM';
    rhcTabUpgrades:          Result := 'TabUpgrades';
  else
    Result := 'Unknown';
  end;
end;

{ ============================================================================
  TReplayDelegateTransport
  ============================================================================ }

function TReplayDelegateTransport.GetCurrentTick: Int64;
begin
  if Assigned(FOnGetCurrentTick) then
    Result := FOnGetCurrentTick
  else
    Result := 0;
end;

function TReplayDelegateTransport.GetTotalTicks: Int64;
begin
  if Assigned(FOnGetTotalTicks) then
    Result := FOnGetTotalTicks
  else
    Result := 0;
end;

function TReplayDelegateTransport.GetTicksPerSecond: Double;
begin
  if Assigned(FOnGetTicksPerSecond) then
    Result := FOnGetTicksPerSecond
  else
    Result := REPLAY_DEFAULT_TPS;
  if Result <= 0.0 then
    Result := REPLAY_DEFAULT_TPS;
end;

function TReplayDelegateTransport.GetIsPaused: Boolean;
begin
  if Assigned(FOnGetIsPaused) then
    Result := FOnGetIsPaused
  else
    Result := False;
end;

procedure TReplayDelegateTransport.SetPaused(APaused: Boolean);
begin
  if Assigned(FOnSetPaused) then
    FOnSetPaused(APaused);
end;

function TReplayDelegateTransport.GetPlaybackSpeed: Double;
begin
  if Assigned(FOnGetPlaybackSpeed) then
    Result := FOnGetPlaybackSpeed
  else
    Result := 1.0;
end;

procedure TReplayDelegateTransport.SetPlaybackSpeed(ASpeed: Double);
begin
  if Assigned(FOnSetPlaybackSpeed) then
    FOnSetPlaybackSpeed(ASpeed);
end;

function TReplayDelegateTransport.SeekToTick(ATargetTick: Int64): Boolean;
begin
  if Assigned(FOnSeekToTick) then
    Result := FOnSeekToTick(ATargetTick)
  else
    Result := False;
end;

function TReplayDelegateTransport.StepTicks(ADeltaTicks: Int64): Boolean;
var
  Target: Int64;
begin
  if Assigned(FOnStepTicks) then
    Result := FOnStepTicks(ADeltaTicks)
  else if Assigned(FOnSeekToTick) then
  begin
    Target := ClampInt64(GetCurrentTick + ADeltaTicks, 0, GetTotalTicks);
    Result := FOnSeekToTick(Target);
  end
  else
    Result := False;
end;

function TReplayDelegateTransport.GetSeekInProgress: Boolean;
begin
  if Assigned(FOnGetSeekInProgress) then
    Result := FOnGetSeekInProgress
  else
    Result := False;
end;

function TReplayDelegateTransport.GetSeekProgress: Single;
begin
  if Assigned(FOnGetSeekProgress) then
    Result := ClampSingle(FOnGetSeekProgress, 0.0, 1.0)
  else
    Result := 0.0;
end;

function TReplayDelegateTransport.GetBookmarkCount: Integer;
begin
  if Assigned(FOnGetBookmarkCount) then
    Result := FOnGetBookmarkCount
  else
    Result := 0;
end;

function TReplayDelegateTransport.GetBookmark(AIndex: Integer;
                                              out ABookmark: TReplayBookmark): Boolean;
begin
  ABookmark := MakeBookmark(0, rbkCustom, '');
  if Assigned(FOnGetBookmark) then
    Result := FOnGetBookmark(AIndex, ABookmark)
  else
    Result := False;
end;

{ ============================================================================
  TMemoryReplayTransport
  ============================================================================ }

constructor TMemoryReplayTransport.Create(ATotalTicks: Int64;
                                          ATicksPerSecond: Double);
begin
  inherited Create;
  FCurrentTick := 0;
  if ATotalTicks < 0 then
    FTotalTicks := 0
  else
    FTotalTicks := ATotalTicks;
  if ATicksPerSecond <= 0.0 then
    FTicksPerSecond := REPLAY_DEFAULT_TPS
  else
    FTicksPerSecond := ATicksPerSecond;
  FIsPaused := False;
  FPlaybackSpeed := 1.0;
  FSeekInProgress := False;
  FSeekProgress := 0.0;
  SetLength(FBookmarks, 0);
  FSeekCount := 0;
  FRewindCount := 0;
  FForwardSeekCount := 0;
  FStepCount := 0;
  FFractionalTick := 0.0;
end;

function TMemoryReplayTransport.GetCurrentTick: Int64;
begin
  Result := FCurrentTick;
end;

function TMemoryReplayTransport.GetTotalTicks: Int64;
begin
  Result := FTotalTicks;
end;

function TMemoryReplayTransport.GetTicksPerSecond: Double;
begin
  Result := FTicksPerSecond;
end;

function TMemoryReplayTransport.GetIsPaused: Boolean;
begin
  Result := FIsPaused;
end;

procedure TMemoryReplayTransport.SetPaused(APaused: Boolean);
begin
  FIsPaused := APaused;
end;

function TMemoryReplayTransport.GetPlaybackSpeed: Double;
begin
  Result := FPlaybackSpeed;
end;

procedure TMemoryReplayTransport.SetPlaybackSpeed(ASpeed: Double);
begin
  if ASpeed < REPLAY_SPEED_PRESETS[0] then
    ASpeed := REPLAY_SPEED_PRESETS[0]
  else if ASpeed > REPLAY_SPEED_PRESETS[REPLAY_SPEED_PRESET_COUNT - 1] then
    ASpeed := REPLAY_SPEED_PRESETS[REPLAY_SPEED_PRESET_COUNT - 1];
  FPlaybackSpeed := ASpeed;
end;

function TMemoryReplayTransport.SeekToTick(ATargetTick: Int64): Boolean;
var
  Clamped: Int64;
begin
  Clamped := ClampInt64(ATargetTick, 0, FTotalTicks);
  Inc(FSeekCount);
  if Clamped < FCurrentTick then
    Inc(FRewindCount)
  else if Clamped > FCurrentTick then
    Inc(FForwardSeekCount);
  FCurrentTick := Clamped;
  FFractionalTick := 0.0;
  FSeekInProgress := False;
  FSeekProgress := 1.0;
  Result := True;
end;

function TMemoryReplayTransport.StepTicks(ADeltaTicks: Int64): Boolean;
var
  Clamped: Int64;
begin
  Clamped := ClampInt64(FCurrentTick + ADeltaTicks, 0, FTotalTicks);
  Inc(FStepCount);
  if Clamped < FCurrentTick then
    Inc(FRewindCount)
  else if Clamped > FCurrentTick then
    Inc(FForwardSeekCount);
  FCurrentTick := Clamped;
  FFractionalTick := 0.0;
  Result := True;
end;

function TMemoryReplayTransport.GetSeekInProgress: Boolean;
begin
  Result := FSeekInProgress;
end;

function TMemoryReplayTransport.GetSeekProgress: Single;
begin
  Result := FSeekProgress;
end;

function TMemoryReplayTransport.GetBookmarkCount: Integer;
begin
  Result := Length(FBookmarks);
end;

function TMemoryReplayTransport.GetBookmark(AIndex: Integer;
                                            out ABookmark: TReplayBookmark): Boolean;
begin
  if (AIndex >= 0) and (AIndex < Length(FBookmarks)) then
  begin
    ABookmark := FBookmarks[AIndex];
    Result := True;
  end
  else
  begin
    ABookmark := MakeBookmark(0, rbkCustom, '');
    Result := False;
  end;
end;

procedure TMemoryReplayTransport.ClearBookmarks;
begin
  SetLength(FBookmarks, 0);
end;

function TMemoryReplayTransport.AddBookmark(const ABookmark: TReplayBookmark): Integer;
var
  N: Integer;
begin
  N := Length(FBookmarks);
  SetLength(FBookmarks, N + 1);
  FBookmarks[N] := ABookmark;
  FBookmarks[N].Tick := ClampInt64(FBookmarks[N].Tick, 0, FTotalTicks);
  Result := N;
end;

procedure TMemoryReplayTransport.SetSeekState(AInProgress: Boolean; AProgress: Single);
begin
  FSeekInProgress := AInProgress;
  FSeekProgress := ClampSingle(AProgress, 0.0, 1.0);
end;

procedure TMemoryReplayTransport.AdvanceRealtime(ADeltaSeconds: Double);
var
  WholeTicks: Int64;
begin
  if FIsPaused or (ADeltaSeconds <= 0.0) then
    Exit;
  FFractionalTick := FFractionalTick + (ADeltaSeconds * FTicksPerSecond * FPlaybackSpeed);
  WholeTicks := Trunc(FFractionalTick);
  if WholeTicks > 0 then
  begin
    FFractionalTick := FFractionalTick - WholeTicks;
    FCurrentTick := ClampInt64(FCurrentTick + WholeTicks, 0, FTotalTicks);
  end;
end;

{ ============================================================================
  Player Sorting Comparator (Tab-Specific Deterministic Ranking)
  ============================================================================ }

function CompareInt64Desc(A, B: Int64): Integer;
begin
  if A > B then
    Result := -1
  else if A < B then
    Result := 1
  else
    Result := 0;
end;

function ComparePlayerForTab(const A, B: TObserverPlayerSnapshot;
                             ATab: TObserverTab;
                             ASortDefeatedLast: Boolean): Integer;
begin
  { Optionally push defeated players to the bottom while keeping them ranked }
  if ASortDefeatedLast and (A.IsDefeated <> B.IsDefeated) then
  begin
    if A.IsDefeated then
      Result := 1
    else
      Result := -1;
    Exit;
  end;

  case ATab of
    otOverview:
      begin
        Result := CompareInt64Desc(A.TotalScore, B.TotalScore);
        if Result = 0 then
          Result := CompareInt64Desc(A.Population, B.Population);
      end;
    otEconomy:
      begin
        Result := CompareInt64Desc(A.IncomePerMin, B.IncomePerMin);
        if Result = 0 then
          Result := CompareInt64Desc(GetPlayerTotalResources(A), GetPlayerTotalResources(B));
        if Result = 0 then
          Result := CompareInt64Desc(A.Peasants, B.Peasants);
      end;
    otArmy:
      begin
        Result := CompareInt64Desc(A.MilitaryUnits, B.MilitaryUnits);
        if Result = 0 then
          Result := CompareInt64Desc(A.ArmyValue, B.ArmyValue);
        if Result = 0 then
          Result := CompareInt64Desc(A.Kills, B.Kills);
      end;
    otProduction:
      begin
        Result := CompareInt64Desc(A.ActiveQueueCount, B.ActiveQueueCount);
        if Result = 0 then
          Result := CompareInt64Desc(A.UnitsTrainedTotal, B.UnitsTrainedTotal);
      end;
    otAPM:
      begin
        Result := CompareInt64Desc(A.CurrentAPM, B.CurrentAPM);
        if Result = 0 then
          Result := CompareInt64Desc(A.AverageAPM, B.AverageAPM);
        if Result = 0 then
          Result := CompareInt64Desc(A.PeakAPM, B.PeakAPM);
      end;
    otUpgrades:
      begin
        Result := CompareInt64Desc(A.Century, B.Century);
        if Result = 0 then
          Result := CompareInt64Desc(A.UpgradesCompleted, B.UpgradesCompleted);
        if Result = 0 then
          Result := CompareInt64Desc(A.UpgradesInProgress, B.UpgradesInProgress);
        if Result = 0 then
          Result := CompareInt64Desc(A.UpgradeInvestmentGold, B.UpgradeInvestmentGold);
      end;
  else
    Result := CompareInt64Desc(A.TotalScore, B.TotalScore);
  end;

  { Deterministic tie-breakers: TotalScore desc, then PlayerSlot asc }
  if Result = 0 then
    Result := CompareInt64Desc(A.TotalScore, B.TotalScore);
  if Result = 0 then
  begin
    if A.PlayerSlot < B.PlayerSlot then
      Result := -1
    else if A.PlayerSlot > B.PlayerSlot then
      Result := 1;
  end;
end;

{ ============================================================================
  TReplayHudController
  ============================================================================ }

constructor TReplayHudController.Create(const ATransport: IReplayTransport);
var
  I: Integer;
begin
  inherited Create;
  FState.HudVisible := True;
  FState.ObserverPanelVisible := True;
  FState.ActiveTab := otOverview;
  FState.PovMode := rpmObserverAll;
  FState.SelectedPlayerSlot := 0;
  FState.FogMode := rfmFullMap;
  FState.SortDefeatedLast := True;
  FState.TicksPerSecond := REPLAY_DEFAULT_TPS;
  FState.PlaybackSpeed := 1.0;
  FState.SpeedPresetIndex := REPLAY_DEFAULT_SPEED_INDEX;
  FState.ActiveBookmarkIndex := -1;

  for I := 1 to REPLAY_MAX_PLAYERS do
    FState.Players[I] := MakeEmptyPlayerSnapshot(I);

  SetLength(FCustomBookmarks, 0);
  FAutoPauseOnStep := True;
  FLiveScrubWhileDragging := False;
  FWrapBookmarks := False;
  FSkipSmallSec := REPLAY_SKIP_SMALL_SEC;
  FSkipMediumSec := REPLAY_SKIP_MEDIUM_SEC;
  FSkipLargeSec := REPLAY_SKIP_LARGE_SEC;
  FBookmarkSnapToleranceNorm := REPLAY_DEFAULT_BOOKMARK_SNAP;
  FBookmarkPrevGraceSec := 0.0;

  FDragOriginTick := 0;
  FDragWasPaused := False;
  FLastHoverPreview := MakeEmptyHoverPreview;
  FLastCommand := rhcNone;
  FCustomBookmarkCounter := 0;

  FTransport := ATransport;
  SyncFromTransport;
end;

destructor TReplayHudController.Destroy;
begin
  FTransport := nil;
  SetLength(FCustomBookmarks, 0);
  inherited Destroy;
end;

procedure TReplayHudController.SetTransport(const ATransport: IReplayTransport);
begin
  FTransport := ATransport;
  FState.IsDraggingTimeline := False;
  FState.IsHoveringTimeline := False;
  SyncFromTransport;
end;

function TReplayHudController.GetSafeTps: Double;
begin
  if FTransport <> nil then
    Result := FTransport.GetTicksPerSecond
  else
    Result := FState.TicksPerSecond;
  if Result <= 0.0 then
    Result := REPLAY_DEFAULT_TPS;
end;

function TReplayHudController.GetSafeTotalTicks: Int64;
begin
  if FTransport <> nil then
    Result := FTransport.GetTotalTicks
  else
    Result := FState.TotalTicks;
  if Result < 0 then
    Result := 0;
end;

function TReplayHudController.GetSafeCurrentTick: Int64;
begin
  if FTransport <> nil then
    Result := FTransport.GetCurrentTick
  else
    Result := FState.CurrentTick;
  Result := ClampInt64(Result, 0, GetSafeTotalTicks);
end;

function TReplayHudController.GetSafePlaybackSpeed: Double;
begin
  if FTransport <> nil then
    Result := FTransport.GetPlaybackSpeed
  else
    Result := FState.PlaybackSpeed;
  if Result <= 0.0 then
    Result := 1.0;
end;

function TReplayHudController.GetSafeIsPaused: Boolean;
begin
  if FTransport <> nil then
    Result := FTransport.GetIsPaused
  else
    Result := FState.IsPaused;
end;

procedure TReplayHudController.NotifyPovChanged;
begin
  if Assigned(FOnPovChanged) then
    FOnPovChanged(Self, FState.PovMode, FState.SelectedPlayerSlot, FState.FogMode);
end;

procedure TReplayHudController.NotifyBookmarkJumped(const ABookmark: TReplayBookmark);
begin
  if Assigned(FOnBookmarkJumped) then
    FOnBookmarkJumped(Self, ABookmark);
end;

procedure TReplayHudController.NotifyCommandExecuted(ACommand: TReplayHudCommand);
begin
  FLastCommand := ACommand;
  if Assigned(FOnCommandExecuted) then
    FOnCommandExecuted(Self, ACommand);
end;

function TReplayHudController.BuildMergedSortedBookmarks: TReplayBookmarkArray;
var
  TransportCount: Integer;
  CustomCount: Integer;
  TotalCount: Integer;
  I, J: Integer;
  OutIdx: Integer;
  Bm: TReplayBookmark;
  Key: TReplayBookmark;
begin
  if FTransport <> nil then
    TransportCount := FTransport.GetBookmarkCount
  else
    TransportCount := 0;
  if TransportCount < 0 then
    TransportCount := 0;

  CustomCount := Length(FCustomBookmarks);
  TotalCount := TransportCount + CustomCount;
  Result := nil;
  SetLength(Result, TotalCount);

  OutIdx := 0;
  for I := 0 to TransportCount - 1 do
  begin
    if FTransport.GetBookmark(I, Bm) then
    begin
      Result[OutIdx] := Bm;
      Inc(OutIdx);
    end;
  end;
  for I := 0 to CustomCount - 1 do
  begin
    Result[OutIdx] := FCustomBookmarks[I];
    Inc(OutIdx);
  end;
  SetLength(Result, OutIdx);

  { Stable insertion sort by Tick ascending (small bookmark lists, O(N) nearly sorted) }
  for I := 1 to OutIdx - 1 do
  begin
    Key := Result[I];
    J := I - 1;
    while (J >= 0) and (Result[J].Tick > Key.Tick) do
    begin
      Result[J + 1] := Result[J];
      Dec(J);
    end;
    Result[J + 1] := Key;
  end;
end;

function TReplayHudController.FindNearestBookmarkIndex(
  const ABookmarks: TReplayBookmarkArray; ANormX: Single): Integer;
var
  I: Integer;
  BestIdx: Integer;
  BestDist: Single;
  BmNorm: Single;
  Dist: Single;
begin
  BestIdx := -1;
  BestDist := FBookmarkSnapToleranceNorm;
  if BestDist <= 0.0 then
  begin
    Result := -1;
    Exit;
  end;

  for I := 0 to Length(ABookmarks) - 1 do
  begin
    BmNorm := TickToNormX(ABookmarks[I].Tick);
    Dist := Abs(BmNorm - ANormX);
    if Dist <= BestDist then
    begin
      BestDist := Dist;
      BestIdx := I;
    end;
  end;
  Result := BestIdx;
end;

function TReplayHudController.FindActiveBookmarkIndex(
  const ABookmarks: TReplayBookmarkArray; ACurrentTick: Int64): Integer;
var
  I: Integer;
begin
  Result := -1;
  for I := 0 to Length(ABookmarks) - 1 do
  begin
    if ABookmarks[I].Tick <= ACurrentTick then
      Result := I
    else
      Break;
  end;
end;

procedure TReplayHudController.SyncFromTransport;
var
  Bookmarks: TReplayBookmarkArray;
begin
  FState.TicksPerSecond := GetSafeTps;
  FState.TotalTicks := GetSafeTotalTicks;
  FState.CurrentTick := GetSafeCurrentTick;
  FState.NormalizedProgress := TickToNormX(FState.CurrentTick);
  FState.IsPaused := GetSafeIsPaused;
  FState.PlaybackSpeed := GetSafePlaybackSpeed;
  FState.SpeedPresetIndex := NearestSpeedPresetIndex(FState.PlaybackSpeed);

  if FTransport <> nil then
  begin
    FState.SeekInProgress := FTransport.GetSeekInProgress;
    FState.SeekProgress := ClampSingle(FTransport.GetSeekProgress, 0.0, 1.0);
  end
  else
  begin
    FState.SeekInProgress := False;
    FState.SeekProgress := 0.0;
  end;

  Bookmarks := BuildMergedSortedBookmarks;
  FState.BookmarkCount := Length(Bookmarks);
  FState.ActiveBookmarkIndex := FindActiveBookmarkIndex(Bookmarks, FState.CurrentTick);
end;

function TReplayHudController.GetActiveTab: TObserverTab;
begin
  Result := FState.ActiveTab;
end;

function TReplayHudController.GetPovMode: TReplayPovMode;
begin
  Result := FState.PovMode;
end;

function TReplayHudController.GetSelectedPlayerSlot: Integer;
begin
  Result := FState.SelectedPlayerSlot;
end;

function TReplayHudController.GetFogMode: TReplayFogMode;
begin
  Result := FState.FogMode;
end;

function TReplayHudController.GetHudVisible: Boolean;
begin
  Result := FState.HudVisible;
end;

function TReplayHudController.GetObserverPanelVisible: Boolean;
begin
  Result := FState.ObserverPanelVisible;
end;

function TReplayHudController.GetSortDefeatedLast: Boolean;
begin
  Result := FState.SortDefeatedLast;
end;

procedure TReplayHudController.SetSortDefeatedLast(AValue: Boolean);
begin
  FState.SortDefeatedLast := AValue;
end;

function TReplayHudController.GetIsDraggingTimeline: Boolean;
begin
  Result := FState.IsDraggingTimeline;
end;

function TReplayHudController.GetIsHoveringTimeline: Boolean;
begin
  Result := FState.IsHoveringTimeline;
end;

{ --- Playback & Speed Controls --- }

function TReplayHudController.TogglePause: Boolean;
begin
  Result := not GetSafeIsPaused;
  SetPaused(Result);
end;

procedure TReplayHudController.SetPaused(APaused: Boolean);
begin
  if FTransport <> nil then
    FTransport.SetPaused(APaused);
  FState.IsPaused := APaused;
  SyncFromTransport;
end;

function TReplayHudController.GetSpeedPresetIndex: Integer;
begin
  Result := NearestSpeedPresetIndex(GetSafePlaybackSpeed);
end;

function TReplayHudController.SetSpeedPresetIndex(AIndex: Integer): Double;
var
  ClampedIdx: Integer;
begin
  ClampedIdx := ClampInt(AIndex, 0, REPLAY_SPEED_PRESET_COUNT - 1);
  Result := SetSpeed(REPLAY_SPEED_PRESETS[ClampedIdx]);
end;

function TReplayHudController.SetSpeed(ASpeed: Double): Double;
var
  MinSpd, MaxSpd: Double;
begin
  MinSpd := REPLAY_SPEED_PRESETS[0];
  MaxSpd := REPLAY_SPEED_PRESETS[REPLAY_SPEED_PRESET_COUNT - 1];
  if ASpeed < MinSpd then
    ASpeed := MinSpd
  else if ASpeed > MaxSpd then
    ASpeed := MaxSpd;

  if FTransport <> nil then
    FTransport.SetPlaybackSpeed(ASpeed);
  FState.PlaybackSpeed := ASpeed;
  SyncFromTransport;
  Result := FState.PlaybackSpeed;
end;

function TReplayHudController.SpeedUp: Double;
var
  Cur: Double;
  I: Integer;
  TargetIdx: Integer;
begin
  Cur := GetSafePlaybackSpeed;
  TargetIdx := REPLAY_SPEED_PRESET_COUNT - 1;
  for I := 0 to REPLAY_SPEED_PRESET_COUNT - 1 do
  begin
    if REPLAY_SPEED_PRESETS[I] > Cur + 0.0001 then
    begin
      TargetIdx := I;
      Break;
    end;
  end;
  Result := SetSpeedPresetIndex(TargetIdx);
end;

function TReplayHudController.SpeedDown: Double;
var
  Cur: Double;
  I: Integer;
  TargetIdx: Integer;
begin
  Cur := GetSafePlaybackSpeed;
  TargetIdx := 0;
  for I := REPLAY_SPEED_PRESET_COUNT - 1 downto 0 do
  begin
    if REPLAY_SPEED_PRESETS[I] < Cur - 0.0001 then
    begin
      TargetIdx := I;
      Break;
    end;
  end;
  Result := SetSpeedPresetIndex(TargetIdx);
end;

function TReplayHudController.ResetSpeed: Double;
begin
  Result := SetSpeedPresetIndex(REPLAY_DEFAULT_SPEED_INDEX);
end;

{ --- Bi-Directional Seek, Skip & Single-Tick Stepping --- }

function TReplayHudController.SeekToTick(ATargetTick: Int64): Int64;
var
  Clamped: Int64;
begin
  Clamped := ClampInt64(ATargetTick, 0, GetSafeTotalTicks);
  if FTransport <> nil then
    FTransport.SeekToTick(Clamped)
  else
    FState.CurrentTick := Clamped;
  SyncFromTransport;
  Result := FState.CurrentTick;
end;

function TReplayHudController.SkipByTicks(ADeltaTicks: Int64): Int64;
var
  Target: Int64;
begin
  Target := ClampInt64(GetSafeCurrentTick + ADeltaTicks, 0, GetSafeTotalTicks);
  Result := SeekToTick(Target);
end;

function TReplayHudController.SkipBySeconds(ADeltaSeconds: Double): Int64;
var
  DeltaTicks: Int64;
begin
  DeltaTicks := Round(ADeltaSeconds * GetSafeTps);
  Result := SkipByTicks(DeltaTicks);
end;

function TReplayHudController.StepSingleTick(ADelta: Integer): Int64;
var
  StepDir: Int64;
begin
  if ADelta < 0 then
    StepDir := -1
  else if ADelta > 0 then
    StepDir := 1
  else
  begin
    SyncFromTransport;
    Result := FState.CurrentTick;
    Exit;
  end;

  if FAutoPauseOnStep then
  begin
    if FTransport <> nil then
      FTransport.SetPaused(True);
    FState.IsPaused := True;
  end;

  if FTransport <> nil then
    FTransport.StepTicks(StepDir)
  else
    FState.CurrentTick := ClampInt64(FState.CurrentTick + StepDir, 0, GetSafeTotalTicks);

  SyncFromTransport;
  Result := FState.CurrentTick;
end;

function TReplayHudController.JumpToStart: Int64;
begin
  Result := SeekToTick(0);
end;

function TReplayHudController.JumpToEnd: Int64;
begin
  Result := SeekToTick(GetSafeTotalTicks);
end;

{ --- Timeline Scrubber Bar Interaction --- }

function TReplayHudController.NormXToTick(ANormX: Single): Int64;
var
  Clamped: Single;
  Total: Int64;
begin
  Clamped := ClampSingle(ANormX, 0.0, 1.0);
  Total := GetSafeTotalTicks;
  if Total <= 0 then
    Result := 0
  else
    Result := ClampInt64(Round(Clamped * (Total * 1.0)), 0, Total);
end;

function TReplayHudController.TickToNormX(ATick: Int64): Single;
var
  Total: Int64;
begin
  Total := GetSafeTotalTicks;
  if Total <= 0 then
    Result := 0.0
  else
    Result := ClampSingle((ClampInt64(ATick, 0, Total) * 1.0) / (Total * 1.0), 0.0, 1.0);
end;

function TReplayHudController.HandleTimelineHover(ANormX: Single): TTimelineHoverPreview;
var
  Clamped: Single;
  Tps: Double;
  CurTick: Int64;
  Bookmarks: TReplayBookmarkArray;
  BmIdx: Integer;
begin
  Result := MakeEmptyHoverPreview;
  Clamped := ClampSingle(ANormX, 0.0, 1.0);
  Tps := GetSafeTps;
  CurTick := GetSafeCurrentTick;

  Result.IsValid := True;
  Result.NormX := Clamped;
  Result.TargetTick := NormXToTick(Clamped);
  Result.TimestampSec := Result.TargetTick / Tps;
  Result.FormattedTime := FormatReplayTimestamp(Result.TimestampSec);
  Result.DeltaTicks := Result.TargetTick - CurTick;
  Result.DeltaSec := Result.DeltaTicks / Tps;
  Result.FormattedDelta := FormatReplayDeltaTime(Result.DeltaSec);
  Result.HasNearbyBookmark := False;
  Result.NearbyBookmarkIndex := -1;

  Bookmarks := BuildMergedSortedBookmarks;
  BmIdx := FindNearestBookmarkIndex(Bookmarks, Clamped);
  if BmIdx >= 0 then
  begin
    Result.HasNearbyBookmark := True;
    Result.NearbyBookmarkIndex := BmIdx;
    Result.NearbyBookmark := Bookmarks[BmIdx];
  end;

  FState.IsHoveringTimeline := True;
  FState.HoverNormX := Result.NormX;
  FState.HoverTick := Result.TargetTick;
  FState.HoverTimeText := Result.FormattedTime;
  FLastHoverPreview := Result;
end;

procedure TReplayHudController.HandleTimelineHoverLeave;
begin
  FState.IsHoveringTimeline := False;
  FState.HoverNormX := 0.0;
  FState.HoverTick := 0;
  FState.HoverTimeText := '';
  FLastHoverPreview := MakeEmptyHoverPreview;
end;

function TReplayHudController.HandleTimelineClick(ANormX: Single): Int64;
var
  Preview: TTimelineHoverPreview;
begin
  Preview := HandleTimelineHover(ANormX);
  Result := SeekToTick(Preview.TargetTick);
end;

function TReplayHudController.BeginTimelineDrag(ANormX: Single): TTimelineHoverPreview;
begin
  SyncFromTransport;
  FDragOriginTick := FState.CurrentTick;
  FDragWasPaused := FState.IsPaused;
  FState.IsDraggingTimeline := True;

  Result := HandleTimelineHover(ANormX);
  FState.DragNormX := Result.NormX;
  FState.DragTick := Result.TargetTick;

  if FLiveScrubWhileDragging then
    SeekToTick(Result.TargetTick);
end;

function TReplayHudController.UpdateTimelineDrag(ANormX: Single): TTimelineHoverPreview;
begin
  if not FState.IsDraggingTimeline then
  begin
    Result := BeginTimelineDrag(ANormX);
    Exit;
  end;

  Result := HandleTimelineHover(ANormX);
  FState.DragNormX := Result.NormX;
  FState.DragTick := Result.TargetTick;

  if FLiveScrubWhileDragging then
    SeekToTick(Result.TargetTick);
end;

function TReplayHudController.EndTimelineDrag(ANormX: Single; ACommit: Boolean): Int64;
var
  Preview: TTimelineHoverPreview;
begin
  Preview := HandleTimelineHover(ANormX);
  FState.IsDraggingTimeline := False;
  FState.DragNormX := Preview.NormX;
  FState.DragTick := Preview.TargetTick;

  if ACommit then
    Result := SeekToTick(Preview.TargetTick)
  else
  begin
    if FLiveScrubWhileDragging then
      SeekToTick(FDragOriginTick);
    if FTransport <> nil then
      FTransport.SetPaused(FDragWasPaused);
    SyncFromTransport;
    Result := FState.CurrentTick;
  end;
end;

procedure TReplayHudController.CancelTimelineDrag;
begin
  if not FState.IsDraggingTimeline then
    Exit;
  FState.IsDraggingTimeline := False;
  if FLiveScrubWhileDragging then
    SeekToTick(FDragOriginTick);
  if FTransport <> nil then
    FTransport.SetPaused(FDragWasPaused);
  SyncFromTransport;
end;

{ --- Bookmarks --- }

procedure TReplayHudController.ClearCustomBookmarks;
begin
  SetLength(FCustomBookmarks, 0);
  SyncFromTransport;
end;

function TReplayHudController.AddCustomBookmark(ATick: Int64;
  const ALabel: AnsiString; AKind: TReplayBookmarkKind;
  AWorldX: Single; AWorldY: Single; APlayerMask: LongWord;
  AIntensity: Single): Integer;
var
  N: Integer;
  FinalLabel: AnsiString;
begin
  Inc(FCustomBookmarkCounter);
  if ALabel = '' then
    FinalLabel := 'Bookmark #' + IntToStr(FCustomBookmarkCounter)
  else
    FinalLabel := ALabel;

  N := Length(FCustomBookmarks);
  SetLength(FCustomBookmarks, N + 1);
  FCustomBookmarks[N] := MakeBookmark(
    ClampInt64(ATick, 0, GetSafeTotalTicks),
    AKind,
    FinalLabel,
    AWorldX,
    AWorldY,
    APlayerMask,
    AIntensity
  );
  SyncFromTransport;
  Result := N;
end;

function TReplayHudController.AddBookmarkAtCurrentTick(const ALabel: AnsiString): Integer;
begin
  Result := AddCustomBookmark(GetSafeCurrentTick, ALabel, rbkCustom);
end;

function TReplayHudController.GetAllBookmarks: TReplayBookmarkArray;
begin
  Result := BuildMergedSortedBookmarks;
end;

function TReplayHudController.GetBookmarkCount: Integer;
begin
  Result := Length(BuildMergedSortedBookmarks);
end;

function TReplayHudController.JumpToBookmarkIndex(AIndex: Integer;
  out ABookmark: TReplayBookmark): Boolean;
var
  Bookmarks: TReplayBookmarkArray;
begin
  ABookmark := MakeBookmark(0, rbkCustom, '');
  Bookmarks := BuildMergedSortedBookmarks;
  if (AIndex < 0) or (AIndex >= Length(Bookmarks)) then
  begin
    Result := False;
    Exit;
  end;

  ABookmark := Bookmarks[AIndex];
  SeekToTick(ABookmark.Tick);
  FState.ActiveBookmarkIndex := AIndex;
  NotifyBookmarkJumped(ABookmark);
  Result := True;
end;

function TReplayHudController.JumpToNextBookmark(out ABookmark: TReplayBookmark): Boolean;
var
  Bookmarks: TReplayBookmarkArray;
  CurTick: Int64;
  I: Integer;
begin
  ABookmark := MakeBookmark(0, rbkCustom, '');
  Bookmarks := BuildMergedSortedBookmarks;
  if Length(Bookmarks) = 0 then
  begin
    Result := False;
    Exit;
  end;

  CurTick := GetSafeCurrentTick;
  for I := 0 to Length(Bookmarks) - 1 do
  begin
    if Bookmarks[I].Tick > CurTick then
    begin
      Result := JumpToBookmarkIndex(I, ABookmark);
      Exit;
    end;
  end;

  if FWrapBookmarks then
    Result := JumpToBookmarkIndex(0, ABookmark)
  else
    Result := False;
end;

function TReplayHudController.JumpToNextBookmark: Boolean;
var
  Dummy: TReplayBookmark;
begin
  Result := JumpToNextBookmark(Dummy);
end;

function TReplayHudController.JumpToPreviousBookmark(out ABookmark: TReplayBookmark): Boolean;
var
  Bookmarks: TReplayBookmarkArray;
  CurTick: Int64;
  GraceTicks: Int64;
  ThresholdTick: Int64;
  I: Integer;
begin
  ABookmark := MakeBookmark(0, rbkCustom, '');
  Bookmarks := BuildMergedSortedBookmarks;
  if Length(Bookmarks) = 0 then
  begin
    Result := False;
    Exit;
  end;

  CurTick := GetSafeCurrentTick;
  if (FBookmarkPrevGraceSec > 0.0) and (not GetSafeIsPaused) then
    GraceTicks := Round(FBookmarkPrevGraceSec * GetSafeTps)
  else
    GraceTicks := 0;

  ThresholdTick := CurTick - GraceTicks;
  for I := Length(Bookmarks) - 1 downto 0 do
  begin
    if Bookmarks[I].Tick < ThresholdTick then
    begin
      Result := JumpToBookmarkIndex(I, ABookmark);
      Exit;
    end;
  end;

  { If grace window skipped the only earlier bookmark, fall back to strict < CurTick }
  if GraceTicks > 0 then
  begin
    for I := Length(Bookmarks) - 1 downto 0 do
    begin
      if Bookmarks[I].Tick < CurTick then
      begin
        Result := JumpToBookmarkIndex(I, ABookmark);
        Exit;
      end;
    end;
  end;

  if FWrapBookmarks then
    Result := JumpToBookmarkIndex(Length(Bookmarks) - 1, ABookmark)
  else
    Result := False;
end;

function TReplayHudController.JumpToPreviousBookmark: Boolean;
var
  Dummy: TReplayBookmark;
begin
  Result := JumpToPreviousBookmark(Dummy);
end;

{ --- Hotkeys & Toolbar Hit-Testing --- }

function TReplayHudController.ResolveHotkeyCommand(AVirtualKey: Word;
  AModifiers: TReplayKeyMods): TReplayHudCommand;
begin
  Result := rhcNone;

  { Alt-chords are reserved for game/system camera or control-group actions }
  if rkmAlt in AModifiers then
    Exit;

  case AVirtualKey of
    REPLAY_VK_SPACE:
      if AModifiers = [] then
        Result := rhcTogglePause;

    REPLAY_VK_OEM_PLUS, REPLAY_VK_ADD:
      if (AModifiers = []) or (AModifiers = [rkmShift]) then
        Result := rhcSpeedUp;

    REPLAY_VK_OEM_MINUS, REPLAY_VK_SUBTRACT:
      if AModifiers = [] then
        Result := rhcSpeedDown;

    REPLAY_VK_BACK:
      if AModifiers = [] then
        Result := rhcSpeedReset;

    REPLAY_VK_LEFT:
      if rkmCtrl in AModifiers then
        Result := rhcSkipBackLarge
      else if rkmShift in AModifiers then
        Result := rhcSkipBackMedium
      else
        Result := rhcSkipBackSmall;

    REPLAY_VK_RIGHT:
      if rkmCtrl in AModifiers then
        Result := rhcSkipForwardLarge
      else if rkmShift in AModifiers then
        Result := rhcSkipForwardMedium
      else
        Result := rhcSkipForwardSmall;

    REPLAY_VK_OEM_COMMA:
      if AModifiers = [] then
        Result := rhcStepBackTick;

    REPLAY_VK_OEM_PERIOD:
      if AModifiers = [] then
        Result := rhcStepForwardTick;

    REPLAY_VK_HOME:
      if AModifiers = [] then
        Result := rhcJumpStart;

    REPLAY_VK_END:
      if AModifiers = [] then
        Result := rhcJumpEnd;

    REPLAY_VK_OEM_4:
      if AModifiers = [] then
        Result := rhcPrevBookmark;

    REPLAY_VK_OEM_6:
      if AModifiers = [] then
        Result := rhcNextBookmark;

    REPLAY_VK_B:
      if AModifiers = [] then
        Result := rhcAddBookmark;

    REPLAY_VK_F1: if AModifiers = [] then Result := rhcPovPlayer1;
    REPLAY_VK_F2: if AModifiers = [] then Result := rhcPovPlayer2;
    REPLAY_VK_F3: if AModifiers = [] then Result := rhcPovPlayer3;
    REPLAY_VK_F4: if AModifiers = [] then Result := rhcPovPlayer4;
    REPLAY_VK_F5: if AModifiers = [] then Result := rhcPovPlayer5;
    REPLAY_VK_F6: if AModifiers = [] then Result := rhcPovPlayer6;
    REPLAY_VK_F7: if AModifiers = [] then Result := rhcPovPlayer7;
    REPLAY_VK_F8: if AModifiers = [] then Result := rhcPovPlayer8;
    REPLAY_VK_F9: if AModifiers = [] then Result := rhcPovObserverAll;

    REPLAY_VK_0:
      if rkmCtrl in AModifiers then
        Result := rhcSpeedReset
      else if AModifiers = [] then
        Result := rhcPovObserverAll;

    REPLAY_VK_1: if AModifiers = [] then Result := rhcTabOverview;
    REPLAY_VK_2: if AModifiers = [] then Result := rhcTabEconomy;
    REPLAY_VK_3: if AModifiers = [] then Result := rhcTabArmy;
    REPLAY_VK_4: if AModifiers = [] then Result := rhcTabProduction;
    REPLAY_VK_5: if AModifiers = [] then Result := rhcTabAPM;
    REPLAY_VK_6: if AModifiers = [] then Result := rhcTabUpgrades;

    REPLAY_VK_F:
      if AModifiers = [] then
        Result := rhcToggleFogOfWar;

    REPLAY_VK_H:
      if AModifiers = [] then
        Result := rhcToggleHudVisibility;

    REPLAY_VK_O:
      if AModifiers = [] then
        Result := rhcToggleObserverPanel;

    REPLAY_VK_TAB:
      if rkmShift in AModifiers then
        Result := rhcPrevObserverTab
      else if AModifiers = [] then
        Result := rhcNextObserverTab;
  end;
end;

function TReplayHudController.ExecuteCommand(ACommand: TReplayHudCommand): Boolean;
begin
  Result := True;
  case ACommand of
    rhcNone:
      begin
        Result := False;
        Exit;
      end;
    rhcTogglePause:         TogglePause;
    rhcSpeedUp:             SpeedUp;
    rhcSpeedDown:           SpeedDown;
    rhcSpeedReset:          ResetSpeed;
    rhcSkipBackSmall:       SkipBySeconds(-FSkipSmallSec);
    rhcSkipForwardSmall:    SkipBySeconds(FSkipSmallSec);
    rhcSkipBackMedium:      SkipBySeconds(-FSkipMediumSec);
    rhcSkipForwardMedium:   SkipBySeconds(FSkipMediumSec);
    rhcSkipBackLarge:       SkipBySeconds(-FSkipLargeSec);
    rhcSkipForwardLarge:    SkipBySeconds(FSkipLargeSec);
    rhcStepBackTick:        StepSingleTick(-1);
    rhcStepForwardTick:     StepSingleTick(1);
    rhcJumpStart:           JumpToStart;
    rhcJumpEnd:             JumpToEnd;
    rhcPrevBookmark:        JumpToPreviousBookmark;
    rhcNextBookmark:        JumpToNextBookmark;
    rhcAddBookmark:         AddBookmarkAtCurrentTick('');
    rhcPovPlayer1:          SelectPlayerPov(1);
    rhcPovPlayer2:          SelectPlayerPov(2);
    rhcPovPlayer3:          SelectPlayerPov(3);
    rhcPovPlayer4:          SelectPlayerPov(4);
    rhcPovPlayer5:          SelectPlayerPov(5);
    rhcPovPlayer6:          SelectPlayerPov(6);
    rhcPovPlayer7:          SelectPlayerPov(7);
    rhcPovPlayer8:          SelectPlayerPov(8);
    rhcPovObserverAll:      SelectObserverAll;
    rhcToggleFogOfWar:      ToggleFogOfWar;
    rhcToggleHudVisibility: ToggleHudVisibility;
    rhcToggleObserverPanel: ToggleObserverPanelVisibility;
    rhcNextObserverTab:     NextObserverTab;
    rhcPrevObserverTab:     PrevObserverTab;
    rhcTabOverview:         SelectObserverTab(otOverview);
    rhcTabEconomy:          SelectObserverTab(otEconomy);
    rhcTabArmy:             SelectObserverTab(otArmy);
    rhcTabProduction:       SelectObserverTab(otProduction);
    rhcTabAPM:              SelectObserverTab(otAPM);
    rhcTabUpgrades:         SelectObserverTab(otUpgrades);
  else
    Result := False;
  end;

  if Result then
    NotifyCommandExecuted(ACommand);
end;

function TReplayHudController.HandleKeyDown(AVirtualKey: Word;
  AModifiers: TReplayKeyMods): Boolean;
var
  Cmd: TReplayHudCommand;
begin
  Cmd := ResolveHotkeyCommand(AVirtualKey, AModifiers);
  if Cmd = rhcNone then
  begin
    Result := False;
    Exit;
  end;
  Result := ExecuteCommand(Cmd);
end;

function TReplayHudController.HandleToolbarClick(
  const ALayout: TReplayToolbarLayout; AX, AY: Single): TReplayToolbarButton;
var
  BarWidth: Single;
  NormX: Single;
begin
  Result := rtbNone;

  if PointInReplayRect(ALayout.TimelineBarRect, AX, AY) then
  begin
    BarWidth := ALayout.TimelineBarRect.Right - ALayout.TimelineBarRect.Left;
    if BarWidth > 0.0001 then
      NormX := (AX - ALayout.TimelineBarRect.Left) / BarWidth
    else
      NormX := 0.0;
    HandleTimelineClick(NormX);
    Result := rtbTimelineBar;
    Exit;
  end;

  if PointInReplayRect(ALayout.PlayPauseRect, AX, AY) then
  begin
    ExecuteCommand(rhcTogglePause);
    Result := rtbPlayPause;
  end
  else if PointInReplayRect(ALayout.SpeedDownRect, AX, AY) then
  begin
    ExecuteCommand(rhcSpeedDown);
    Result := rtbSpeedDown;
  end
  else if PointInReplayRect(ALayout.SpeedUpRect, AX, AY) then
  begin
    ExecuteCommand(rhcSpeedUp);
    Result := rtbSpeedUp;
  end
  else if PointInReplayRect(ALayout.SkipBackRect, AX, AY) then
  begin
    ExecuteCommand(rhcSkipBackSmall);
    Result := rtbSkipBack;
  end
  else if PointInReplayRect(ALayout.SkipForwardRect, AX, AY) then
  begin
    ExecuteCommand(rhcSkipForwardSmall);
    Result := rtbSkipForward;
  end
  else if PointInReplayRect(ALayout.StepBackRect, AX, AY) then
  begin
    ExecuteCommand(rhcStepBackTick);
    Result := rtbStepBack;
  end
  else if PointInReplayRect(ALayout.StepForwardRect, AX, AY) then
  begin
    ExecuteCommand(rhcStepForwardTick);
    Result := rtbStepForward;
  end
  else if PointInReplayRect(ALayout.PrevBookmarkRect, AX, AY) then
  begin
    ExecuteCommand(rhcPrevBookmark);
    Result := rtbPrevBookmark;
  end
  else if PointInReplayRect(ALayout.NextBookmarkRect, AX, AY) then
  begin
    ExecuteCommand(rhcNextBookmark);
    Result := rtbNextBookmark;
  end
  else if PointInReplayRect(ALayout.FogToggleRect, AX, AY) then
  begin
    ExecuteCommand(rhcToggleFogOfWar);
    Result := rtbFogToggle;
  end
  else if PointInReplayRect(ALayout.PovAllRect, AX, AY) then
  begin
    ExecuteCommand(rhcPovObserverAll);
    Result := rtbPovAll;
  end;
end;

{ --- Observer POV, Fog-of-War & Telemetry --- }

procedure TReplayHudController.ClearPlayers;
var
  I: Integer;
begin
  for I := 1 to REPLAY_MAX_PLAYERS do
    FState.Players[I] := MakeEmptyPlayerSnapshot(I);
  FState.PlayerCount := 0;
end;

function TReplayHudController.SetPlayerSnapshot(
  const ASnapshot: TObserverPlayerSnapshot): Boolean;
var
  Slot: Integer;
  I: Integer;
  Count: Integer;
begin
  Slot := ASnapshot.PlayerSlot;
  if (Slot < 1) or (Slot > REPLAY_MAX_PLAYERS) then
  begin
    Result := False;
    Exit;
  end;

  FState.Players[Slot] := ASnapshot;
  FState.Players[Slot].IsActive := True;

  Count := 0;
  for I := 1 to REPLAY_MAX_PLAYERS do
    if FState.Players[I].IsActive then
      Inc(Count);
  FState.PlayerCount := Count;
  Result := True;
end;

function TReplayHudController.GetPlayerSnapshot(ASlot: Integer;
  out ASnapshot: TObserverPlayerSnapshot): Boolean;
begin
  if (ASlot >= 1) and (ASlot <= REPLAY_MAX_PLAYERS) and FState.Players[ASlot].IsActive then
  begin
    ASnapshot := FState.Players[ASlot];
    Result := True;
  end
  else
  begin
    ASnapshot := MakeEmptyPlayerSnapshot(ASlot);
    Result := False;
  end;
end;

function TReplayHudController.GetActivePlayerCount: Integer;
begin
  Result := FState.PlayerCount;
end;

function TReplayHudController.SelectPlayerPov(ASlot: Integer): Boolean;
begin
  if ASlot = 0 then
  begin
    SelectObserverAll;
    Result := True;
    Exit;
  end;

  if (ASlot < 1) or (ASlot > REPLAY_MAX_PLAYERS) then
  begin
    Result := False;
    Exit;
  end;

  { If player snapshots have been populated, reject unoccupied slots }
  if (FState.PlayerCount > 0) and (not FState.Players[ASlot].IsActive) then
  begin
    Result := False;
    Exit;
  end;

  FState.PovMode := rpmPlayerPov;
  FState.SelectedPlayerSlot := ASlot;
  FState.FogMode := rfmSelectedPlayerPov;
  NotifyPovChanged;
  Result := True;
end;

procedure TReplayHudController.SelectObserverAll;
begin
  FState.PovMode := rpmObserverAll;
  FState.SelectedPlayerSlot := 0;
  FState.FogMode := rfmFullMap;
  NotifyPovChanged;
end;

function TReplayHudController.ToggleFogOfWar: TReplayFogMode;
begin
  if FState.PovMode = rpmObserverAll then
  begin
    { In full-map observer view, keep FullMap unless a player is selected }
    FState.FogMode := rfmFullMap;
  end
  else
  begin
    case FState.FogMode of
      rfmFullMap:           FState.FogMode := rfmSelectedPlayerPov;
      rfmSelectedPlayerPov: FState.FogMode := rfmTeamPov;
      rfmTeamPov:           FState.FogMode := rfmFullMap;
    end;
  end;
  NotifyPovChanged;
  Result := FState.FogMode;
end;

procedure TReplayHudController.SetFogMode(AFogMode: TReplayFogMode);
begin
  if (FState.PovMode = rpmObserverAll) and (AFogMode <> rfmFullMap) then
    FState.FogMode := rfmFullMap
  else
    FState.FogMode := AFogMode;
  NotifyPovChanged;
end;

procedure TReplayHudController.SelectObserverTab(ATab: TObserverTab);
begin
  FState.ActiveTab := ATab;
end;

function TReplayHudController.NextObserverTab: TObserverTab;
begin
  if FState.ActiveTab = High(TObserverTab) then
    FState.ActiveTab := Low(TObserverTab)
  else
    FState.ActiveTab := Succ(FState.ActiveTab);
  Result := FState.ActiveTab;
end;

function TReplayHudController.PrevObserverTab: TObserverTab;
begin
  if FState.ActiveTab = Low(TObserverTab) then
    FState.ActiveTab := High(TObserverTab)
  else
    FState.ActiveTab := Pred(FState.ActiveTab);
  Result := FState.ActiveTab;
end;

function TReplayHudController.ToggleHudVisibility: Boolean;
begin
  FState.HudVisible := not FState.HudVisible;
  Result := FState.HudVisible;
end;

function TReplayHudController.ToggleObserverPanelVisibility: Boolean;
begin
  FState.ObserverPanelVisible := not FState.ObserverPanelVisible;
  Result := FState.ObserverPanelVisible;
end;

function TReplayHudController.GetSortedPlayersForTab(
  ATab: TObserverTab): TObserverPlayerArray;
var
  I, J, Count: Integer;
  Key: TObserverPlayerSnapshot;
begin
  Count := 0;
  for I := 1 to REPLAY_MAX_PLAYERS do
    if FState.Players[I].IsActive then
      Inc(Count);

  Result := nil;
  SetLength(Result, Count);
  J := 0;
  for I := 1 to REPLAY_MAX_PLAYERS do
  begin
    if FState.Players[I].IsActive then
    begin
      Result[J] := FState.Players[I];
      Inc(J);
    end;
  end;

  { Stable insertion sort (max 8 players) }
  for I := 1 to Count - 1 do
  begin
    Key := Result[I];
    J := I - 1;
    while (J >= 0) and
          (ComparePlayerForTab(Result[J], Key, ATab, FState.SortDefeatedLast) > 0) do
    begin
      Result[J + 1] := Result[J];
      Dec(J);
    end;
    Result[J + 1] := Key;
  end;
end;

function TReplayHudController.GetObserverHudState: TObserverHudState;
begin
  SyncFromTransport;
  Result := FState;
end;

{ --- HUD Text Formatting --- }

function TReplayHudController.FormatPovLabel: AnsiString;
var
  Slot: Integer;
begin
  if (FState.PovMode = rpmObserverAll) or (FState.SelectedPlayerSlot <= 0) then
  begin
    Result := 'All';
    Exit;
  end;

  Slot := FState.SelectedPlayerSlot;
  if (Slot >= 1) and (Slot <= REPLAY_MAX_PLAYERS) and
     FState.Players[Slot].IsActive and (FState.Players[Slot].PlayerName <> '') then
    Result := 'P' + IntToStr(Slot) + ' ' + FState.Players[Slot].PlayerName
  else
    Result := 'P' + IntToStr(Slot);
end;

function TReplayHudController.FormatFogLabel: AnsiString;
begin
  case FState.FogMode of
    rfmFullMap:           Result := 'Full Map';
    rfmSelectedPlayerPov: Result := 'Player FoW';
    rfmTeamPov:           Result := 'Team FoW';
  else
    Result := 'Full Map';
  end;
end;

function TReplayHudController.FormatTimelineBar(ABarWidth: Integer): AnsiString;
var
  BarChars: AnsiString;
  Ratio: Single;
  CursorPos: Integer;
  I: Integer;
  CurSec: Double;
  TotSec: Double;
  SpeedText: AnsiString;
begin
  SyncFromTransport;
  if ABarWidth < 3 then
    ABarWidth := 3;

  if FState.IsDraggingTimeline then
    Ratio := FState.DragNormX
  else
    Ratio := FState.NormalizedProgress;

  CursorPos := ClampInt(Round(Ratio * ((ABarWidth - 1) * 1.0)), 0, ABarWidth - 1);
  SetLength(BarChars, ABarWidth);
  for I := 0 to ABarWidth - 1 do
  begin
    if I < CursorPos then
      BarChars[I + 1] := '='
    else if I = CursorPos then
      BarChars[I + 1] := '|'
    else
      BarChars[I + 1] := '-';
  end;

  if FState.IsDraggingTimeline then
    CurSec := FState.DragTick / FState.TicksPerSecond
  else
    CurSec := FState.CurrentTick / FState.TicksPerSecond;
  TotSec := FState.TotalTicks / FState.TicksPerSecond;

  SpeedText := FormatReplaySpeed(FState.PlaybackSpeed);
  if FState.IsPaused then
    SpeedText := 'PAUSED ' + SpeedText;

  Result := '[' + BarChars + '] ' +
            FormatReplayTimestamp(CurSec) + ' / ' +
            FormatReplayTimestamp(TotSec) + ' | ' +
            SpeedText + ' | POV: ' + FormatPovLabel;
end;

function TReplayHudController.FormatTimelineBarEx(ABarWidth: Integer;
  AShowBookmarks: Boolean; AShowHover: Boolean): AnsiString;
var
  BarChars: AnsiString;
  Ratio: Single;
  CursorPos: Integer;
  I: Integer;
  Bookmarks: TReplayBookmarkArray;
  BmPos: Integer;
  CurSec: Double;
  TotSec: Double;
  SpeedText: AnsiString;
begin
  SyncFromTransport;
  if ABarWidth < 5 then
    ABarWidth := 5;

  if FState.IsDraggingTimeline then
    Ratio := FState.DragNormX
  else
    Ratio := FState.NormalizedProgress;

  CursorPos := ClampInt(Round(Ratio * ((ABarWidth - 1) * 1.0)), 0, ABarWidth - 1);
  SetLength(BarChars, ABarWidth);
  for I := 0 to ABarWidth - 1 do
  begin
    if I < CursorPos then
      BarChars[I + 1] := '='
    else if I = CursorPos then
      BarChars[I + 1] := '|'
    else
      BarChars[I + 1] := '-';
  end;

  if AShowBookmarks then
  begin
    Bookmarks := BuildMergedSortedBookmarks;
    for I := 0 to Length(Bookmarks) - 1 do
    begin
      BmPos := ClampInt(Round(TickToNormX(Bookmarks[I].Tick) * ((ABarWidth - 1) * 1.0)),
                        0, ABarWidth - 1);
      if BmPos <> CursorPos then
        BarChars[BmPos + 1] := '*';
    end;
  end;

  if FState.IsDraggingTimeline then
    CurSec := FState.DragTick / FState.TicksPerSecond
  else
    CurSec := FState.CurrentTick / FState.TicksPerSecond;
  TotSec := FState.TotalTicks / FState.TicksPerSecond;

  SpeedText := FormatReplaySpeed(FState.PlaybackSpeed);
  if FState.IsPaused then
    SpeedText := 'PAUSED ' + SpeedText;

  Result := '[' + BarChars + '] ' +
            FormatReplayTimestamp(CurSec) + ' / ' +
            FormatReplayTimestamp(TotSec) + ' | ' +
            SpeedText + ' | POV: ' + FormatPovLabel +
            ' (' + FormatFogLabel + ')';

  if FState.SeekInProgress then
    Result := Result + ' [Seeking ' + IntToStr(Round(FState.SeekProgress * 100.0)) + '%]';

  if AShowHover and FState.IsHoveringTimeline then
  begin
    Result := Result + ' [Hover ' + FLastHoverPreview.FormattedTime +
              ' (' + FLastHoverPreview.FormattedDelta + ')';
    if FLastHoverPreview.HasNearbyBookmark then
      Result := Result + ' * ' + FLastHoverPreview.NearbyBookmark.LabelText;
    Result := Result + ']';
  end;
end;

procedure TReplayHudController.FormatObserverPanelLines(ATab: TObserverTab;
  AOutLines: TStrings);
var
  Sorted: TObserverPlayerArray;
  I: Integer;
  P: TObserverPlayerSnapshot;
  Prefix: AnsiString;
  NameCol: AnsiString;
  Line: AnsiString;
  PopStr: AnsiString;
  BuildingsStr: AnsiString;
  KdStr: AnsiString;
begin
  if AOutLines = nil then
    Exit;

  SyncFromTransport;
  AOutLines.Clear;
  Sorted := GetSortedPlayersForTab(ATab);

  AOutLines.Add('=== Observer [' + ObserverTabToName(ATab) + '] | POV: ' +
                FormatPovLabel + ' | FoW: ' + FormatFogLabel + ' ===');

  case ATab of
    otOverview:
      begin
        AOutLines.Add('  Player           Nation       Score       Pop   Peas   Mil  Cent');
        AOutLines.Add('  ----------------------------------------------------------------');
      end;
    otEconomy:
      begin
        AOutLines.Add('  Player            Food    Wood   Stone    Gold    Iron    Coal  Inc/m');
        AOutLines.Add('  ---------------------------------------------------------------------');
      end;
    otArmy:
      begin
        AOutLines.Add('  Player            Mil   Inf   Cav   Art   Nav   Value    K/D');
        AOutLines.Add('  ------------------------------------------------------------');
      end;
    otProduction:
      begin
        AOutLines.Add('  Player           Queue  B/S/A  Trained  Active Queue');
        AOutLines.Add('  -----------------------------------------------------------------');
      end;
    otAPM:
      begin
        AOutLines.Add('  Player            APM   Avg  Peak  EAPM    Cmds');
        AOutLines.Add('  -----------------------------------------------');
      end;
    otUpgrades:
      begin
        AOutLines.Add('  Player           Cent  Done  Prog  GoldInv  Active Research');
        AOutLines.Add('  -----------------------------------------------------------------');
      end;
  end;

  if Length(Sorted) = 0 then
  begin
    AOutLines.Add('  (No active player telemetry)');
    Exit;
  end;

  for I := 0 to Length(Sorted) - 1 do
  begin
    P := Sorted[I];
    if (FState.PovMode = rpmPlayerPov) and (FState.SelectedPlayerSlot = P.PlayerSlot) then
      Prefix := '> '
    else
      Prefix := '  ';

    NameCol := 'P' + IntToStr(P.PlayerSlot) + ' ' + P.PlayerName;
    if P.IsDefeated then
      NameCol := NameCol + ' [X]';

    case ATab of
      otOverview:
        begin
          PopStr := IntToStr(P.Population) + '/' + IntToStr(P.PopCap);
          Line := Prefix +
                  PadRightStr(NameCol, 16) + ' ' +
                  PadRightStr(P.NationName, 11) + ' ' +
                  PadLeftStr(IntToStr(P.TotalScore), 6) + ' ' +
                  PadLeftStr(PopStr, 9) + ' ' +
                  PadLeftStr(IntToStr(P.Peasants), 6) + ' ' +
                  PadLeftStr(IntToStr(P.MilitaryUnits), 5) + ' ' +
                  PadLeftStr(IntToStr(P.Century) + 'c', 5);
        end;
      otEconomy:
        begin
          Line := Prefix +
                  PadRightStr(NameCol, 15) + ' ' +
                  PadLeftStr(FormatCompactInt(P.Food), 6) + ' ' +
                  PadLeftStr(FormatCompactInt(P.Wood), 7) + ' ' +
                  PadLeftStr(FormatCompactInt(P.Stone), 7) + ' ' +
                  PadLeftStr(FormatCompactInt(P.Gold), 7) + ' ' +
                  PadLeftStr(FormatCompactInt(P.Iron), 7) + ' ' +
                  PadLeftStr(FormatCompactInt(P.Coal), 7) + ' ' +
                  PadLeftStr(FormatCompactInt(P.IncomePerMin), 6);
        end;
      otArmy:
        begin
          KdStr := FormatFixedDot(GetPlayerKDRatio(P), 2);
          Line := Prefix +
                  PadRightStr(NameCol, 16) + ' ' +
                  PadLeftStr(IntToStr(P.MilitaryUnits), 4) + ' ' +
                  PadLeftStr(IntToStr(P.InfantryCount), 5) + ' ' +
                  PadLeftStr(IntToStr(P.CavalryCount), 5) + ' ' +
                  PadLeftStr(IntToStr(P.ArtilleryCount), 5) + ' ' +
                  PadLeftStr(IntToStr(P.NavalCount), 5) + ' ' +
                  PadLeftStr(FormatCompactInt(P.ArmyValue), 7) + ' ' +
                  PadLeftStr(KdStr, 6);
        end;
      otProduction:
        begin
          BuildingsStr := IntToStr(P.BarracksCount) + '/' +
                          IntToStr(P.StablesCount) + '/' +
                          IntToStr(P.ArtilleryDepotsCount);
          Line := Prefix +
                  PadRightStr(NameCol, 16) + ' ' +
                  PadLeftStr(IntToStr(P.ActiveQueueCount), 5) + ' ' +
                  PadLeftStr(BuildingsStr, 6) + ' ' +
                  PadLeftStr(IntToStr(P.UnitsTrainedTotal), 8) + '  ' +
                  P.ActiveProductionSummary;
        end;
      otAPM:
        begin
          Line := Prefix +
                  PadRightStr(NameCol, 16) + ' ' +
                  PadLeftStr(IntToStr(P.CurrentAPM), 4) + ' ' +
                  PadLeftStr(IntToStr(P.AverageAPM), 5) + ' ' +
                  PadLeftStr(IntToStr(P.PeakAPM), 5) + ' ' +
                  PadLeftStr(IntToStr(P.EffectiveAPM), 5) + ' ' +
                  PadLeftStr(IntToStr(P.TotalCommands), 7);
        end;
      otUpgrades:
        begin
          Line := Prefix +
                  PadRightStr(NameCol, 16) + ' ' +
                  PadLeftStr(IntToStr(P.Century) + 'c', 4) + ' ' +
                  PadLeftStr(IntToStr(P.UpgradesCompleted), 5) + ' ' +
                  PadLeftStr(IntToStr(P.UpgradesInProgress), 5) + ' ' +
                  PadLeftStr(FormatCompactInt(P.UpgradeInvestmentGold), 8) + '  ' +
                  P.ActiveUpgradeSummary;
        end;
    else
      Line := Prefix + NameCol;
    end;

    AOutLines.Add(Line);
  end;
end;

function TReplayHudController.FormatObserverPanel(ATab: TObserverTab): AnsiString;
var
  Lines: TStringList;
  I: Integer;
begin
  Lines := TStringList.Create;
  try
    FormatObserverPanelLines(ATab, Lines);
    Result := '';
    for I := 0 to Lines.Count - 1 do
    begin
      if I > 0 then
        Result := Result + #13#10;
      Result := Result + Lines[I];
    end;
  finally
    Lines.Free;
  end;
end;

function TReplayHudController.FormatActiveObserverPanel: AnsiString;
begin
  Result := FormatObserverPanel(FState.ActiveTab);
end;

{ ============================================================================
  Built-In Deterministic Self-Test Suite
  ============================================================================ }

type
  TTestCallbackTarget = class(TObject)
  public
    LastBookmarkTick: Int64;
    LastBookmarkLabel: AnsiString;
    BookmarkJumpCount: Integer;
    LastPovMode: TReplayPovMode;
    LastPovSlot: Integer;
    LastFogMode: TReplayFogMode;
    PovChangeCount: Integer;
    LastCmd: TReplayHudCommand;
    CmdCount: Integer;

    { Delegate transport backing fields }
    DelegateTick: Int64;
    DelegateTotal: Int64;
    DelegatePaused: Boolean;
    DelegateSpeed: Double;

    procedure OnBookmark(Sender: TObject; const ABookmark: TReplayBookmark);
    procedure OnPov(Sender: TObject; APovMode: TReplayPovMode;
                    APlayerSlot: Integer; AFogMode: TReplayFogMode);
    procedure OnCmd(Sender: TObject; ACommand: TReplayHudCommand);

    function DelGetCurrentTick: Int64;
    function DelGetTotalTicks: Int64;
    function DelGetTps: Double;
    function DelGetPaused: Boolean;
    procedure DelSetPaused(AValue: Boolean);
    function DelGetSpeed: Double;
    procedure DelSetSpeed(AValue: Double);
    function DelSeek(ATargetTick: Int64): Boolean;
  end;

procedure TTestCallbackTarget.OnBookmark(Sender: TObject; const ABookmark: TReplayBookmark);
begin
  if Sender = nil then
    Exit;
  Inc(BookmarkJumpCount);
  LastBookmarkTick := ABookmark.Tick;
  LastBookmarkLabel := ABookmark.LabelText;
end;

procedure TTestCallbackTarget.OnPov(Sender: TObject; APovMode: TReplayPovMode;
  APlayerSlot: Integer; AFogMode: TReplayFogMode);
begin
  if Sender = nil then
    Exit;
  Inc(PovChangeCount);
  LastPovMode := APovMode;
  LastPovSlot := APlayerSlot;
  LastFogMode := AFogMode;
end;

procedure TTestCallbackTarget.OnCmd(Sender: TObject; ACommand: TReplayHudCommand);
begin
  if Sender = nil then
    Exit;
  Inc(CmdCount);
  LastCmd := ACommand;
end;

function TTestCallbackTarget.DelGetCurrentTick: Int64;
begin
  Result := DelegateTick;
end;

function TTestCallbackTarget.DelGetTotalTicks: Int64;
begin
  Result := DelegateTotal;
end;

function TTestCallbackTarget.DelGetTps: Double;
begin
  Result := 20.0;
end;

function TTestCallbackTarget.DelGetPaused: Boolean;
begin
  Result := DelegatePaused;
end;

procedure TTestCallbackTarget.DelSetPaused(AValue: Boolean);
begin
  DelegatePaused := AValue;
end;

function TTestCallbackTarget.DelGetSpeed: Double;
begin
  Result := DelegateSpeed;
end;

procedure TTestCallbackTarget.DelSetSpeed(AValue: Double);
begin
  DelegateSpeed := AValue;
end;

function TTestCallbackTarget.DelSeek(ATargetTick: Int64): Boolean;
begin
  DelegateTick := ClampInt64(ATargetTick, 0, DelegateTotal);
  Result := True;
end;

function RunReplayHudSelfTest(out AReport: AnsiString): Boolean;
var
  Passed: Integer;
  Failed: Integer;
  FailLog: AnsiString;
  MemObj: TMemoryReplayTransport;
  Transport: IReplayTransport;
  Hud: TReplayHudController;
  Cb: TTestCallbackTarget;
  Preview: TTimelineHoverPreview;
  Bm: TReplayBookmark;
  State: TObserverHudState;
  Snap: TObserverPlayerSnapshot;
  Sorted: TObserverPlayerArray;
  BarStr: AnsiString;
  BarExStr: AnsiString;
  PanelStr: AnsiString;
  Layout: TReplayToolbarLayout;
  DelObj: TReplayDelegateTransport;
  DelTransport: IReplayTransport;
  I: Integer;

  procedure Check(ACondition: Boolean; const AName: AnsiString);
  begin
    if ACondition then
      Inc(Passed)
    else
    begin
      Inc(Failed);
      FailLog := FailLog + '  [FAIL] ' + AName + #13#10;
    end;
  end;

begin
  Passed := 0;
  Failed := 0;
  FailLog := '';

  { 30:00 match at 20 TPS = 36,000 ticks }
  MemObj := TMemoryReplayTransport.Create(36000, 20.0);
  Transport := MemObj;
  Cb := TTestCallbackTarget.Create;
  Hud := TReplayHudController.Create(Transport);
  try
    Hud.OnBookmarkJumped := Cb.OnBookmark;
    Hud.OnPovChanged := Cb.OnPov;
    Hud.OnCommandExecuted := Cb.OnCmd;

    { 1. Initial state & Play/Pause (Space) }
    State := Hud.GetObserverHudState;
    Check((State.CurrentTick = 0) and (State.TotalTicks = 36000) and
          (not State.IsPaused) and (Abs(State.PlaybackSpeed - 1.0) < 0.0001),
          'Initial state: tick 0 / 36000, playing at 1.0x');

    Check(Hud.HandleKeyDown(REPLAY_VK_SPACE, []), 'Space key consumed');
    Check(MemObj.IsPaused and (Hud.LastCommand = rhcTogglePause), 'Space pauses playback');
    Check(Hud.HandleKeyDown(REPLAY_VK_SPACE, []), 'Space key consumed again');
    Check(not MemObj.IsPaused, 'Space resumes playback');

    { 2. Speed presets 0.25x .. 32.0x via + / - / Numpad + / - / Backspace }
    { Step down from 1.0x -> 0.5x -> 0.25x -> clamp 0.25x }
    Check(Hud.HandleKeyDown(REPLAY_VK_OEM_MINUS, []), 'Minus key steps speed down');
    Check(Abs(MemObj.PlaybackSpeed - 0.5) < 0.0001, 'Speed 1.0x -> 0.5x');
    Check(Hud.HandleKeyDown(REPLAY_VK_SUBTRACT, []), 'Numpad minus steps speed down');
    Check(Abs(MemObj.PlaybackSpeed - 0.25) < 0.0001, 'Speed 0.5x -> 0.25x');
    Check(Hud.HandleKeyDown(REPLAY_VK_OEM_MINUS, []), 'Minus at min speed still consumed');
    Check(Abs(MemObj.PlaybackSpeed - 0.25) < 0.0001, 'Speed clamps at 0.25x');

    { Step up across all 8 presets up to 32.0x and clamp }
    for I := 1 to REPLAY_SPEED_PRESET_COUNT - 1 do
    begin
      Check(Hud.HandleKeyDown(REPLAY_VK_OEM_PLUS, []),
            'Plus key steps up to preset #' + IntToStr(I));
      Check(Abs(MemObj.PlaybackSpeed - REPLAY_SPEED_PRESETS[I]) < 0.0001,
            'Speed matches preset ' + FormatReplaySpeed(REPLAY_SPEED_PRESETS[I]));
    end;
    Check(Hud.HandleKeyDown(REPLAY_VK_ADD, []), 'Numpad plus at max speed consumed');
    Check(Abs(MemObj.PlaybackSpeed - 32.0) < 0.0001, 'Speed clamps at 32.0x');
    Check(Hud.HandleKeyDown(REPLAY_VK_0, [rkmCtrl]), 'Ctrl+0 resets speed');
    Check(Abs(MemObj.PlaybackSpeed - 1.0) < 0.0001, 'Ctrl+0 restores 1.0x');

    { 3. Bi-Directional Skip (+/-10s, +/-30s, +/-60s) & Clamping }
    Hud.SeekToTick(10000); { 500s = 08:20 }
    Check(Hud.HandleKeyDown(REPLAY_VK_RIGHT, []), 'Right (+10s)');
    Check(MemObj.CurrentTick = 10200, 'Right jumped +200 ticks (+10s)');
    Check(Hud.HandleKeyDown(REPLAY_VK_LEFT, []), 'Left (-10s)');
    Check(MemObj.CurrentTick = 10000, 'Left rewound -200 ticks (-10s)');

    Check(Hud.HandleKeyDown(REPLAY_VK_RIGHT, [rkmShift]), 'Shift+Right (+30s)');
    Check(MemObj.CurrentTick = 10600, 'Shift+Right jumped +600 ticks (+30s)');
    Check(Hud.HandleKeyDown(REPLAY_VK_LEFT, [rkmShift]), 'Shift+Left (-30s)');
    Check(MemObj.CurrentTick = 10000, 'Shift+Left rewound -600 ticks (-30s)');

    Check(Hud.HandleKeyDown(REPLAY_VK_RIGHT, [rkmCtrl]), 'Ctrl+Right (+60s)');
    Check(MemObj.CurrentTick = 11200, 'Ctrl+Right jumped +1200 ticks (+60s)');
    Check(Hud.HandleKeyDown(REPLAY_VK_LEFT, [rkmCtrl]), 'Ctrl+Left (-60s)');
    Check(MemObj.CurrentTick = 10000, 'Ctrl+Left rewound -1200 ticks (-60s)');

    { Boundary clamping at 0 and TotalTicks }
    Hud.SeekToTick(100);
    Hud.HandleKeyDown(REPLAY_VK_LEFT, [rkmCtrl]);
    Check(MemObj.CurrentTick = 0, 'Skip back clamps cleanly to tick 0');
    Hud.SeekToTick(35900);
    Hud.HandleKeyDown(REPLAY_VK_RIGHT, [rkmCtrl]);
    Check(MemObj.CurrentTick = 36000, 'Skip forward clamps cleanly to TotalTicks');

    { Home / End }
    Hud.HandleKeyDown(REPLAY_VK_HOME, []);
    Check(MemObj.CurrentTick = 0, 'Home jumps to tick 0');
    Hud.HandleKeyDown(REPLAY_VK_END, []);
    Check(MemObj.CurrentTick = 36000, 'End jumps to TotalTicks');

    { 4. Single-Tick Stepping (',' and '.') with Auto-Pause }
    Hud.SetPaused(False);
    Hud.SeekToTick(5000);
    Check(Hud.HandleKeyDown(REPLAY_VK_OEM_PERIOD, []), 'Period steps +1 tick');
    Check((MemObj.CurrentTick = 5001) and MemObj.IsPaused,
          'Period advances +1 tick and auto-pauses');
    Check(Hud.HandleKeyDown(REPLAY_VK_OEM_COMMA, []), 'Comma steps -1 tick');
    Check((MemObj.CurrentTick = 5000) and MemObj.IsPaused,
          'Comma steps -1 tick cleanly');
    Hud.SeekToTick(0);
    Hud.HandleKeyDown(REPLAY_VK_OEM_COMMA, []);
    Check(MemObj.CurrentTick = 0, 'Comma at tick 0 clamps to 0');

    { 5. Timeline Hover, Click & Drag-Seek Clamping }
    Hud.SeekToTick(15080); { 754s = 12:34 }
    Preview := Hud.HandleTimelineHover(0.5);
    Check(Preview.IsValid and (Preview.TargetTick = 18000) and
          (Preview.FormattedTime = '15:00') and (Preview.FormattedDelta = '+02:26'),
          'Hover at 0.5 previews 15:00 (+02:26 from 12:34)');

    { Clamping negative and >1.0 clicks }
    Check(Hud.HandleTimelineClick(-0.25) = 0, 'HandleTimelineClick(-0.25) clamps to 0');
    Check(Hud.HandleTimelineClick(1.75) = 36000, 'HandleTimelineClick(1.75) clamps to 36000');
    Check(Hud.HandleTimelineClick(0.25) = 9000, 'HandleTimelineClick(0.25) seeks to 9000');

    { Drag preview & commit / cancel }
    Hud.LiveScrubWhileDragging := False;
    Preview := Hud.BeginTimelineDrag(0.25);
    Check(Hud.IsDraggingTimeline and (Preview.TargetTick = 9000), 'BeginTimelineDrag starts drag');
    Preview := Hud.UpdateTimelineDrag(0.75);
    Check((Preview.TargetTick = 27000) and (MemObj.CurrentTick = 9000),
          'Drag update previews 27000 without committing mid-drag');
    Check(Hud.EndTimelineDrag(1.20, True) = 36000,
          'EndTimelineDrag(1.20, commit=True) clamps and commits 36000');
    Check(not Hud.IsDraggingTimeline, 'Drag ends cleanly');

    Hud.SeekToTick(12000);
    Hud.LiveScrubWhileDragging := True;
    Hud.BeginTimelineDrag(0.50);
    Check(MemObj.CurrentTick = 18000, 'LiveScrubWhileDragging seeks during drag');
    Hud.CancelTimelineDrag;
    Check((not Hud.IsDraggingTimeline) and (MemObj.CurrentTick = 12000),
          'CancelTimelineDrag restores pre-drag tick');
    Hud.LiveScrubWhileDragging := False;
    Hud.HandleTimelineHoverLeave;
    Check(not Hud.IsHoveringTimeline, 'HoverLeave clears hover state');

    { 6. Bookmarks ('[' / ']', custom 'B', hover snap, callback) }
    { Add transport bookmarks out-of-order to verify deterministic sorting }
    MemObj.AddBookmark(MakeBookmark(24000, rbkBattle, 'Siege of Kiev', 1200.0, 850.0, $03, 95.0));
    MemObj.AddBookmark(MakeBookmark(6000, rbkBattle, 'River Skirmish', 450.0, 300.0, $03, 40.0));
    MemObj.AddBookmark(MakeBookmark(16000, rbkAgeAdvance, '18th Century Reached', 100.0, 100.0, $01, 70.0));

    Hud.SeekToTick(0);
    Check(Hud.GetBookmarkCount = 3, '3 bookmarks visible from transport');
    Check(Hud.HandleKeyDown(REPLAY_VK_OEM_6, []), '"]" jumps to first battle bookmark');
    Check((MemObj.CurrentTick = 6000) and (Cb.LastBookmarkLabel = 'River Skirmish'),
          '"]" landed on sorted bookmark #1 (tick 6000)');
    Check(Hud.HandleKeyDown(REPLAY_VK_OEM_6, []), '"]" jumps to bookmark #2');
    Check((MemObj.CurrentTick = 16000) and (Cb.LastBookmarkLabel = '18th Century Reached'),
          '"]" landed on sorted bookmark #2 (tick 16000)');
    Check(Hud.HandleKeyDown(REPLAY_VK_OEM_6, []), '"]" jumps to bookmark #3');
    Check((MemObj.CurrentTick = 24000) and (Cb.LastBookmarkLabel = 'Siege of Kiev'),
          '"]" landed on sorted bookmark #3 (tick 24000)');
    Check(not Hud.JumpToNextBookmark(Bm), 'No next bookmark after final bookmark (Wrap=False)');

    Check(Hud.HandleKeyDown(REPLAY_VK_OEM_4, []), '"[" rewinds to bookmark #2');
    Check(MemObj.CurrentTick = 16000, '"[" rewound to tick 16000');
    Check(Hud.HandleKeyDown(REPLAY_VK_OEM_4, []), '"[" rewinds to bookmark #1');
    Check(MemObj.CurrentTick = 6000, '"[" rewound to tick 6000');
    Check(not Hud.JumpToPreviousBookmark(Bm), 'No previous bookmark before first bookmark');

    { Hover near bookmark #1 (6000 / 36000 = 0.16667) detects nearby bookmark }
    Preview := Hud.HandleTimelineHover(0.167);
    Check(Preview.HasNearbyBookmark and (Preview.NearbyBookmark.Tick = 6000),
          'Timeline hover detects nearby battle bookmark');

    { Custom bookmark via 'B' }
    Hud.SeekToTick(10000);
    Check(Hud.HandleKeyDown(REPLAY_VK_B, []), 'B key adds custom bookmark');
    Check(Hud.GetBookmarkCount = 4, 'Custom bookmark merged into bookmark list');
    Hud.HandleTimelineHoverLeave;

    { 7. Compact Timeline Bar Format Exact Check }
    Hud.SeekToTick(15080); { 754s = 12:34 / 30:00 }
    Hud.SetPaused(False);
    Hud.SetSpeed(4.0);
    Hud.SelectObserverAll;
    BarStr := Hud.FormatTimelineBar(11);
    Check(BarStr = '[====|------] 12:34 / 30:00 | 4.0x | POV: All',
          'Exact timeline bar format: got "' + BarStr + '"');

    Hud.SetPaused(True);
    BarStr := Hud.FormatTimelineBar(11);
    Check(Pos('PAUSED 4.0x', BarStr) > 0, 'Paused timeline bar shows PAUSED 4.0x');
    Hud.SetPaused(False);

    MemObj.SetSeekState(True, 0.45);
    BarExStr := Hud.FormatTimelineBarEx(24, True, False);
    Check((Pos('*', BarExStr) > 0) and (Pos('[Seeking 45%]', BarExStr) > 0),
          'Extended timeline bar renders bookmark markers and seek progress');
    MemObj.SetSeekState(False, 1.0);

    { 8. Pro RTS Observer Telemetry, POV Selector (F1..F8, F9/0), FoW & Tab Sorting }
    { Populate 4 players with distinct strengths across every observer category }
    Snap := MakeEmptyPlayerSnapshot(1);
    Snap.PlayerName := 'Bohdan';
    Snap.NationName := 'Ukraine';
    Snap.TeamId := 1;
    Snap.TotalScore := 18500;
    Snap.Population := 420;
    Snap.PopCap := 600;
    Snap.Peasants := 160;
    Snap.MilitaryUnits := 260;
    Snap.Food := 12000; Snap.Wood := 8000; Snap.Stone := 4500;
    Snap.Gold := 3200;  Snap.Iron := 2100; Snap.Coal := 1900;
    Snap.IncomePerMin := 4200;
    Snap.InfantryCount := 120; Snap.CavalryCount := 130; Snap.ArtilleryCount := 10;
    Snap.ArmyValue := 22000; Snap.Kills := 540; Snap.Losses := 180;
    Snap.ActiveQueueCount := 14; Snap.BarracksCount := 3; Snap.StablesCount := 4; Snap.ArtilleryDepotsCount := 1;
    Snap.UnitsTrainedTotal := 610;
    Snap.ActiveProductionSummary := 'Serdiuk x8, Sich Cossack x6';
    Snap.CurrentAPM := 145; Snap.AverageAPM := 128; Snap.PeakAPM := 210; Snap.EffectiveAPM := 105; Snap.TotalCommands := 3840;
    Snap.Century := 17; Snap.UpgradesCompleted := 14; Snap.UpgradesInProgress := 1; Snap.UpgradeInvestmentGold := 4800;
    Snap.ActiveUpgradeSummary := '18th Century (40%)';
    Check(Hud.SetPlayerSnapshot(Snap), 'SetPlayerSnapshot P1');

    Snap := MakeEmptyPlayerSnapshot(2);
    Snap.PlayerName := 'Sobieski';
    Snap.NationName := 'Poland';
    Snap.TeamId := 2;
    Snap.TotalScore := 21400; { Highest Overview score }
    Snap.Population := 480;
    Snap.PopCap := 650;
    Snap.Peasants := 150;
    Snap.MilitaryUnits := 330; { Largest Army }
    Snap.Food := 9000; Snap.Wood := 6000; Snap.Stone := 3000;
    Snap.Gold := 5100; Snap.Iron := 3000; Snap.Coal := 2400;
    Snap.IncomePerMin := 3900;
    Snap.InfantryCount := 110; Snap.CavalryCount := 200; Snap.ArtilleryCount := 20;
    Snap.ArmyValue := 31500; Snap.Kills := 720; Snap.Losses := 200;
    Snap.ActiveQueueCount := 9; Snap.BarracksCount := 2; Snap.StablesCount := 5; Snap.ArtilleryDepotsCount := 2;
    Snap.UnitsTrainedTotal := 680;
    Snap.ActiveProductionSummary := 'Winged Hussar x9';
    Snap.CurrentAPM := 192; Snap.AverageAPM := 170; Snap.PeakAPM := 265; Snap.EffectiveAPM := 142; Snap.TotalCommands := 5100; { Highest APM }
    Snap.Century := 18; Snap.UpgradesCompleted := 22; Snap.UpgradesInProgress := 2; Snap.UpgradeInvestmentGold := 9600; { Highest Tech }
    Snap.ActiveUpgradeSummary := 'Hussar Armor IV, Cannon Reload II';
    Check(Hud.SetPlayerSnapshot(Snap), 'SetPlayerSnapshot P2');

    Snap := MakeEmptyPlayerSnapshot(3);
    Snap.PlayerName := 'Gustav';
    Snap.NationName := 'Sweden';
    Snap.TeamId := 1;
    Snap.TotalScore := 19200;
    Snap.Population := 510;
    Snap.PopCap := 700;
    Snap.Peasants := 290;
    Snap.MilitaryUnits := 220;
    Snap.Food := 25000; Snap.Wood := 19000; Snap.Stone := 11000;
    Snap.Gold := 8500;  Snap.Iron := 6200;  Snap.Coal := 5800;
    Snap.IncomePerMin := 6850; { Highest Economy }
    Snap.InfantryCount := 180; Snap.CavalryCount := 25; Snap.ArtilleryCount := 15;
    Snap.ArmyValue := 19000; Snap.Kills := 310; Snap.Losses := 155;
    Snap.ActiveQueueCount := 28; Snap.BarracksCount := 6; Snap.StablesCount := 2; Snap.ArtilleryDepotsCount := 2; { Highest Production }
    Snap.UnitsTrainedTotal := 740;
    Snap.ActiveProductionSummary := 'Pikeman x16, Musketeer x12';
    Snap.CurrentAPM := 118; Snap.AverageAPM := 112; Snap.PeakAPM := 160; Snap.EffectiveAPM := 98; Snap.TotalCommands := 3360;
    Snap.Century := 18; Snap.UpgradesCompleted := 19; Snap.UpgradesInProgress := 1; Snap.UpgradeInvestmentGold := 8100;
    Snap.ActiveUpgradeSummary := 'Musket Firepower V';
    Check(Hud.SetPlayerSnapshot(Snap), 'SetPlayerSnapshot P3');

    Snap := MakeEmptyPlayerSnapshot(4);
    Snap.PlayerName := 'Osman';
    Snap.NationName := 'Turkey';
    Snap.TeamId := 2;
    Snap.IsDefeated := True; { Defeated player -> sorted last }
    Snap.TotalScore := 25000; { Higher score than everyone, but defeated! }
    Snap.IncomePerMin := 9000;
    Snap.MilitaryUnits := 0;
    Snap.CurrentAPM := 240;
    Snap.Century := 18; Snap.UpgradesCompleted := 30;
    Check(Hud.SetPlayerSnapshot(Snap), 'SetPlayerSnapshot P4 (defeated)');

    Check(Hud.GetActivePlayerCount = 4, '4 active player snapshots registered');

    { POV Selection: F1..F8, F9, 0, F }
    Check(Hud.HandleKeyDown(REPLAY_VK_F2, []), 'F2 selects Player 2 POV');
    Check((Hud.PovMode = rpmPlayerPov) and (Hud.SelectedPlayerSlot = 2) and
          (Hud.FogMode = rfmSelectedPlayerPov) and (Hud.FormatPovLabel = 'P2 Sobieski'),
          'F2 switched POV to P2 Sobieski with Player FoW');
    Check(Cb.LastPovSlot = 2, 'OnPovChanged fired for slot 2');

    Check(Hud.HandleKeyDown(REPLAY_VK_F, []), 'F cycles Fog-of-War mode');
    Check(Hud.FogMode = rfmTeamPov, 'Fog cycled Player FoW -> Team FoW');
    Check(Hud.HandleKeyDown(REPLAY_VK_F, []), 'F cycles Fog-of-War again');
    Check(Hud.FogMode = rfmFullMap, 'Fog cycled Team FoW -> Full Map');

    { Unoccupied slot F8 is rejected when players are populated }
    Check(not Hud.SelectPlayerPov(8), 'SelectPlayerPov(8) rejected for unoccupied slot');
    Check(Hud.SelectedPlayerSlot = 2, 'POV stays on P2 after rejected slot');

    Check(Hud.HandleKeyDown(REPLAY_VK_F9, []), 'F9 returns to Full Map Observer');
    Check((Hud.PovMode = rpmObserverAll) and (Hud.SelectedPlayerSlot = 0) and
          (Hud.FogMode = rfmFullMap), 'F9 resets POV to Observer All + Full Map');

    Hud.HandleKeyDown(REPLAY_VK_F1, []);
    Check(Hud.SelectedPlayerSlot = 1, 'F1 selects P1');
    Hud.HandleKeyDown(REPLAY_VK_0, []);
    Check((Hud.PovMode = rpmObserverAll) and (Hud.SelectedPlayerSlot = 0),
          '"0" key returns to Full Map Observer');

    { Verify tab-specific sorting across all 6 observer tabs + defeated last }
    Sorted := Hud.GetSortedPlayersForTab(otOverview);
    Check((Length(Sorted) = 4) and (Sorted[0].PlayerSlot = 2) and
          (Sorted[1].PlayerSlot = 3) and (Sorted[2].PlayerSlot = 1) and
          (Sorted[3].PlayerSlot = 4),
          'otOverview sort order: P2 > P3 > P1 > P4(defeated)');

    Sorted := Hud.GetSortedPlayersForTab(otEconomy);
    Check((Sorted[0].PlayerSlot = 3) and (Sorted[1].PlayerSlot = 1) and
          (Sorted[2].PlayerSlot = 2) and (Sorted[3].PlayerSlot = 4),
          'otEconomy sort order: P3 (6850/m) > P1 (4200/m) > P2 (3900/m) > P4(defeated)');

    Sorted := Hud.GetSortedPlayersForTab(otArmy);
    Check((Sorted[0].PlayerSlot = 2) and (Sorted[1].PlayerSlot = 1) and
          (Sorted[2].PlayerSlot = 3) and (Sorted[3].PlayerSlot = 4),
          'otArmy sort order: P2 (330) > P1 (260) > P3 (220) > P4(defeated)');

    Sorted := Hud.GetSortedPlayersForTab(otProduction);
    Check((Sorted[0].PlayerSlot = 3) and (Sorted[1].PlayerSlot = 1) and
          (Sorted[2].PlayerSlot = 2) and (Sorted[3].PlayerSlot = 4),
          'otProduction sort order: P3 (28) > P1 (14) > P2 (9) > P4(defeated)');

    Sorted := Hud.GetSortedPlayersForTab(otAPM);
    Check((Sorted[0].PlayerSlot = 2) and (Sorted[1].PlayerSlot = 1) and
          (Sorted[2].PlayerSlot = 3) and (Sorted[3].PlayerSlot = 4),
          'otAPM sort order: P2 (192) > P1 (145) > P3 (118) > P4(defeated)');

    Sorted := Hud.GetSortedPlayersForTab(otUpgrades);
    Check((Sorted[0].PlayerSlot = 2) and (Sorted[1].PlayerSlot = 3) and
          (Sorted[2].PlayerSlot = 1) and (Sorted[3].PlayerSlot = 4),
          'otUpgrades sort order: P2 (18c/22) > P3 (18c/19) > P1 (17c/14) > P4(defeated)');

    { Tab switching via Tab / Shift+Tab / 1..6 and HUD visibility toggles }
    Hud.HandleKeyDown(REPLAY_VK_1, []);
    Check(Hud.ActiveTab = otOverview, 'Key 1 -> otOverview');
    Hud.HandleKeyDown(REPLAY_VK_TAB, []);
    Check(Hud.ActiveTab = otEconomy, 'Tab -> otEconomy');
    Hud.HandleKeyDown(REPLAY_VK_TAB, [rkmShift]);
    Check(Hud.ActiveTab = otOverview, 'Shift+Tab -> otOverview');
    Hud.HandleKeyDown(REPLAY_VK_6, []);
    Check(Hud.ActiveTab = otUpgrades, 'Key 6 -> otUpgrades');
    Hud.HandleKeyDown(REPLAY_VK_TAB, []);
    Check(Hud.ActiveTab = otOverview, 'Tab wraps otUpgrades -> otOverview');

    Check(Hud.HandleKeyDown(REPLAY_VK_H, []) and (not Hud.HudVisible), 'H hides HUD');
    Check(Hud.HandleKeyDown(REPLAY_VK_H, []) and Hud.HudVisible, 'H restores HUD');

    { Verify formatted observer panel output on every tab }
    Hud.SelectPlayerPov(2);
    PanelStr := Hud.FormatObserverPanel(otOverview);
    Check((Pos('Observer [Overview]', PanelStr) > 0) and
          (Pos('> P2 Sobieski', PanelStr) > 0) and
          (Pos('P4 Osman [X]', PanelStr) > 0),
          'FormatObserverPanel(otOverview) includes header, POV marker, defeated marker');

    PanelStr := Hud.FormatObserverPanel(otEconomy);
    Check((Pos('Food', PanelStr) > 0) and (Pos('Coal', PanelStr) > 0) and
          (Pos('P3 Gustav', PanelStr) > 0),
          'FormatObserverPanel(otEconomy) renders 6-resource columns');

    PanelStr := Hud.FormatObserverPanel(otArmy);
    Check((Pos('K/D', PanelStr) > 0) and (Pos('3.60', PanelStr) > 0),
          'FormatObserverPanel(otArmy) renders locale-safe K/D ratio');

    PanelStr := Hud.FormatObserverPanel(otProduction);
    Check((Pos('Pikeman x16', PanelStr) > 0) and (Pos('6/2/2', PanelStr) > 0),
          'FormatObserverPanel(otProduction) renders buildings & active queue');

    PanelStr := Hud.FormatObserverPanel(otAPM);
    Check((Pos('EAPM', PanelStr) > 0) and (Pos('192', PanelStr) > 0),
          'FormatObserverPanel(otAPM) renders APM/EAPM metrics');

    PanelStr := Hud.FormatObserverPanel(otUpgrades);
    Check((Pos('Hussar Armor IV', PanelStr) > 0) and (Pos('18c', PanelStr) > 0),
          'FormatObserverPanel(otUpgrades) renders century & active research');

    { 9. Toolbar Layout Hit-Test }
    FillChar(Layout, SizeOf(Layout), 0);
    Layout.PlayPauseRect := MakeReplayRect(10, 100, 50, 130);
    Layout.TimelineBarRect := MakeReplayRect(100, 100, 500, 130);
    Check(Hud.HandleToolbarClick(Layout, 30, 115) = rtbPlayPause,
          'Toolbar click hits Play/Pause button');
    Check(Hud.HandleToolbarClick(Layout, 300, 115) = rtbTimelineBar,
          'Toolbar click hits TimelineBar at midpoint');
    Check(MemObj.CurrentTick = 18000,
          'Toolbar TimelineBar midpoint click seeks to 50% (tick 18000)');

    { 10. TReplayDelegateTransport Bridge Test }
    Cb.DelegateTotal := 12000;
    Cb.DelegateTick := 2000;
    Cb.DelegatePaused := False;
    Cb.DelegateSpeed := 1.0;

    DelObj := TReplayDelegateTransport.Create;
    DelObj.OnGetCurrentTick := Cb.DelGetCurrentTick;
    DelObj.OnGetTotalTicks := Cb.DelGetTotalTicks;
    DelObj.OnGetTicksPerSecond := Cb.DelGetTps;
    DelObj.OnGetIsPaused := Cb.DelGetPaused;
    DelObj.OnSetPaused := Cb.DelSetPaused;
    DelObj.OnGetPlaybackSpeed := Cb.DelGetSpeed;
    DelObj.OnSetPlaybackSpeed := Cb.DelSetSpeed;
    DelObj.OnSeekToTick := Cb.DelSeek;
    DelTransport := DelObj;

    Hud.SetTransport(DelTransport);
    Hud.SpeedUp;
    Hud.SkipBySeconds(10.0);
    Hud.StepSingleTick(-1);
    Check((Abs(Cb.DelegateSpeed - 2.0) < 0.0001) and
          (Cb.DelegateTick = 2199) and Cb.DelegatePaused,
          'TReplayDelegateTransport bridges speed, skip, and fallback step cleanly');

    Hud.SetTransport(nil);
  finally
    Hud.Free;
    Cb.Free;
  end;

  Result := (Failed = 0) and (Passed > 0);
  if Result then
    AReport := 'XReplayHudController Self-Test PASSED (' + IntToStr(Passed) + ' checks).'
  else
    AReport := 'XReplayHudController Self-Test FAILED (' + IntToStr(Passed) +
               ' passed, ' + IntToStr(Failed) + ' failed):' + #13#10 + FailLog;
end;

function RunReplayHudSelfTest: Boolean;
var
  Report: AnsiString;
begin
  Result := RunReplayHudSelfTest(Report);
end;

end.
