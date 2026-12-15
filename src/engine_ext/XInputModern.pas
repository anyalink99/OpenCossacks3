unit XInputModern;

{******************************************************************************
  XInputModern - Modern RTS Input, Remappable Hotkeys & Control-Group Layer
  =========================================================================
  Designed for Cossacks 3 (Act 2 engine modernization).
  Compiles cleanly with 0 errors and 0 warnings under BOTH:
    - Free Pascal 3.2.2 (x86_64-win64, -Mdelphi)
    - Borland Delphi 7.1 (DCC32.EXE, Win32)

  Zero VCL / LCL / OpenGL dependencies (Windows, SysUtils, Classes, IniFiles).

  Subsystems:
    1. Remappable Hotkey Registry (THotkeyMap)
       - Modifier chords (Ctrl / Shift / Alt + VK code) with Primary & Secondary slots
       - Context-aware & global conflict detection and resolution
       - Built-in Classic (Cossacks 3) and Modern QWER Grid presets
       - [Hotkeys] INI loader & saver (TCustomIniFile and file-path helpers)
    2. Modern RTS Control-Group Manager (TControlGroupManager)
       - StarCraft II / AoE4-style operations across groups 0..9:
           * Assign      (Ctrl+N)
           * Add         (Shift+N)
           * StealAssign (Alt+N       - removes units from all other groups)
           * StealAdd    (Alt+Shift+N - steals units and appends to target group)
           * Select      (N) with configurable DoubleTapWindowMs center-camera
       - Dead-unit pruning & group membership bitmask queries
    3. Smart Selection Filter Helpers & Idle Worker Cycler
       - Military vs Economic partitioning, idle worker cycling (TIdleWorkerCycler),
         idle/on-screen military filters, TypeId filtering, subgroup Tab cycling,
         and modern box-select combat prioritization
    4. Camera Bookmark Manager (TCameraBookmarkManager) for F1..F8 / Ctrl+F1..F8
    5. Built-in deterministic self-test suite (RunModernInputSelfTest)
******************************************************************************}

{$IFDEF FPC}
  {$MODE DELPHI}
  {$H+}
{$ELSE}
  {$H+}
{$ENDIF}

interface

uses
  Windows, SysUtils, Classes, IniFiles;

const
  MODERN_INPUT_INI_SECTION          = 'Hotkeys';
  MODERN_INPUT_DEFAULT_DOUBLETAP_MS = 350;
  MODERN_INPUT_MIN_DOUBLETAP_MS     = 50;
  MODERN_INPUT_MAX_DOUBLETAP_MS     = 2000;

  CONTROL_GROUP_MIN   = 0;
  CONTROL_GROUP_MAX   = 9;
  CONTROL_GROUP_COUNT = 10;

  CAMERA_BOOKMARK_COUNT = 8;

  // Cross-compiler Virtual-Key constants (Delphi 7 Windows.pas omits VK_OEM_*)
  INPUT_VK_NONE       = $00;
  INPUT_VK_0          = $30;
  INPUT_VK_1          = $31;
  INPUT_VK_2          = $32;
  INPUT_VK_3          = $33;
  INPUT_VK_4          = $34;
  INPUT_VK_5          = $35;
  INPUT_VK_6          = $36;
  INPUT_VK_7          = $37;
  INPUT_VK_8          = $38;
  INPUT_VK_9          = $39;

  INPUT_VK_A          = $41;
  INPUT_VK_B          = $42;
  INPUT_VK_C          = $43;
  INPUT_VK_D          = $44;
  INPUT_VK_E          = $45;
  INPUT_VK_F          = $46;
  INPUT_VK_G          = $47;
  INPUT_VK_H          = $48;
  INPUT_VK_I          = $49;
  INPUT_VK_J          = $4A;
  INPUT_VK_K          = $4B;
  INPUT_VK_L          = $4C;
  INPUT_VK_M          = $4D;
  INPUT_VK_N          = $4E;
  INPUT_VK_O          = $4F;
  INPUT_VK_P          = $50;
  INPUT_VK_Q          = $51;
  INPUT_VK_R          = $52;
  INPUT_VK_S          = $53;
  INPUT_VK_T          = $54;
  INPUT_VK_U          = $55;
  INPUT_VK_V          = $56;
  INPUT_VK_W          = $57;
  INPUT_VK_X          = $58;
  INPUT_VK_Y          = $59;
  INPUT_VK_Z          = $5A;

  INPUT_VK_OEM_1      = $BA; // ';:'
  INPUT_VK_OEM_PLUS   = $BB; // '=+'
  INPUT_VK_OEM_COMMA  = $BC; // ',<'
  INPUT_VK_OEM_MINUS  = $BD; // '-_'
  INPUT_VK_OEM_PERIOD = $BE; // '.>'
  INPUT_VK_OEM_2      = $BF; // '/?'
  INPUT_VK_OEM_3      = $C0; // '`~'
  INPUT_VK_OEM_4      = $DB; // '[{'
  INPUT_VK_OEM_5      = $DC; // '\|'
  INPUT_VK_OEM_6      = $DD; // ']}'
  INPUT_VK_OEM_7      = $DE; // '''"'

type
  TInputUnitId = Cardinal;
  TUnitIdArray = array of TInputUnitId;
  TTypeIdArray = array of Integer;

  { --------------------------------------------------------------------------
    1. Hotkey Types
    -------------------------------------------------------------------------- }
  THotkeyModifier = (hmCtrl, hmShift, hmAlt);
  THotkeyModifiers = set of THotkeyModifier;

  THotkeyChord = record
    VirtualKey: Word;
    Modifiers: THotkeyModifiers;
  end;

  THotkeyPreset = (
    hpClassic,
    hpModernGrid,
    hpCustom
  );

  THotkeyContext = (
    hcGlobal,
    hcUnitCommand,
    hcBuildMenu
  );

  THotkeySlot = (
    hsPrimary,
    hsSecondary
  );

  THotkeyAction = (
    haNone,
    // Selection & Economy (hcGlobal)
    haIdlePeasant,
    haSelectAllIdlePeasants,
    haSelectAllMilitary,
    haSelectIdleMilitary,
    haSelectScreenMilitary,
    haSelectTownHall,
    haSelectAllBarracks,
    haCycleSubgroupNext,
    haCycleSubgroupPrev,
    // Unit Commands (hcUnitCommand)
    haAttackMove,
    haStop,
    haHoldPosition,
    haPatrol,
    haGuard,
    haStandGround,
    haOpenBuildMenu,
    haDeleteUnit,
    // 3x4 Build Grid (hcBuildMenu)
    haBuildGridRow1Col1,
    haBuildGridRow1Col2,
    haBuildGridRow1Col3,
    haBuildGridRow1Col4,
    haBuildGridRow2Col1,
    haBuildGridRow2Col2,
    haBuildGridRow2Col3,
    haBuildGridRow2Col4,
    haBuildGridRow3Col1,
    haBuildGridRow3Col2,
    haBuildGridRow3Col3,
    haBuildGridRow3Col4,
    haBuildCancel,
    // Camera & Bookmarks (hcGlobal)
    haCameraCenterSelection,
    haCameraReset,
    haCameraCycleBase,
    haCameraBookmarkRecall1,
    haCameraBookmarkRecall2,
    haCameraBookmarkRecall3,
    haCameraBookmarkRecall4,
    haCameraBookmarkRecall5,
    haCameraBookmarkRecall6,
    haCameraBookmarkRecall7,
    haCameraBookmarkRecall8,
    haCameraBookmarkSave1,
    haCameraBookmarkSave2,
    haCameraBookmarkSave3,
    haCameraBookmarkSave4,
    haCameraBookmarkSave5,
    haCameraBookmarkSave6,
    haCameraBookmarkSave7,
    haCameraBookmarkSave8
  );

  THotkeyBinding = record
    Action: THotkeyAction;
    Primary: THotkeyChord;
    Secondary: THotkeyChord;
  end;

  THotkeyConflict = record
    ActionA: THotkeyAction;
    SlotA: THotkeySlot;
    ActionB: THotkeyAction;
    SlotB: THotkeySlot;
    Chord: THotkeyChord;
  end;

  THotkeyConflictArray = array of THotkeyConflict;

  THotkeyMap = class(TObject)
  private
    FBindings: array[THotkeyAction] of THotkeyBinding;
    FPreset: THotkeyPreset;
    FDoubleTapWindowMs: Cardinal;
    procedure SetDoubleTapWindowMs(AValue: Cardinal);
    procedure SetSlotInternal(Action: THotkeyAction; ASlot: THotkeySlot;
      const AChord: THotkeyChord);
    function GetSlotInternal(Action: THotkeyAction; ASlot: THotkeySlot): THotkeyChord;
    procedure ApplyClassicPreset;
    procedure ApplyModernGridPreset;
  public
    constructor Create(APreset: THotkeyPreset = hpClassic);
    procedure Clear;
    procedure ApplyPreset(APreset: THotkeyPreset);
    procedure Assign(ASource: THotkeyMap);

    function Bind(Action: THotkeyAction; const AChord: THotkeyChord;
      AllowConflict: Boolean = True): Boolean;
    function BindSecondary(Action: THotkeyAction; const AChord: THotkeyChord;
      AllowConflict: Boolean = True): Boolean;
    function BindKey(Action: THotkeyAction; AVirtualKey: Word;
      AModifiers: THotkeyModifiers = []; AllowConflict: Boolean = True): Boolean;
    procedure Unbind(Action: THotkeyAction; ASlot: THotkeySlot = hsPrimary);
    procedure UnbindAll(Action: THotkeyAction);

    function GetChord(Action: THotkeyAction;
      ASlot: THotkeySlot = hsPrimary): THotkeyChord;
    function GetBinding(Action: THotkeyAction): THotkeyBinding;

    function MatchChord(const AChord: THotkeyChord;
      AActiveContext: THotkeyContext = hcGlobal): THotkeyAction;
    function MatchKey(AVirtualKey: Word; AModifiers: THotkeyModifiers;
      AActiveContext: THotkeyContext = hcGlobal): THotkeyAction;
    function MatchChordAnyContext(const AChord: THotkeyChord): THotkeyAction;

    function FindConflictingAction(Action: THotkeyAction; const AChord: THotkeyChord;
      out ConflictAction: THotkeyAction; out ConflictSlot: THotkeySlot;
      IgnoreContext: Boolean = False): Boolean;
    function FindConflicts(IgnoreContext: Boolean = False): THotkeyConflictArray;
    function HasConflicts(IgnoreContext: Boolean = False): Boolean;
    function ResolveConflictsByUnbinding(KeepAction: THotkeyAction;
      const AChord: THotkeyChord; IgnoreContext: Boolean = False): Integer;

    function LoadFromIni(AIni: TCustomIniFile;
      const ASection: AnsiString = MODERN_INPUT_INI_SECTION): Boolean;
    procedure SaveToIni(AIni: TCustomIniFile;
      const ASection: AnsiString = MODERN_INPUT_INI_SECTION;
      SaveSecondary: Boolean = True);
    function LoadFromFile(const AFileName: AnsiString;
      const ASection: AnsiString = MODERN_INPUT_INI_SECTION): Boolean;
    procedure SaveToFile(const AFileName: AnsiString;
      const ASection: AnsiString = MODERN_INPUT_INI_SECTION;
      SaveSecondary: Boolean = True);

    property Preset: THotkeyPreset read FPreset;
    property DoubleTapWindowMs: Cardinal read FDoubleTapWindowMs write SetDoubleTapWindowMs;
  end;

  { --------------------------------------------------------------------------
    2. Control-Group Types
    -------------------------------------------------------------------------- }
  TControlGroupOp = (
    cgoNone,
    cgoSelect,
    cgoAssign,
    cgoAdd,
    cgoStealAssign,
    cgoStealAdd
  );

  TControlGroupSelectResult = record
    GroupIndex: Integer;
    Operation: TControlGroupOp;
    Units: TUnitIdArray;
    IsDoubleTap: Boolean;
    ShouldCenterCamera: Boolean;
  end;

  TControlGroupManager = class(TObject)
  private
    FGroups: array[CONTROL_GROUP_MIN..CONTROL_GROUP_MAX] of TUnitIdArray;
    FDoubleTapWindowMs: Cardinal;
    FLastSelectedGroup: Integer;
    FLastSelectTimestampMs: Int64;
    procedure SetDoubleTapWindowMs(AValue: Cardinal);
    class function IsValidGroupIndex(AGroupIndex: Integer): Boolean;
    class function IndexOfUnitRange(const AList: TUnitIdArray; ACount: Integer;
      AUnitId: TInputUnitId): Integer;
    class function IndexOfUnit(const AList: TUnitIdArray; AUnitId: TInputUnitId): Integer;
    class function DeduplicateUnits(const AUnits: TUnitIdArray): TUnitIdArray;
    procedure RemoveUnitsFromGroupInternal(AGroupIndex: Integer;
      const AUnitsToRemove: TUnitIdArray);
    procedure RemoveUnitsFromOtherGroups(AExcludeGroupIndex: Integer;
      const AUnitsToRemove: TUnitIdArray);
  public
    constructor Create(ADoubleTapWindowMs: Cardinal = MODERN_INPUT_DEFAULT_DOUBLETAP_MS);
    procedure ClearGroup(AGroupIndex: Integer);
    procedure ClearAll;
    procedure ResetDoubleTapState;

    // Modern SC2 / AoE4 control-group operations
    procedure Assign(AGroupIndex: Integer; const AUnits: TUnitIdArray);
    procedure Add(AGroupIndex: Integer; const AUnits: TUnitIdArray);
    procedure StealAssign(AGroupIndex: Integer; const AUnits: TUnitIdArray);
    procedure StealAdd(AGroupIndex: Integer; const AUnits: TUnitIdArray);

    function Select(AGroupIndex: Integer; ANowMs: Int64;
      out AShouldCenterCamera: Boolean): TUnitIdArray; overload;
    function Select(AGroupIndex: Integer;
      ANowMs: Int64): TControlGroupSelectResult; overload;

    function ApplyOperation(AGroupIndex: Integer; AOp: TControlGroupOp;
      const ACurrentSelection: TUnitIdArray;
      ANowMs: Int64): TControlGroupSelectResult;

    // Unit lifecycle & query helpers
    procedure RemoveUnitFromAllGroups(AUnitId: TInputUnitId);
    procedure RemoveUnitsFromAllGroups(const AUnitIds: TUnitIdArray);
    function PruneMissingUnits(const AAliveUnitIds: TUnitIdArray): Integer;

    function GetGroupUnits(AGroupIndex: Integer): TUnitIdArray;
    function GetGroupCount(AGroupIndex: Integer): Integer;
    function ContainsUnit(AGroupIndex: Integer; AUnitId: TInputUnitId): Boolean;
    function GetUnitGroupMask(AUnitId: TInputUnitId): Word;

    property DoubleTapWindowMs: Cardinal read FDoubleTapWindowMs write SetDoubleTapWindowMs;
    property LastSelectedGroup: Integer read FLastSelectedGroup;
  end;

  { --------------------------------------------------------------------------
    3. Smart Selection Filter Types
    -------------------------------------------------------------------------- }
  TUnitRole = (
    urUnknown,
    urEconomic,
    urMilitary,
    urBuilding,
    urNaval,
    urSupport
  );

  TUnitSelectionFlag = (
    usfAlive,
    usfIdle,
    usfInFormation,
    usfOnScreen,
    usfSelected,
    usfArtillery,
    usfCavalry
  );

  TUnitSelectionFlags = set of TUnitSelectionFlag;

  TSelectableUnitInfo = record
    UnitId: TInputUnitId;
    TypeId: Integer;
    Role: TUnitRole;
    Flags: TUnitSelectionFlags;
    PosX: Single;
    PosZ: Single;
    Priority: Integer;
  end;

  TSelectableUnitArray = array of TSelectableUnitInfo;

  TSelectionFilterMode = (
    sfmAll,
    sfmMilitaryOnly,
    sfmEconomicOnly,
    sfmIdleWorkers,
    sfmIdleMilitary,
    sfmOnScreenMilitary,
    sfmByTypeId,
    sfmExcludeBuildings,
    sfmSmartCombatPriority
  );

  TIdleWorkerCycler = class(TObject)
  private
    FLastUnitId: TInputUnitId;
    FHasLast: Boolean;
  public
    constructor Create;
    procedure Reset;
    function NextIdleWorker(const AUnits: TSelectableUnitArray;
      out ASelectedUnit: TSelectableUnitInfo): Boolean;
    property HasLast: Boolean read FHasLast;
    property LastUnitId: TInputUnitId read FLastUnitId;
  end;

  { --------------------------------------------------------------------------
    4. Camera Bookmarks Helper
    -------------------------------------------------------------------------- }
  TCameraBookmarkSlot = record
    Defined: Boolean;
    TargetX: Double;
    TargetY: Double;
    TargetZ: Double;
    Height: Double;
    YawDeg: Double;
  end;

  TCameraBookmarkManager = class(TObject)
  private
    FSlots: array[1..CAMERA_BOOKMARK_COUNT] of TCameraBookmarkSlot;
  public
    constructor Create;
    procedure ClearAll;
    function ClearSlot(ASlotIndex: Integer): Boolean;
    function SaveBookmark(ASlotIndex: Integer; ATargetX, ATargetY, ATargetZ: Double;
      AHeight: Double = 0.0; AYawDeg: Double = 0.0): Boolean;
    function RecallBookmark(ASlotIndex: Integer;
      out ABookmark: TCameraBookmarkSlot): Boolean;
    function IsDefined(ASlotIndex: Integer): Boolean;
  end;

{ Hotkey chord & key-name utilities }
function EmptyChord: THotkeyChord;
function MakeChord(AVirtualKey: Word;
  AModifiers: THotkeyModifiers = []): THotkeyChord;
function IsChordEmpty(const AChord: THotkeyChord): Boolean;
function ChordsEqual(const A, B: THotkeyChord): Boolean;
function GetCurrentWin32Modifiers: THotkeyModifiers;

function VirtualKeyToName(AVirtualKey: Word): AnsiString;
function TryNameToVirtualKey(const AName: AnsiString;
  out AVirtualKey: Word): Boolean;
function ChordToString(const AChord: THotkeyChord): AnsiString;
function TryParseChord(const AText: AnsiString;
  out AChord: THotkeyChord): Boolean;

function HotkeyActionToIniKey(Action: THotkeyAction): AnsiString;
function TryIniKeyToHotkeyAction(const AKey: AnsiString;
  out Action: THotkeyAction): Boolean;
function GetHotkeyActionContext(Action: THotkeyAction): THotkeyContext;
function HotkeyContextsOverlap(ContextA, ContextB: THotkeyContext): Boolean;
function HotkeyPresetToStr(Preset: THotkeyPreset): AnsiString;
function TryStrToHotkeyPreset(const S: AnsiString;
  out Preset: THotkeyPreset): Boolean;

function IsCameraBookmarkRecallAction(Action: THotkeyAction;
  out ASlotIndex: Integer): Boolean;
function IsCameraBookmarkSaveAction(Action: THotkeyAction;
  out ASlotIndex: Integer): Boolean;

{ Control-group keystroke decoding }
function DecodeControlGroupKey(AVirtualKey: Word; AModifiers: THotkeyModifiers;
  out AGroupIndex: Integer; out AOp: TControlGroupOp): Boolean;

{ Smart selection filter helpers }
function MakeSelectableUnit(AUnitId: TInputUnitId; ATypeId: Integer;
  ARole: TUnitRole; AFlags: TUnitSelectionFlags;
  APosX: Single = 0.0; APosZ: Single = 0.0;
  APriority: Integer = 0): TSelectableUnitInfo;
function ExtractUnitIds(const AUnits: TSelectableUnitArray): TUnitIdArray;
function FilterMilitaryUnits(const AUnits: TSelectableUnitArray;
  AAliveOnly: Boolean = True): TSelectableUnitArray;
function FilterEconomicUnits(const AUnits: TSelectableUnitArray;
  AAliveOnly: Boolean = True): TSelectableUnitArray;
function FilterIdleWorkers(const AUnits: TSelectableUnitArray): TSelectableUnitArray;
function FilterIdleMilitary(const AUnits: TSelectableUnitArray): TSelectableUnitArray;
function FilterOnScreenMilitary(const AUnits: TSelectableUnitArray): TSelectableUnitArray;
function FilterUnitsByTypeId(const AUnits: TSelectableUnitArray;
  ATypeId: Integer; AAliveOnly: Boolean = True): TSelectableUnitArray;
function FilterUnitsByTypeIds(const AUnits: TSelectableUnitArray;
  const ATypeIds: array of Integer; AAliveOnly: Boolean = True): TSelectableUnitArray;
procedure PartitionMilitaryAndEconomic(const AUnits: TSelectableUnitArray;
  out AMilitary, AEconomic: TSelectableUnitArray; AAliveOnly: Boolean = True);
function SmartPrioritizeCombatSelection(
  const AUnits: TSelectableUnitArray): TSelectableUnitArray;
function SmartFilterSelection(const AUnits: TSelectableUnitArray;
  AMode: TSelectionFilterMode; ATypeId: Integer = -1): TSelectableUnitArray;
function CollectDistinctTypeIds(const AUnits: TSelectableUnitArray): TTypeIdArray;
function CycleSubgroupTypeId(const AUnits: TSelectableUnitArray;
  ACurrentTypeId: Integer; AForward: Boolean = True): Integer;

{ Self-test suite }
function RunModernInputSelfTest(out AReport: AnsiString): Boolean; overload;
function RunModernInputSelfTest: Boolean; overload;

implementation

type
  TActionMeta = record
    IniKey: AnsiString;
    Context: THotkeyContext;
  end;

  TVkNameEntry = record
    Code: Word;
    Name: AnsiString;
  end;

const
  ACTION_META: array[THotkeyAction] of TActionMeta = (
    (IniKey: 'None';                  Context: hcGlobal),      // haNone
    // Selection & Economy (hcGlobal)
    (IniKey: 'IdlePeasant';           Context: hcGlobal),      // haIdlePeasant
    (IniKey: 'SelectAllIdlePeasants'; Context: hcGlobal),      // haSelectAllIdlePeasants
    (IniKey: 'SelectAllMilitary';     Context: hcGlobal),      // haSelectAllMilitary
    (IniKey: 'SelectIdleMilitary';    Context: hcGlobal),      // haSelectIdleMilitary
    (IniKey: 'SelectScreenMilitary';  Context: hcGlobal),      // haSelectScreenMilitary
    (IniKey: 'SelectTownHall';        Context: hcGlobal),      // haSelectTownHall
    (IniKey: 'SelectAllBarracks';     Context: hcGlobal),      // haSelectAllBarracks
    (IniKey: 'CycleSubgroupNext';     Context: hcGlobal),      // haCycleSubgroupNext
    (IniKey: 'CycleSubgroupPrev';     Context: hcGlobal),      // haCycleSubgroupPrev
    // Unit Commands (hcUnitCommand)
    (IniKey: 'AttackMove';            Context: hcUnitCommand), // haAttackMove
    (IniKey: 'Stop';                  Context: hcUnitCommand), // haStop
    (IniKey: 'HoldPosition';          Context: hcUnitCommand), // haHoldPosition
    (IniKey: 'Patrol';                Context: hcUnitCommand), // haPatrol
    (IniKey: 'Guard';                 Context: hcUnitCommand), // haGuard
    (IniKey: 'StandGround';           Context: hcUnitCommand), // haStandGround
    (IniKey: 'OpenBuildMenu';         Context: hcUnitCommand), // haOpenBuildMenu
    (IniKey: 'DeleteUnit';            Context: hcUnitCommand), // haDeleteUnit
    // Build Grid (hcBuildMenu)
    (IniKey: 'BuildGridRow1Col1';     Context: hcBuildMenu),   // haBuildGridRow1Col1
    (IniKey: 'BuildGridRow1Col2';     Context: hcBuildMenu),   // haBuildGridRow1Col2
    (IniKey: 'BuildGridRow1Col3';     Context: hcBuildMenu),   // haBuildGridRow1Col3
    (IniKey: 'BuildGridRow1Col4';     Context: hcBuildMenu),   // haBuildGridRow1Col4
    (IniKey: 'BuildGridRow2Col1';     Context: hcBuildMenu),   // haBuildGridRow2Col1
    (IniKey: 'BuildGridRow2Col2';     Context: hcBuildMenu),   // haBuildGridRow2Col2
    (IniKey: 'BuildGridRow2Col3';     Context: hcBuildMenu),   // haBuildGridRow2Col3
    (IniKey: 'BuildGridRow2Col4';     Context: hcBuildMenu),   // haBuildGridRow2Col4
    (IniKey: 'BuildGridRow3Col1';     Context: hcBuildMenu),   // haBuildGridRow3Col1
    (IniKey: 'BuildGridRow3Col2';     Context: hcBuildMenu),   // haBuildGridRow3Col2
    (IniKey: 'BuildGridRow3Col3';     Context: hcBuildMenu),   // haBuildGridRow3Col3
    (IniKey: 'BuildGridRow3Col4';     Context: hcBuildMenu),   // haBuildGridRow3Col4
    (IniKey: 'BuildCancel';           Context: hcBuildMenu),   // haBuildCancel
    // Camera & Bookmarks (hcGlobal)
    (IniKey: 'CameraCenterSelection'; Context: hcGlobal),      // haCameraCenterSelection
    (IniKey: 'CameraReset';           Context: hcGlobal),      // haCameraReset
    (IniKey: 'CameraCycleBase';       Context: hcGlobal),      // haCameraCycleBase
    (IniKey: 'CameraBookmarkRecall1'; Context: hcGlobal),      // haCameraBookmarkRecall1
    (IniKey: 'CameraBookmarkRecall2'; Context: hcGlobal),      // haCameraBookmarkRecall2
    (IniKey: 'CameraBookmarkRecall3'; Context: hcGlobal),      // haCameraBookmarkRecall3
    (IniKey: 'CameraBookmarkRecall4'; Context: hcGlobal),      // haCameraBookmarkRecall4
    (IniKey: 'CameraBookmarkRecall5'; Context: hcGlobal),      // haCameraBookmarkRecall5
    (IniKey: 'CameraBookmarkRecall6'; Context: hcGlobal),      // haCameraBookmarkRecall6
    (IniKey: 'CameraBookmarkRecall7'; Context: hcGlobal),      // haCameraBookmarkRecall7
    (IniKey: 'CameraBookmarkRecall8'; Context: hcGlobal),      // haCameraBookmarkRecall8
    (IniKey: 'CameraBookmarkSave1';   Context: hcGlobal),      // haCameraBookmarkSave1
    (IniKey: 'CameraBookmarkSave2';   Context: hcGlobal),      // haCameraBookmarkSave2
    (IniKey: 'CameraBookmarkSave3';   Context: hcGlobal),      // haCameraBookmarkSave3
    (IniKey: 'CameraBookmarkSave4';   Context: hcGlobal),      // haCameraBookmarkSave4
    (IniKey: 'CameraBookmarkSave5';   Context: hcGlobal),      // haCameraBookmarkSave5
    (IniKey: 'CameraBookmarkSave6';   Context: hcGlobal),      // haCameraBookmarkSave6
    (IniKey: 'CameraBookmarkSave7';   Context: hcGlobal),      // haCameraBookmarkSave7
    (IniKey: 'CameraBookmarkSave8';   Context: hcGlobal)       // haCameraBookmarkSave8
  );

  VK_NAMED_KEYS: array[0..45] of TVkNameEntry = (
    (Code: VK_BACK;             Name: 'Backspace'),
    (Code: VK_TAB;              Name: 'Tab'),
    (Code: VK_RETURN;           Name: 'Enter'),
    (Code: VK_PAUSE;            Name: 'Pause'),
    (Code: VK_CAPITAL;          Name: 'CapsLock'),
    (Code: VK_ESCAPE;           Name: 'Esc'),
    (Code: VK_SPACE;            Name: 'Space'),
    (Code: VK_PRIOR;            Name: 'PageUp'),
    (Code: VK_NEXT;             Name: 'PageDown'),
    (Code: VK_END;              Name: 'End'),
    (Code: VK_HOME;             Name: 'Home'),
    (Code: VK_LEFT;             Name: 'Left'),
    (Code: VK_UP;               Name: 'Up'),
    (Code: VK_RIGHT;            Name: 'Right'),
    (Code: VK_DOWN;             Name: 'Down'),
    (Code: VK_INSERT;           Name: 'Insert'),
    (Code: VK_DELETE;           Name: 'Delete'),
    (Code: VK_NUMPAD0;          Name: 'Numpad0'),
    (Code: VK_NUMPAD1;          Name: 'Numpad1'),
    (Code: VK_NUMPAD2;          Name: 'Numpad2'),
    (Code: VK_NUMPAD3;          Name: 'Numpad3'),
    (Code: VK_NUMPAD4;          Name: 'Numpad4'),
    (Code: VK_NUMPAD5;          Name: 'Numpad5'),
    (Code: VK_NUMPAD6;          Name: 'Numpad6'),
    (Code: VK_NUMPAD7;          Name: 'Numpad7'),
    (Code: VK_NUMPAD8;          Name: 'Numpad8'),
    (Code: VK_NUMPAD9;          Name: 'Numpad9'),
    (Code: VK_MULTIPLY;         Name: 'NumpadMul'),
    (Code: VK_ADD;              Name: 'NumpadAdd'),
    (Code: VK_SUBTRACT;         Name: 'NumpadSub'),
    (Code: VK_DECIMAL;          Name: 'NumpadDec'),
    (Code: VK_DIVIDE;           Name: 'NumpadDiv'),
    (Code: VK_NUMLOCK;          Name: 'NumLock'),
    (Code: VK_SCROLL;           Name: 'ScrollLock'),
    (Code: INPUT_VK_OEM_1;      Name: 'Semicolon'),
    (Code: INPUT_VK_OEM_PLUS;   Name: 'Equals'),
    (Code: INPUT_VK_OEM_COMMA;  Name: 'Comma'),
    (Code: INPUT_VK_OEM_MINUS;  Name: 'Minus'),
    (Code: INPUT_VK_OEM_PERIOD; Name: 'Period'),
    (Code: INPUT_VK_OEM_2;      Name: 'Slash'),
    (Code: INPUT_VK_OEM_3;      Name: 'Grave'),
    (Code: INPUT_VK_OEM_4;      Name: 'LBracket'),
    (Code: INPUT_VK_OEM_5;      Name: 'Backslash'),
    (Code: INPUT_VK_OEM_6;      Name: 'RBracket'),
    (Code: INPUT_VK_OEM_7;      Name: 'Apostrophe'),
    (Code: VK_SNAPSHOT;         Name: 'PrintScreen')
  );

{ ============================================================================
  Internal Helpers
  ============================================================================ }

function ClampDoubleTapMs(AValue: Cardinal): Cardinal;
begin
  if AValue < MODERN_INPUT_MIN_DOUBLETAP_MS then
    Result := MODERN_INPUT_MIN_DOUBLETAP_MS
  else if AValue > MODERN_INPUT_MAX_DOUBLETAP_MS then
    Result := MODERN_INPUT_MAX_DOUBLETAP_MS
  else
    Result := AValue;
end;

function AsciiUpper(const S: AnsiString): AnsiString;
var
  I: Integer;
begin
  Result := S;
  for I := 1 to Length(Result) do
    if (Result[I] >= 'a') and (Result[I] <= 'z') then
      Result[I] := AnsiChar(Ord(Result[I]) - 32);
end;

function TrimAscii(const S: AnsiString): AnsiString;
var
  L, R: Integer;
begin
  L := 1;
  R := Length(S);
  while (L <= R) and (S[L] <= ' ') do
    Inc(L);
  while (R >= L) and (S[R] <= ' ') do
    Dec(R);
  if L > R then
    Result := ''
  else
    Result := Copy(S, L, R - L + 1);
end;

function ParseHexOrDecWord(const S: AnsiString; out AValue: Word): Boolean;
var
  Cleaned: AnsiString;
  Code, Parsed: Integer;
begin
  Result := False;
  AValue := 0;
  Cleaned := TrimAscii(S);
  if Cleaned = '' then
    Exit;

  if (Length(Cleaned) > 2) and (Cleaned[1] = '0') and
     ((Cleaned[2] = 'x') or (Cleaned[2] = 'X')) then
    Cleaned := '$' + Copy(Cleaned, 3, Length(Cleaned) - 2);

  Val(Cleaned, Parsed, Code);
  if (Code = 0) and (Parsed > 0) and (Parsed <= $FFFF) then
  begin
    AValue := Word(Parsed);
    Result := True;
  end;
end;

function IsMilitaryRole(ARole: TUnitRole): Boolean;
begin
  Result := (ARole = urMilitary) or (ARole = urNaval);
end;

{ ============================================================================
  Hotkey Chord & Key-Name Utilities
  ============================================================================ }

function EmptyChord: THotkeyChord;
begin
  Result.VirtualKey := INPUT_VK_NONE;
  Result.Modifiers := [];
end;

function MakeChord(AVirtualKey: Word;
  AModifiers: THotkeyModifiers): THotkeyChord;
begin
  Result.VirtualKey := AVirtualKey;
  if AVirtualKey = INPUT_VK_NONE then
    Result.Modifiers := []
  else
    Result.Modifiers := AModifiers;
end;

function IsChordEmpty(const AChord: THotkeyChord): Boolean;
begin
  Result := AChord.VirtualKey = INPUT_VK_NONE;
end;

function ChordsEqual(const A, B: THotkeyChord): Boolean;
begin
  if (A.VirtualKey = INPUT_VK_NONE) and (B.VirtualKey = INPUT_VK_NONE) then
    Result := True
  else
    Result := (A.VirtualKey = B.VirtualKey) and (A.Modifiers = B.Modifiers);
end;

function GetCurrentWin32Modifiers: THotkeyModifiers;
begin
  Result := [];
  if (GetKeyState(VK_CONTROL) and $8000) <> 0 then
    Include(Result, hmCtrl);
  if (GetKeyState(VK_SHIFT) and $8000) <> 0 then
    Include(Result, hmShift);
  if (GetKeyState(VK_MENU) and $8000) <> 0 then
    Include(Result, hmAlt);
end;

function VirtualKeyToName(AVirtualKey: Word): AnsiString;
var
  I: Integer;
begin
  if AVirtualKey = INPUT_VK_NONE then
  begin
    Result := 'None';
    Exit;
  end;

  if (AVirtualKey >= INPUT_VK_A) and (AVirtualKey <= INPUT_VK_Z) then
  begin
    Result := AnsiChar(AVirtualKey);
    Exit;
  end;

  if (AVirtualKey >= INPUT_VK_0) and (AVirtualKey <= INPUT_VK_9) then
  begin
    Result := AnsiChar(AVirtualKey);
    Exit;
  end;

  if (AVirtualKey >= VK_F1) and (AVirtualKey <= VK_F24) then
  begin
    Result := 'F' + IntToStr(AVirtualKey - VK_F1 + 1);
    Exit;
  end;

  for I := Low(VK_NAMED_KEYS) to High(VK_NAMED_KEYS) do
  begin
    if VK_NAMED_KEYS[I].Code = AVirtualKey then
    begin
      Result := VK_NAMED_KEYS[I].Name;
      Exit;
    end;
  end;

  Result := 'VK_$' + IntToHex(AVirtualKey, 2);
end;

function TryNameToVirtualKey(const AName: AnsiString;
  out AVirtualKey: Word): Boolean;
var
  Trimmed, Upper: AnsiString;
  I, FNum, ErrCode: Integer;
  ParsedWord: Word;
begin
  Result := False;
  AVirtualKey := INPUT_VK_NONE;

  Trimmed := TrimAscii(AName);
  if Trimmed = '' then
    Exit;

  Upper := AsciiUpper(Trimmed);

  if (Upper = 'NONE') or (Upper = 'UNBOUND') then
  begin
    AVirtualKey := INPUT_VK_NONE;
    Result := True;
    Exit;
  end;

  // Single-character letters, digits, and punctuation shortcuts
  if Length(Trimmed) = 1 then
  begin
    case Upper[1] of
      'A'..'Z':
        begin
          AVirtualKey := Ord(Upper[1]);
          Result := True;
          Exit;
        end;
      '0'..'9':
        begin
          AVirtualKey := Ord(Upper[1]);
          Result := True;
          Exit;
        end;
      '.':
        begin
          AVirtualKey := INPUT_VK_OEM_PERIOD;
          Result := True;
          Exit;
        end;
      ',':
        begin
          AVirtualKey := INPUT_VK_OEM_COMMA;
          Result := True;
          Exit;
        end;
      '`', '~':
        begin
          AVirtualKey := INPUT_VK_OEM_3;
          Result := True;
          Exit;
        end;
      ';':
        begin
          AVirtualKey := INPUT_VK_OEM_1;
          Result := True;
          Exit;
        end;
      '=':
        begin
          AVirtualKey := INPUT_VK_OEM_PLUS;
          Result := True;
          Exit;
        end;
      '-':
        begin
          AVirtualKey := INPUT_VK_OEM_MINUS;
          Result := True;
          Exit;
        end;
      '/':
        begin
          AVirtualKey := INPUT_VK_OEM_2;
          Result := True;
          Exit;
        end;
      '[':
        begin
          AVirtualKey := INPUT_VK_OEM_4;
          Result := True;
          Exit;
        end;
      '\':
        begin
          AVirtualKey := INPUT_VK_OEM_5;
          Result := True;
          Exit;
        end;
      ']':
        begin
          AVirtualKey := INPUT_VK_OEM_6;
          Result := True;
          Exit;
        end;
      '''':
        begin
          AVirtualKey := INPUT_VK_OEM_7;
          Result := True;
          Exit;
        end;
    end;
  end;

  // Function keys F1..F24
  if (Length(Upper) >= 2) and (Length(Upper) <= 3) and (Upper[1] = 'F') then
  begin
    Val(Copy(Upper, 2, Length(Upper) - 1), FNum, ErrCode);
    if (ErrCode = 0) and (FNum >= 1) and (FNum <= 24) then
    begin
      AVirtualKey := Word(VK_F1 + FNum - 1);
      Result := True;
      Exit;
    end;
  end;

  // Canonical named keys
  for I := Low(VK_NAMED_KEYS) to High(VK_NAMED_KEYS) do
  begin
    if AsciiUpper(VK_NAMED_KEYS[I].Name) = Upper then
    begin
      AVirtualKey := VK_NAMED_KEYS[I].Code;
      Result := True;
      Exit;
    end;
  end;

  // Common human-friendly aliases
  if (Upper = 'ESCAPE') then
    AVirtualKey := VK_ESCAPE
  else if (Upper = 'DEL') then
    AVirtualKey := VK_DELETE
  else if (Upper = 'INS') then
    AVirtualKey := VK_INSERT
  else if (Upper = 'BACK') then
    AVirtualKey := VK_BACK
  else if (Upper = 'RETURN') then
    AVirtualKey := VK_RETURN
  else if (Upper = 'SPACEBAR') then
    AVirtualKey := VK_SPACE
  else if (Upper = 'PGUP') or (Upper = 'PRIOR') then
    AVirtualKey := VK_PRIOR
  else if (Upper = 'PGDN') or (Upper = 'NEXT') then
    AVirtualKey := VK_NEXT
  else if (Upper = 'TILDE') or (Upper = 'BACKQUOTE') or (Upper = 'OEM_3') then
    AVirtualKey := INPUT_VK_OEM_3
  else if (Upper = 'DOT') or (Upper = 'OEM_PERIOD') then
    AVirtualKey := INPUT_VK_OEM_PERIOD
  else if (Upper = 'OEM_COMMA') then
    AVirtualKey := INPUT_VK_OEM_COMMA
  else if (Upper = 'PLUS') or (Upper = 'OEM_PLUS') then
    AVirtualKey := INPUT_VK_OEM_PLUS
  else if (Upper = 'OEM_MINUS') then
    AVirtualKey := INPUT_VK_OEM_MINUS
  else if (Upper = 'QUOTE') then
    AVirtualKey := INPUT_VK_OEM_7
  else if (Copy(Upper, 1, 3) = 'VK_') then
  begin
    if ParseHexOrDecWord(Copy(Upper, 4, Length(Upper) - 3), ParsedWord) then
      AVirtualKey := ParsedWord
    else
      Exit;
  end
  else if ((Upper[1] = '$') or (Copy(Upper, 1, 2) = '0X')) then
  begin
    if ParseHexOrDecWord(Upper, ParsedWord) then
      AVirtualKey := ParsedWord
    else
      Exit;
  end
  else
    Exit;

  Result := True;
end;

function ChordToString(const AChord: THotkeyChord): AnsiString;
begin
  if IsChordEmpty(AChord) then
  begin
    Result := 'None';
    Exit;
  end;

  Result := '';
  if hmCtrl in AChord.Modifiers then
    Result := Result + 'Ctrl+';
  if hmShift in AChord.Modifiers then
    Result := Result + 'Shift+';
  if hmAlt in AChord.Modifiers then
    Result := Result + 'Alt+';
  Result := Result + VirtualKeyToName(AChord.VirtualKey);
end;

function TryParseChord(const AText: AnsiString;
  out AChord: THotkeyChord): Boolean;
var
  S, Token, UpperTok: AnsiString;
  StartPos, PlusPos, Len: Integer;
  Mods: THotkeyModifiers;
  Vk: Word;
  HasKey: Boolean;
begin
  Result := False;
  AChord := EmptyChord;

  S := TrimAscii(AText);
  if S = '' then
  begin
    Result := True;
    Exit;
  end;

  if (AsciiUpper(S) = 'NONE') or (AsciiUpper(S) = 'UNBOUND') then
  begin
    Result := True;
    Exit;
  end;

  Mods := [];
  Vk := INPUT_VK_NONE;
  HasKey := False;
  Len := Length(S);
  StartPos := 1;

  while StartPos <= Len do
  begin
    PlusPos := StartPos;
    while (PlusPos <= Len) and (S[PlusPos] <> '+') do
      Inc(PlusPos);

    // Handle trailing literal '+' (e.g. 'Ctrl++') as VK_OEM_PLUS
    if (PlusPos = StartPos) and (PlusPos = Len) and (S[PlusPos] = '+') then
    begin
      Token := '+';
      StartPos := Len + 1;
    end
    else
    begin
      Token := TrimAscii(Copy(S, StartPos, PlusPos - StartPos));
      if PlusPos <= Len then
        StartPos := PlusPos + 1
      else
        StartPos := Len + 1;

      // Trailing '+' without token is invalid (e.g. 'Ctrl+')
      if (Token = '') and (StartPos > Len) then
        Exit;
    end;

    if Token = '' then
      Exit;

    UpperTok := AsciiUpper(Token);
    if (UpperTok = 'CTRL') or (UpperTok = 'CONTROL') then
    begin
      if HasKey then
        Exit;
      Include(Mods, hmCtrl);
    end
    else if (UpperTok = 'SHIFT') then
    begin
      if HasKey then
        Exit;
      Include(Mods, hmShift);
    end
    else if (UpperTok = 'ALT') or (UpperTok = 'MENU') then
    begin
      if HasKey then
        Exit;
      Include(Mods, hmAlt);
    end
    else if Token = '+' then
    begin
      if HasKey then
        Exit;
      Vk := INPUT_VK_OEM_PLUS;
      HasKey := True;
    end
    else
    begin
      if HasKey then
        Exit;
      if not TryNameToVirtualKey(Token, Vk) then
        Exit;
      if Vk = INPUT_VK_NONE then
        Exit;
      HasKey := True;
    end;
  end;

  if not HasKey then
    Exit;

  AChord := MakeChord(Vk, Mods);
  Result := True;
end;

function HotkeyActionToIniKey(Action: THotkeyAction): AnsiString;
begin
  Result := ACTION_META[Action].IniKey;
end;

function TryIniKeyToHotkeyAction(const AKey: AnsiString;
  out Action: THotkeyAction): Boolean;
var
  UpperKey: AnsiString;
  Act: THotkeyAction;
begin
  Result := False;
  Action := haNone;
  UpperKey := AsciiUpper(TrimAscii(AKey));
  if UpperKey = '' then
    Exit;

  for Act := Succ(haNone) to High(THotkeyAction) do
  begin
    if AsciiUpper(ACTION_META[Act].IniKey) = UpperKey then
    begin
      Action := Act;
      Result := True;
      Exit;
    end;
  end;
end;

function GetHotkeyActionContext(Action: THotkeyAction): THotkeyContext;
begin
  Result := ACTION_META[Action].Context;
end;

function HotkeyContextsOverlap(ContextA, ContextB: THotkeyContext): Boolean;
begin
  Result := (ContextA = ContextB) or (ContextA = hcGlobal) or (ContextB = hcGlobal);
end;

function HotkeyPresetToStr(Preset: THotkeyPreset): AnsiString;
begin
  case Preset of
    hpClassic:    Result := 'Classic';
    hpModernGrid: Result := 'ModernGrid';
    hpCustom:     Result := 'Custom';
  else
    Result := 'Classic';
  end;
end;

function TryStrToHotkeyPreset(const S: AnsiString;
  out Preset: THotkeyPreset): Boolean;
var
  Upper: AnsiString;
begin
  Result := True;
  Upper := AsciiUpper(TrimAscii(S));
  if (Upper = 'CLASSIC') or (Upper = 'COSSACKS') or (Upper = 'VANILLA') then
    Preset := hpClassic
  else if (Upper = 'MODERNGRID') or (Upper = 'MODERN') or (Upper = 'QWER') or
          (Upper = 'GRID') then
    Preset := hpModernGrid
  else if (Upper = 'CUSTOM') then
    Preset := hpCustom
  else
  begin
    Preset := hpClassic;
    Result := False;
  end;
end;

function IsCameraBookmarkRecallAction(Action: THotkeyAction;
  out ASlotIndex: Integer): Boolean;
begin
  if (Action >= haCameraBookmarkRecall1) and (Action <= haCameraBookmarkRecall8) then
  begin
    ASlotIndex := Ord(Action) - Ord(haCameraBookmarkRecall1) + 1;
    Result := True;
  end
  else
  begin
    ASlotIndex := 0;
    Result := False;
  end;
end;

function IsCameraBookmarkSaveAction(Action: THotkeyAction;
  out ASlotIndex: Integer): Boolean;
begin
  if (Action >= haCameraBookmarkSave1) and (Action <= haCameraBookmarkSave8) then
  begin
    ASlotIndex := Ord(Action) - Ord(haCameraBookmarkSave1) + 1;
    Result := True;
  end
  else
  begin
    ASlotIndex := 0;
    Result := False;
  end;
end;

{ ============================================================================
  THotkeyMap
  ============================================================================ }

constructor THotkeyMap.Create(APreset: THotkeyPreset);
begin
  inherited Create;
  FDoubleTapWindowMs := MODERN_INPUT_DEFAULT_DOUBLETAP_MS;
  Clear;
  if APreset = hpCustom then
    ApplyClassicPreset
  else
    ApplyPreset(APreset);
end;

procedure THotkeyMap.SetDoubleTapWindowMs(AValue: Cardinal);
begin
  FDoubleTapWindowMs := ClampDoubleTapMs(AValue);
end;

procedure THotkeyMap.SetSlotInternal(Action: THotkeyAction; ASlot: THotkeySlot;
  const AChord: THotkeyChord);
begin
  if Action = haNone then
    Exit;
  if ASlot = hsPrimary then
    FBindings[Action].Primary := MakeChord(AChord.VirtualKey, AChord.Modifiers)
  else
    FBindings[Action].Secondary := MakeChord(AChord.VirtualKey, AChord.Modifiers);
end;

function THotkeyMap.GetSlotInternal(Action: THotkeyAction;
  ASlot: THotkeySlot): THotkeyChord;
begin
  if ASlot = hsPrimary then
    Result := FBindings[Action].Primary
  else
    Result := FBindings[Action].Secondary;
end;

procedure THotkeyMap.Clear;
var
  Act: THotkeyAction;
begin
  for Act := Low(THotkeyAction) to High(THotkeyAction) do
  begin
    FBindings[Act].Action := Act;
    FBindings[Act].Primary := EmptyChord;
    FBindings[Act].Secondary := EmptyChord;
  end;
  FPreset := hpCustom;
end;

procedure THotkeyMap.ApplyClassicPreset;
begin
  Clear;

  // Selection & Economy (hcGlobal)
  SetSlotInternal(haIdlePeasant,           hsPrimary, MakeChord(INPUT_VK_P, [hmCtrl]));
  SetSlotInternal(haSelectAllIdlePeasants, hsPrimary, MakeChord(INPUT_VK_P, [hmCtrl, hmShift]));
  SetSlotInternal(haSelectAllMilitary,     hsPrimary, MakeChord(INPUT_VK_M, [hmCtrl]));
  SetSlotInternal(haSelectIdleMilitary,    hsPrimary, MakeChord(INPUT_VK_I, [hmCtrl]));
  SetSlotInternal(haSelectScreenMilitary,  hsPrimary, MakeChord(INPUT_VK_M, [hmCtrl, hmShift]));
  SetSlotInternal(haSelectTownHall,        hsPrimary, MakeChord(INPUT_VK_H, [hmCtrl]));
  SetSlotInternal(haSelectAllBarracks,     hsPrimary, MakeChord(INPUT_VK_B, [hmCtrl]));
  SetSlotInternal(haCycleSubgroupNext,     hsPrimary, MakeChord(VK_TAB, []));
  SetSlotInternal(haCycleSubgroupPrev,     hsPrimary, MakeChord(VK_TAB, [hmShift]));

  // Unit Commands (hcUnitCommand)
  SetSlotInternal(haAttackMove,            hsPrimary, MakeChord(INPUT_VK_A, []));
  SetSlotInternal(haStop,                  hsPrimary, MakeChord(INPUT_VK_S, []));
  SetSlotInternal(haHoldPosition,          hsPrimary, MakeChord(INPUT_VK_H, []));
  SetSlotInternal(haPatrol,                hsPrimary, MakeChord(INPUT_VK_P, []));
  SetSlotInternal(haGuard,                 hsPrimary, MakeChord(INPUT_VK_G, []));
  SetSlotInternal(haStandGround,           hsPrimary, MakeChord(INPUT_VK_D, []));
  SetSlotInternal(haOpenBuildMenu,         hsPrimary, MakeChord(INPUT_VK_B, []));
  SetSlotInternal(haDeleteUnit,            hsPrimary, MakeChord(VK_DELETE, []));

  // Build Menu - Classic Mnemonic Layout (hcBuildMenu)
  SetSlotInternal(haBuildGridRow1Col1,     hsPrimary, MakeChord(INPUT_VK_H, [])); // House
  SetSlotInternal(haBuildGridRow1Col2,     hsPrimary, MakeChord(INPUT_VK_M, [])); // Mill
  SetSlotInternal(haBuildGridRow1Col3,     hsPrimary, MakeChord(INPUT_VK_O, [])); // Storehouse
  SetSlotInternal(haBuildGridRow1Col4,     hsPrimary, MakeChord(INPUT_VK_B, [])); // Barracks
  SetSlotInternal(haBuildGridRow2Col1,     hsPrimary, MakeChord(INPUT_VK_K, [])); // Blacksmith
  SetSlotInternal(haBuildGridRow2Col2,     hsPrimary, MakeChord(INPUT_VK_T, [])); // Market
  SetSlotInternal(haBuildGridRow2Col3,     hsPrimary, MakeChord(INPUT_VK_U, [])); // Stable
  SetSlotInternal(haBuildGridRow2Col4,     hsPrimary, MakeChord(INPUT_VK_A, [])); // Academy
  SetSlotInternal(haBuildGridRow3Col1,     hsPrimary, MakeChord(INPUT_VK_C, [])); // Church
  SetSlotInternal(haBuildGridRow3Col2,     hsPrimary, MakeChord(INPUT_VK_D, [])); // Diplomatic
  SetSlotInternal(haBuildGridRow3Col3,     hsPrimary, MakeChord(INPUT_VK_F, [])); // Fort / Tower
  SetSlotInternal(haBuildGridRow3Col4,     hsPrimary, MakeChord(INPUT_VK_L, [])); // Artillery Depot
  SetSlotInternal(haBuildCancel,           hsPrimary, MakeChord(VK_ESCAPE, []));

  // Camera & Bookmarks (hcGlobal)
  SetSlotInternal(haCameraCenterSelection, hsPrimary, MakeChord(VK_SPACE, []));
  SetSlotInternal(haCameraReset,           hsPrimary, MakeChord(VK_HOME, []));
  SetSlotInternal(haCameraCycleBase,       hsPrimary, MakeChord(VK_BACK, []));

  SetSlotInternal(haCameraBookmarkRecall1, hsPrimary, MakeChord(VK_F1, []));
  SetSlotInternal(haCameraBookmarkRecall2, hsPrimary, MakeChord(VK_F2, []));
  SetSlotInternal(haCameraBookmarkRecall3, hsPrimary, MakeChord(VK_F3, []));
  SetSlotInternal(haCameraBookmarkRecall4, hsPrimary, MakeChord(VK_F4, []));
  SetSlotInternal(haCameraBookmarkRecall5, hsPrimary, MakeChord(VK_F5, []));
  SetSlotInternal(haCameraBookmarkRecall6, hsPrimary, MakeChord(VK_F6, []));
  SetSlotInternal(haCameraBookmarkRecall7, hsPrimary, MakeChord(VK_F7, []));
  SetSlotInternal(haCameraBookmarkRecall8, hsPrimary, MakeChord(VK_F8, []));

  SetSlotInternal(haCameraBookmarkSave1,   hsPrimary, MakeChord(VK_F1, [hmCtrl]));
  SetSlotInternal(haCameraBookmarkSave2,   hsPrimary, MakeChord(VK_F2, [hmCtrl]));
  SetSlotInternal(haCameraBookmarkSave3,   hsPrimary, MakeChord(VK_F3, [hmCtrl]));
  SetSlotInternal(haCameraBookmarkSave4,   hsPrimary, MakeChord(VK_F4, [hmCtrl]));
  SetSlotInternal(haCameraBookmarkSave5,   hsPrimary, MakeChord(VK_F5, [hmCtrl]));
  SetSlotInternal(haCameraBookmarkSave6,   hsPrimary, MakeChord(VK_F6, [hmCtrl]));
  SetSlotInternal(haCameraBookmarkSave7,   hsPrimary, MakeChord(VK_F7, [hmCtrl]));
  SetSlotInternal(haCameraBookmarkSave8,   hsPrimary, MakeChord(VK_F8, [hmCtrl]));

  FPreset := hpClassic;
end;

procedure THotkeyMap.ApplyModernGridPreset;
begin
  Clear;

  // Selection & Economy - Modern AoE4/SC2 Ergonomic Global Keys (hcGlobal)
  SetSlotInternal(haIdlePeasant,           hsPrimary, MakeChord(INPUT_VK_OEM_PERIOD, []));
  SetSlotInternal(haSelectAllIdlePeasants, hsPrimary, MakeChord(INPUT_VK_OEM_PERIOD, [hmCtrl]));
  SetSlotInternal(haSelectAllMilitary,     hsPrimary, MakeChord(INPUT_VK_OEM_COMMA, []));
  SetSlotInternal(haSelectIdleMilitary,    hsPrimary, MakeChord(INPUT_VK_OEM_COMMA, [hmCtrl]));
  SetSlotInternal(haSelectScreenMilitary,  hsPrimary, MakeChord(INPUT_VK_OEM_COMMA, [hmShift]));
  SetSlotInternal(haSelectTownHall,        hsPrimary, MakeChord(INPUT_VK_OEM_3, []));
  SetSlotInternal(haSelectAllBarracks,     hsPrimary, MakeChord(INPUT_VK_B, [hmCtrl, hmShift]));
  SetSlotInternal(haCycleSubgroupNext,     hsPrimary, MakeChord(VK_TAB, []));
  SetSlotInternal(haCycleSubgroupPrev,     hsPrimary, MakeChord(VK_TAB, [hmShift]));

  // Unit Commands - Left-Hand QWER/ASDF Home Row (hcUnitCommand)
  SetSlotInternal(haOpenBuildMenu,         hsPrimary, MakeChord(INPUT_VK_Q, []));
  SetSlotInternal(haStandGround,           hsPrimary, MakeChord(INPUT_VK_W, []));
  SetSlotInternal(haAttackMove,            hsPrimary, MakeChord(INPUT_VK_A, []));
  SetSlotInternal(haStop,                  hsPrimary, MakeChord(INPUT_VK_S, []));
  SetSlotInternal(haHoldPosition,          hsPrimary, MakeChord(INPUT_VK_D, []));
  SetSlotInternal(haPatrol,                hsPrimary, MakeChord(INPUT_VK_F, []));
  SetSlotInternal(haGuard,                 hsPrimary, MakeChord(INPUT_VK_G, []));
  SetSlotInternal(haDeleteUnit,            hsPrimary, MakeChord(VK_DELETE, []));

  // Build Menu - True 3x4 Modern QWER / ASDF / ZXCV Grid (hcBuildMenu)
  SetSlotInternal(haBuildGridRow1Col1,     hsPrimary, MakeChord(INPUT_VK_Q, []));
  SetSlotInternal(haBuildGridRow1Col2,     hsPrimary, MakeChord(INPUT_VK_W, []));
  SetSlotInternal(haBuildGridRow1Col3,     hsPrimary, MakeChord(INPUT_VK_E, []));
  SetSlotInternal(haBuildGridRow1Col4,     hsPrimary, MakeChord(INPUT_VK_R, []));
  SetSlotInternal(haBuildGridRow2Col1,     hsPrimary, MakeChord(INPUT_VK_A, []));
  SetSlotInternal(haBuildGridRow2Col2,     hsPrimary, MakeChord(INPUT_VK_S, []));
  SetSlotInternal(haBuildGridRow2Col3,     hsPrimary, MakeChord(INPUT_VK_D, []));
  SetSlotInternal(haBuildGridRow2Col4,     hsPrimary, MakeChord(INPUT_VK_F, []));
  SetSlotInternal(haBuildGridRow3Col1,     hsPrimary, MakeChord(INPUT_VK_Z, []));
  SetSlotInternal(haBuildGridRow3Col2,     hsPrimary, MakeChord(INPUT_VK_X, []));
  SetSlotInternal(haBuildGridRow3Col3,     hsPrimary, MakeChord(INPUT_VK_C, []));
  SetSlotInternal(haBuildGridRow3Col4,     hsPrimary, MakeChord(INPUT_VK_V, []));
  SetSlotInternal(haBuildCancel,           hsPrimary, MakeChord(VK_ESCAPE, []));

  // Camera & Bookmarks (hcGlobal)
  SetSlotInternal(haCameraCenterSelection, hsPrimary, MakeChord(VK_SPACE, []));
  SetSlotInternal(haCameraReset,           hsPrimary, MakeChord(VK_HOME, []));
  SetSlotInternal(haCameraCycleBase,       hsPrimary, MakeChord(VK_BACK, []));

  SetSlotInternal(haCameraBookmarkRecall1, hsPrimary, MakeChord(VK_F1, []));
  SetSlotInternal(haCameraBookmarkRecall2, hsPrimary, MakeChord(VK_F2, []));
  SetSlotInternal(haCameraBookmarkRecall3, hsPrimary, MakeChord(VK_F3, []));
  SetSlotInternal(haCameraBookmarkRecall4, hsPrimary, MakeChord(VK_F4, []));
  SetSlotInternal(haCameraBookmarkRecall5, hsPrimary, MakeChord(VK_F5, []));
  SetSlotInternal(haCameraBookmarkRecall6, hsPrimary, MakeChord(VK_F6, []));
  SetSlotInternal(haCameraBookmarkRecall7, hsPrimary, MakeChord(VK_F7, []));
  SetSlotInternal(haCameraBookmarkRecall8, hsPrimary, MakeChord(VK_F8, []));

  SetSlotInternal(haCameraBookmarkSave1,   hsPrimary, MakeChord(VK_F1, [hmCtrl]));
  SetSlotInternal(haCameraBookmarkSave2,   hsPrimary, MakeChord(VK_F2, [hmCtrl]));
  SetSlotInternal(haCameraBookmarkSave3,   hsPrimary, MakeChord(VK_F3, [hmCtrl]));
  SetSlotInternal(haCameraBookmarkSave4,   hsPrimary, MakeChord(VK_F4, [hmCtrl]));
  SetSlotInternal(haCameraBookmarkSave5,   hsPrimary, MakeChord(VK_F5, [hmCtrl]));
  SetSlotInternal(haCameraBookmarkSave6,   hsPrimary, MakeChord(VK_F6, [hmCtrl]));
  SetSlotInternal(haCameraBookmarkSave7,   hsPrimary, MakeChord(VK_F7, [hmCtrl]));
  SetSlotInternal(haCameraBookmarkSave8,   hsPrimary, MakeChord(VK_F8, [hmCtrl]));

  FPreset := hpModernGrid;
end;

procedure THotkeyMap.ApplyPreset(APreset: THotkeyPreset);
begin
  case APreset of
    hpClassic:    ApplyClassicPreset;
    hpModernGrid: ApplyModernGridPreset;
    hpCustom:     FPreset := hpCustom;
  end;
end;

procedure THotkeyMap.Assign(ASource: THotkeyMap);
var
  Act: THotkeyAction;
begin
  if ASource = nil then
    Exit;
  for Act := Low(THotkeyAction) to High(THotkeyAction) do
    FBindings[Act] := ASource.FBindings[Act];
  FPreset := ASource.FPreset;
  FDoubleTapWindowMs := ASource.FDoubleTapWindowMs;
end;

function THotkeyMap.Bind(Action: THotkeyAction; const AChord: THotkeyChord;
  AllowConflict: Boolean): Boolean;
var
  ConflictAct: THotkeyAction;
  ConflictSlot: THotkeySlot;
begin
  Result := False;
  if Action = haNone then
    Exit;

  if (not AllowConflict) and (not IsChordEmpty(AChord)) then
  begin
    if FindConflictingAction(Action, AChord, ConflictAct, ConflictSlot, False) then
      Exit;
  end;

  SetSlotInternal(Action, hsPrimary, AChord);
  FPreset := hpCustom;
  Result := True;
end;

function THotkeyMap.BindSecondary(Action: THotkeyAction;
  const AChord: THotkeyChord; AllowConflict: Boolean): Boolean;
var
  ConflictAct: THotkeyAction;
  ConflictSlot: THotkeySlot;
begin
  Result := False;
  if Action = haNone then
    Exit;

  if (not AllowConflict) and (not IsChordEmpty(AChord)) then
  begin
    if FindConflictingAction(Action, AChord, ConflictAct, ConflictSlot, False) then
      Exit;
  end;

  SetSlotInternal(Action, hsSecondary, AChord);
  FPreset := hpCustom;
  Result := True;
end;

function THotkeyMap.BindKey(Action: THotkeyAction; AVirtualKey: Word;
  AModifiers: THotkeyModifiers; AllowConflict: Boolean): Boolean;
begin
  Result := Bind(Action, MakeChord(AVirtualKey, AModifiers), AllowConflict);
end;

procedure THotkeyMap.Unbind(Action: THotkeyAction; ASlot: THotkeySlot);
begin
  if Action = haNone then
    Exit;
  SetSlotInternal(Action, ASlot, EmptyChord);
  FPreset := hpCustom;
end;

procedure THotkeyMap.UnbindAll(Action: THotkeyAction);
begin
  if Action = haNone then
    Exit;
  FBindings[Action].Primary := EmptyChord;
  FBindings[Action].Secondary := EmptyChord;
  FPreset := hpCustom;
end;

function THotkeyMap.GetChord(Action: THotkeyAction;
  ASlot: THotkeySlot): THotkeyChord;
begin
  Result := GetSlotInternal(Action, ASlot);
end;

function THotkeyMap.GetBinding(Action: THotkeyAction): THotkeyBinding;
begin
  Result := FBindings[Action];
end;

function THotkeyMap.MatchChord(const AChord: THotkeyChord;
  AActiveContext: THotkeyContext): THotkeyAction;
var
  Act: THotkeyAction;
begin
  Result := haNone;
  if IsChordEmpty(AChord) then
    Exit;

  // Pass 1: Match active context first (e.g. BuildMenu or UnitCommand)
  for Act := Succ(haNone) to High(THotkeyAction) do
  begin
    if GetHotkeyActionContext(Act) = AActiveContext then
    begin
      if ChordsEqual(FBindings[Act].Primary, AChord) or
         ChordsEqual(FBindings[Act].Secondary, AChord) then
      begin
        Result := Act;
        Exit;
      end;
    end;
  end;

  // Pass 2: Fall back to global hotkeys when active context is non-global
  if AActiveContext <> hcGlobal then
  begin
    for Act := Succ(haNone) to High(THotkeyAction) do
    begin
      if GetHotkeyActionContext(Act) = hcGlobal then
      begin
        if ChordsEqual(FBindings[Act].Primary, AChord) or
           ChordsEqual(FBindings[Act].Secondary, AChord) then
        begin
          Result := Act;
          Exit;
        end;
      end;
    end;
  end;
end;

function THotkeyMap.MatchKey(AVirtualKey: Word; AModifiers: THotkeyModifiers;
  AActiveContext: THotkeyContext): THotkeyAction;
begin
  Result := MatchChord(MakeChord(AVirtualKey, AModifiers), AActiveContext);
end;

function THotkeyMap.MatchChordAnyContext(const AChord: THotkeyChord): THotkeyAction;
var
  Act: THotkeyAction;
begin
  Result := haNone;
  if IsChordEmpty(AChord) then
    Exit;

  for Act := Succ(haNone) to High(THotkeyAction) do
  begin
    if ChordsEqual(FBindings[Act].Primary, AChord) or
       ChordsEqual(FBindings[Act].Secondary, AChord) then
    begin
      Result := Act;
      Exit;
    end;
  end;
end;

function THotkeyMap.FindConflictingAction(Action: THotkeyAction;
  const AChord: THotkeyChord; out ConflictAction: THotkeyAction;
  out ConflictSlot: THotkeySlot; IgnoreContext: Boolean): Boolean;
var
  OtherAct: THotkeyAction;
  TargetCtx, OtherCtx: THotkeyContext;
begin
  Result := False;
  ConflictAction := haNone;
  ConflictSlot := hsPrimary;

  if (Action = haNone) or IsChordEmpty(AChord) then
    Exit;

  TargetCtx := GetHotkeyActionContext(Action);

  for OtherAct := Succ(haNone) to High(THotkeyAction) do
  begin
    if OtherAct = Action then
      Continue;

    OtherCtx := GetHotkeyActionContext(OtherAct);
    if (not IgnoreContext) and (not HotkeyContextsOverlap(TargetCtx, OtherCtx)) then
      Continue;

    if (not IsChordEmpty(FBindings[OtherAct].Primary)) and
       ChordsEqual(FBindings[OtherAct].Primary, AChord) then
    begin
      ConflictAction := OtherAct;
      ConflictSlot := hsPrimary;
      Result := True;
      Exit;
    end;

    if (not IsChordEmpty(FBindings[OtherAct].Secondary)) and
       ChordsEqual(FBindings[OtherAct].Secondary, AChord) then
    begin
      ConflictAction := OtherAct;
      ConflictSlot := hsSecondary;
      Result := True;
      Exit;
    end;
  end;
end;

function THotkeyMap.FindConflicts(IgnoreContext: Boolean): THotkeyConflictArray;
var
  ActA, ActB: THotkeyAction;
  SlotA, SlotB: THotkeySlot;
  ChordA, ChordB: THotkeyChord;
  Count: Integer;
  CtxA, CtxB: THotkeyContext;
begin
  Result := nil;
  SetLength(Result, 0);
  Count := 0;

  for ActA := Succ(haNone) to High(THotkeyAction) do
  begin
    CtxA := GetHotkeyActionContext(ActA);
    for SlotA := Low(THotkeySlot) to High(THotkeySlot) do
    begin
      ChordA := GetSlotInternal(ActA, SlotA);
      if IsChordEmpty(ChordA) then
        Continue;

      // Check same-action duplicate between Primary and Secondary
      if (SlotA = hsPrimary) and
         (not IsChordEmpty(FBindings[ActA].Secondary)) and
         ChordsEqual(ChordA, FBindings[ActA].Secondary) then
      begin
        SetLength(Result, Count + 1);
        Result[Count].ActionA := ActA;
        Result[Count].SlotA := hsPrimary;
        Result[Count].ActionB := ActA;
        Result[Count].SlotB := hsSecondary;
        Result[Count].Chord := ChordA;
        Inc(Count);
      end;

      if ActA < High(THotkeyAction) then
      begin
        for ActB := Succ(ActA) to High(THotkeyAction) do
        begin
          CtxB := GetHotkeyActionContext(ActB);
          if (not IgnoreContext) and (not HotkeyContextsOverlap(CtxA, CtxB)) then
            Continue;

          for SlotB := Low(THotkeySlot) to High(THotkeySlot) do
          begin
            ChordB := GetSlotInternal(ActB, SlotB);
            if (not IsChordEmpty(ChordB)) and ChordsEqual(ChordA, ChordB) then
            begin
              SetLength(Result, Count + 1);
              Result[Count].ActionA := ActA;
              Result[Count].SlotA := SlotA;
              Result[Count].ActionB := ActB;
              Result[Count].SlotB := SlotB;
              Result[Count].Chord := ChordA;
              Inc(Count);
            end;
          end;
        end;
      end;
    end;
  end;
end;

function THotkeyMap.HasConflicts(IgnoreContext: Boolean): Boolean;
begin
  Result := Length(FindConflicts(IgnoreContext)) > 0;
end;

function THotkeyMap.ResolveConflictsByUnbinding(KeepAction: THotkeyAction;
  const AChord: THotkeyChord; IgnoreContext: Boolean): Integer;
var
  OtherAct: THotkeyAction;
  KeepCtx, OtherCtx: THotkeyContext;
begin
  Result := 0;
  if (KeepAction = haNone) or IsChordEmpty(AChord) then
    Exit;

  KeepCtx := GetHotkeyActionContext(KeepAction);

  for OtherAct := Succ(haNone) to High(THotkeyAction) do
  begin
    if OtherAct = KeepAction then
      Continue;

    OtherCtx := GetHotkeyActionContext(OtherAct);
    if (not IgnoreContext) and (not HotkeyContextsOverlap(KeepCtx, OtherCtx)) then
      Continue;

    if (not IsChordEmpty(FBindings[OtherAct].Primary)) and
       ChordsEqual(FBindings[OtherAct].Primary, AChord) then
    begin
      FBindings[OtherAct].Primary := EmptyChord;
      Inc(Result);
    end;

    if (not IsChordEmpty(FBindings[OtherAct].Secondary)) and
       ChordsEqual(FBindings[OtherAct].Secondary, AChord) then
    begin
      FBindings[OtherAct].Secondary := EmptyChord;
      Inc(Result);
    end;
  end;

  if Result > 0 then
    FPreset := hpCustom;
end;

function THotkeyMap.LoadFromIni(AIni: TCustomIniFile;
  const ASection: AnsiString): Boolean;
var
  PresetStr, RawVal: AnsiString;
  LoadedPreset: THotkeyPreset;
  DoubleTapInt: Integer;
  Act: THotkeyAction;
  KeyName, AltKeyName: AnsiString;
  ParsedChord: THotkeyChord;
  AnyCustomOverride: Boolean;
begin
  Result := False;
  if (AIni = nil) or (not AIni.SectionExists(ASection)) then
    Exit;

  // Baseline preset (defaults to Classic if absent or Custom)
  PresetStr := AIni.ReadString(ASection, 'Preset', '');
  if TryStrToHotkeyPreset(PresetStr, LoadedPreset) then
  begin
    if LoadedPreset = hpModernGrid then
      ApplyModernGridPreset
    else
      ApplyClassicPreset;
  end
  else
  begin
    LoadedPreset := hpClassic;
    ApplyClassicPreset;
  end;

  DoubleTapInt := AIni.ReadInteger(ASection, 'DoubleTapWindowMs',
    Integer(FDoubleTapWindowMs));
  if DoubleTapInt > 0 then
    SetDoubleTapWindowMs(Cardinal(DoubleTapInt));

  AnyCustomOverride := False;

  for Act := Succ(haNone) to High(THotkeyAction) do
  begin
    KeyName := HotkeyActionToIniKey(Act);
    if AIni.ValueExists(ASection, KeyName) then
    begin
      RawVal := AIni.ReadString(ASection, KeyName, '');
      if TryParseChord(RawVal, ParsedChord) then
      begin
        if not ChordsEqual(FBindings[Act].Primary, ParsedChord) then
          AnyCustomOverride := True;
        SetSlotInternal(Act, hsPrimary, ParsedChord);
      end;
    end;

    AltKeyName := KeyName + '_Alt';
    if AIni.ValueExists(ASection, AltKeyName) then
    begin
      RawVal := AIni.ReadString(ASection, AltKeyName, '');
      if TryParseChord(RawVal, ParsedChord) then
      begin
        if not ChordsEqual(FBindings[Act].Secondary, ParsedChord) then
          AnyCustomOverride := True;
        SetSlotInternal(Act, hsSecondary, ParsedChord);
      end;
    end;
  end;

  if (LoadedPreset = hpCustom) or AnyCustomOverride then
    FPreset := hpCustom
  else
    FPreset := LoadedPreset;

  Result := True;
end;

procedure THotkeyMap.SaveToIni(AIni: TCustomIniFile;
  const ASection: AnsiString; SaveSecondary: Boolean);
var
  Act: THotkeyAction;
  KeyName: AnsiString;
begin
  if AIni = nil then
    Exit;

  AIni.WriteString(ASection, 'Preset', HotkeyPresetToStr(FPreset));
  AIni.WriteInteger(ASection, 'DoubleTapWindowMs', Integer(FDoubleTapWindowMs));

  for Act := Succ(haNone) to High(THotkeyAction) do
  begin
    KeyName := HotkeyActionToIniKey(Act);
    AIni.WriteString(ASection, KeyName, ChordToString(FBindings[Act].Primary));
    if SaveSecondary and (not IsChordEmpty(FBindings[Act].Secondary)) then
      AIni.WriteString(ASection, KeyName + '_Alt',
        ChordToString(FBindings[Act].Secondary))
    else
      AIni.DeleteKey(ASection, KeyName + '_Alt');
  end;
end;

function THotkeyMap.LoadFromFile(const AFileName: AnsiString;
  const ASection: AnsiString): Boolean;
var
  Ini: TMemIniFile;
begin
  Result := False;
  if not FileExists(AFileName) then
    Exit;

  Ini := TMemIniFile.Create(AFileName);
  try
    Result := LoadFromIni(Ini, ASection);
  finally
    Ini.Free;
  end;
end;

procedure THotkeyMap.SaveToFile(const AFileName: AnsiString;
  const ASection: AnsiString; SaveSecondary: Boolean);
var
  Ini: TMemIniFile;
begin
  Ini := TMemIniFile.Create(AFileName);
  try
    SaveToIni(Ini, ASection, SaveSecondary);
    Ini.UpdateFile;
  finally
    Ini.Free;
  end;
end;

{ ============================================================================
  Control-Group Keystroke Decoder & TControlGroupManager
  ============================================================================ }

function DecodeControlGroupKey(AVirtualKey: Word; AModifiers: THotkeyModifiers;
  out AGroupIndex: Integer; out AOp: TControlGroupOp): Boolean;
begin
  Result := False;
  AGroupIndex := -1;
  AOp := cgoNone;

  if (AVirtualKey < INPUT_VK_0) or (AVirtualKey > INPUT_VK_9) then
    Exit;

  AGroupIndex := Integer(AVirtualKey - INPUT_VK_0);

  if AModifiers = [] then
    AOp := cgoSelect
  else if AModifiers = [hmCtrl] then
    AOp := cgoAssign
  else if AModifiers = [hmShift] then
    AOp := cgoAdd
  else if AModifiers = [hmAlt] then
    AOp := cgoStealAssign
  else if AModifiers = [hmAlt, hmShift] then
    AOp := cgoStealAdd
  else
  begin
    AGroupIndex := -1;
    Exit;
  end;

  Result := True;
end;

constructor TControlGroupManager.Create(ADoubleTapWindowMs: Cardinal);
begin
  inherited Create;
  FDoubleTapWindowMs := ClampDoubleTapMs(ADoubleTapWindowMs);
  FLastSelectedGroup := -1;
  FLastSelectTimestampMs := -1;
  ClearAll;
end;

procedure TControlGroupManager.SetDoubleTapWindowMs(AValue: Cardinal);
begin
  FDoubleTapWindowMs := ClampDoubleTapMs(AValue);
end;

class function TControlGroupManager.IsValidGroupIndex(AGroupIndex: Integer): Boolean;
begin
  Result := (AGroupIndex >= CONTROL_GROUP_MIN) and (AGroupIndex <= CONTROL_GROUP_MAX);
end;

class function TControlGroupManager.IndexOfUnitRange(const AList: TUnitIdArray;
  ACount: Integer; AUnitId: TInputUnitId): Integer;
var
  I, Limit: Integer;
begin
  Result := -1;
  Limit := Length(AList);
  if ACount < Limit then
    Limit := ACount;
  for I := 0 to Limit - 1 do
  begin
    if AList[I] = AUnitId then
    begin
      Result := I;
      Exit;
    end;
  end;
end;

class function TControlGroupManager.IndexOfUnit(const AList: TUnitIdArray;
  AUnitId: TInputUnitId): Integer;
begin
  Result := IndexOfUnitRange(AList, Length(AList), AUnitId);
end;

class function TControlGroupManager.DeduplicateUnits(
  const AUnits: TUnitIdArray): TUnitIdArray;
var
  I, OutCount: Integer;
  Temp: TUnitIdArray;
begin
  Result := nil;
  if Length(AUnits) = 0 then
    Exit;

  Temp := nil;
  SetLength(Temp, Length(AUnits));
  OutCount := 0;
  for I := 0 to Length(AUnits) - 1 do
  begin
    if IndexOfUnitRange(Temp, OutCount, AUnits[I]) < 0 then
    begin
      Temp[OutCount] := AUnits[I];
      Inc(OutCount);
    end;
  end;

  SetLength(Result, OutCount);
  for I := 0 to OutCount - 1 do
    Result[I] := Temp[I];
end;

procedure TControlGroupManager.RemoveUnitsFromGroupInternal(AGroupIndex: Integer;
  const AUnitsToRemove: TUnitIdArray);
var
  I, WriteIdx: Integer;
  GroupArr: TUnitIdArray;
begin
  if (not IsValidGroupIndex(AGroupIndex)) or (Length(AUnitsToRemove) = 0) then
    Exit;

  GroupArr := FGroups[AGroupIndex];
  if Length(GroupArr) = 0 then
    Exit;

  WriteIdx := 0;
  for I := 0 to Length(GroupArr) - 1 do
  begin
    if IndexOfUnit(AUnitsToRemove, GroupArr[I]) < 0 then
    begin
      if WriteIdx <> I then
        GroupArr[WriteIdx] := GroupArr[I];
      Inc(WriteIdx);
    end;
  end;

  if WriteIdx <> Length(GroupArr) then
  begin
    SetLength(GroupArr, WriteIdx);
    FGroups[AGroupIndex] := GroupArr;
  end;
end;

procedure TControlGroupManager.RemoveUnitsFromOtherGroups(
  AExcludeGroupIndex: Integer; const AUnitsToRemove: TUnitIdArray);
var
  G: Integer;
begin
  if Length(AUnitsToRemove) = 0 then
    Exit;
  for G := CONTROL_GROUP_MIN to CONTROL_GROUP_MAX do
  begin
    if G <> AExcludeGroupIndex then
      RemoveUnitsFromGroupInternal(G, AUnitsToRemove);
  end;
end;

procedure TControlGroupManager.ClearGroup(AGroupIndex: Integer);
begin
  if IsValidGroupIndex(AGroupIndex) then
    SetLength(FGroups[AGroupIndex], 0);
end;

procedure TControlGroupManager.ClearAll;
var
  G: Integer;
begin
  for G := CONTROL_GROUP_MIN to CONTROL_GROUP_MAX do
    SetLength(FGroups[G], 0);
  ResetDoubleTapState;
end;

procedure TControlGroupManager.ResetDoubleTapState;
begin
  FLastSelectedGroup := -1;
  FLastSelectTimestampMs := -1;
end;

procedure TControlGroupManager.Assign(AGroupIndex: Integer;
  const AUnits: TUnitIdArray);
begin
  if not IsValidGroupIndex(AGroupIndex) then
    Exit;
  FGroups[AGroupIndex] := DeduplicateUnits(AUnits);
end;

procedure TControlGroupManager.Add(AGroupIndex: Integer;
  const AUnits: TUnitIdArray);
var
  I, OldLen, NewLen: Integer;
  Dedup: TUnitIdArray;
begin
  if (not IsValidGroupIndex(AGroupIndex)) or (Length(AUnits) = 0) then
    Exit;

  Dedup := DeduplicateUnits(AUnits);
  OldLen := Length(FGroups[AGroupIndex]);
  NewLen := OldLen;
  SetLength(FGroups[AGroupIndex], OldLen + Length(Dedup));

  for I := 0 to Length(Dedup) - 1 do
  begin
    if IndexOfUnitRange(FGroups[AGroupIndex], NewLen, Dedup[I]) < 0 then
    begin
      FGroups[AGroupIndex][NewLen] := Dedup[I];
      Inc(NewLen);
    end;
  end;

  SetLength(FGroups[AGroupIndex], NewLen);
end;

procedure TControlGroupManager.StealAssign(AGroupIndex: Integer;
  const AUnits: TUnitIdArray);
var
  Dedup: TUnitIdArray;
begin
  if not IsValidGroupIndex(AGroupIndex) then
    Exit;
  Dedup := DeduplicateUnits(AUnits);
  RemoveUnitsFromOtherGroups(AGroupIndex, Dedup);
  FGroups[AGroupIndex] := Dedup;
end;

procedure TControlGroupManager.StealAdd(AGroupIndex: Integer;
  const AUnits: TUnitIdArray);
var
  Dedup: TUnitIdArray;
begin
  if (not IsValidGroupIndex(AGroupIndex)) or (Length(AUnits) = 0) then
    Exit;
  Dedup := DeduplicateUnits(AUnits);
  RemoveUnitsFromOtherGroups(AGroupIndex, Dedup);
  Add(AGroupIndex, Dedup);
end;

function TControlGroupManager.Select(AGroupIndex: Integer; ANowMs: Int64;
  out AShouldCenterCamera: Boolean): TUnitIdArray;
var
  Res: TControlGroupSelectResult;
begin
  Res := Select(AGroupIndex, ANowMs);
  AShouldCenterCamera := Res.ShouldCenterCamera;
  Result := Res.Units;
end;

function TControlGroupManager.Select(AGroupIndex: Integer;
  ANowMs: Int64): TControlGroupSelectResult;
var
  DeltaMs: Int64;
begin
  Result.GroupIndex := AGroupIndex;
  Result.Operation := cgoSelect;
  SetLength(Result.Units, 0);
  Result.IsDoubleTap := False;
  Result.ShouldCenterCamera := False;

  if not IsValidGroupIndex(AGroupIndex) then
  begin
    ResetDoubleTapState;
    Exit;
  end;

  Result.Units := GetGroupUnits(AGroupIndex);

  if (FLastSelectedGroup = AGroupIndex) and (FLastSelectTimestampMs >= 0) and
     (ANowMs >= FLastSelectTimestampMs) then
  begin
    DeltaMs := ANowMs - FLastSelectTimestampMs;
    if DeltaMs <= Int64(FDoubleTapWindowMs) then
    begin
      Result.IsDoubleTap := True;
      Result.ShouldCenterCamera := Length(Result.Units) > 0;
      // Consume the pair so a 3rd tap begins a fresh double-tap window
      ResetDoubleTapState;
      Exit;
    end;
  end;

  FLastSelectedGroup := AGroupIndex;
  FLastSelectTimestampMs := ANowMs;
end;

function TControlGroupManager.ApplyOperation(AGroupIndex: Integer;
  AOp: TControlGroupOp; const ACurrentSelection: TUnitIdArray;
  ANowMs: Int64): TControlGroupSelectResult;
begin
  Result.GroupIndex := AGroupIndex;
  Result.Operation := AOp;
  SetLength(Result.Units, 0);
  Result.IsDoubleTap := False;
  Result.ShouldCenterCamera := False;

  if not IsValidGroupIndex(AGroupIndex) then
    Exit;

  case AOp of
    cgoSelect:
      Result := Select(AGroupIndex, ANowMs);
    cgoAssign:
      begin
        Assign(AGroupIndex, ACurrentSelection);
        ResetDoubleTapState;
        Result.Units := GetGroupUnits(AGroupIndex);
      end;
    cgoAdd:
      begin
        Add(AGroupIndex, ACurrentSelection);
        ResetDoubleTapState;
        Result.Units := GetGroupUnits(AGroupIndex);
      end;
    cgoStealAssign:
      begin
        StealAssign(AGroupIndex, ACurrentSelection);
        ResetDoubleTapState;
        Result.Units := GetGroupUnits(AGroupIndex);
      end;
    cgoStealAdd:
      begin
        StealAdd(AGroupIndex, ACurrentSelection);
        ResetDoubleTapState;
        Result.Units := GetGroupUnits(AGroupIndex);
      end;
  else
    // cgoNone: return empty result
  end;
end;

procedure TControlGroupManager.RemoveUnitFromAllGroups(AUnitId: TInputUnitId);
var
  SingleArr: TUnitIdArray;
begin
  SetLength(SingleArr, 1);
  SingleArr[0] := AUnitId;
  RemoveUnitsFromAllGroups(SingleArr);
end;

procedure TControlGroupManager.RemoveUnitsFromAllGroups(
  const AUnitIds: TUnitIdArray);
var
  G: Integer;
begin
  if Length(AUnitIds) = 0 then
    Exit;
  for G := CONTROL_GROUP_MIN to CONTROL_GROUP_MAX do
    RemoveUnitsFromGroupInternal(G, AUnitIds);
end;

function TControlGroupManager.PruneMissingUnits(
  const AAliveUnitIds: TUnitIdArray): Integer;
var
  G, I, WriteIdx: Integer;
  GroupArr: TUnitIdArray;
begin
  Result := 0;
  for G := CONTROL_GROUP_MIN to CONTROL_GROUP_MAX do
  begin
    GroupArr := FGroups[G];
    if Length(GroupArr) = 0 then
      Continue;

    WriteIdx := 0;
    for I := 0 to Length(GroupArr) - 1 do
    begin
      if IndexOfUnit(AAliveUnitIds, GroupArr[I]) >= 0 then
      begin
        if WriteIdx <> I then
          GroupArr[WriteIdx] := GroupArr[I];
        Inc(WriteIdx);
      end
      else
        Inc(Result);
    end;

    if WriteIdx <> Length(GroupArr) then
    begin
      SetLength(GroupArr, WriteIdx);
      FGroups[G] := GroupArr;
    end;
  end;
end;

function TControlGroupManager.GetGroupUnits(AGroupIndex: Integer): TUnitIdArray;
var
  I, Len: Integer;
begin
  Result := nil;
  if not IsValidGroupIndex(AGroupIndex) then
    Exit;
  Len := Length(FGroups[AGroupIndex]);
  SetLength(Result, Len);
  for I := 0 to Len - 1 do
    Result[I] := FGroups[AGroupIndex][I];
end;

function TControlGroupManager.GetGroupCount(AGroupIndex: Integer): Integer;
begin
  if IsValidGroupIndex(AGroupIndex) then
    Result := Length(FGroups[AGroupIndex])
  else
    Result := 0;
end;

function TControlGroupManager.ContainsUnit(AGroupIndex: Integer;
  AUnitId: TInputUnitId): Boolean;
begin
  if IsValidGroupIndex(AGroupIndex) then
    Result := IndexOfUnit(FGroups[AGroupIndex], AUnitId) >= 0
  else
    Result := False;
end;

function TControlGroupManager.GetUnitGroupMask(AUnitId: TInputUnitId): Word;
var
  G: Integer;
begin
  Result := 0;
  for G := CONTROL_GROUP_MIN to CONTROL_GROUP_MAX do
  begin
    if IndexOfUnit(FGroups[G], AUnitId) >= 0 then
      Result := Result or Word(1 shl G);
  end;
end;

{ ============================================================================
  Smart Selection Filter Helpers & TIdleWorkerCycler
  ============================================================================ }

function MakeSelectableUnit(AUnitId: TInputUnitId; ATypeId: Integer;
  ARole: TUnitRole; AFlags: TUnitSelectionFlags;
  APosX, APosZ: Single; APriority: Integer): TSelectableUnitInfo;
begin
  Result.UnitId := AUnitId;
  Result.TypeId := ATypeId;
  Result.Role := ARole;
  Result.Flags := AFlags;
  Result.PosX := APosX;
  Result.PosZ := APosZ;
  Result.Priority := APriority;
end;

function ExtractUnitIds(const AUnits: TSelectableUnitArray): TUnitIdArray;
var
  I: Integer;
begin
  Result := nil;
  SetLength(Result, Length(AUnits));
  for I := 0 to Length(AUnits) - 1 do
    Result[I] := AUnits[I].UnitId;
end;

function FilterMilitaryUnits(const AUnits: TSelectableUnitArray;
  AAliveOnly: Boolean): TSelectableUnitArray;
var
  I, OutCount: Integer;
begin
  Result := nil;
  SetLength(Result, Length(AUnits));
  OutCount := 0;
  for I := 0 to Length(AUnits) - 1 do
  begin
    if IsMilitaryRole(AUnits[I].Role) and
       ((not AAliveOnly) or (usfAlive in AUnits[I].Flags)) then
    begin
      Result[OutCount] := AUnits[I];
      Inc(OutCount);
    end;
  end;
  SetLength(Result, OutCount);
end;

function FilterEconomicUnits(const AUnits: TSelectableUnitArray;
  AAliveOnly: Boolean): TSelectableUnitArray;
var
  I, OutCount: Integer;
begin
  Result := nil;
  SetLength(Result, Length(AUnits));
  OutCount := 0;
  for I := 0 to Length(AUnits) - 1 do
  begin
    if (AUnits[I].Role = urEconomic) and
       ((not AAliveOnly) or (usfAlive in AUnits[I].Flags)) then
    begin
      Result[OutCount] := AUnits[I];
      Inc(OutCount);
    end;
  end;
  SetLength(Result, OutCount);
end;

function FilterIdleWorkers(
  const AUnits: TSelectableUnitArray): TSelectableUnitArray;
var
  I, OutCount: Integer;
begin
  Result := nil;
  SetLength(Result, Length(AUnits));
  OutCount := 0;
  for I := 0 to Length(AUnits) - 1 do
  begin
    if (AUnits[I].Role = urEconomic) and
       (usfAlive in AUnits[I].Flags) and
       (usfIdle in AUnits[I].Flags) then
    begin
      Result[OutCount] := AUnits[I];
      Inc(OutCount);
    end;
  end;
  SetLength(Result, OutCount);
end;

function FilterIdleMilitary(
  const AUnits: TSelectableUnitArray): TSelectableUnitArray;
var
  I, OutCount: Integer;
begin
  Result := nil;
  SetLength(Result, Length(AUnits));
  OutCount := 0;
  for I := 0 to Length(AUnits) - 1 do
  begin
    if IsMilitaryRole(AUnits[I].Role) and
       (usfAlive in AUnits[I].Flags) and
       (usfIdle in AUnits[I].Flags) then
    begin
      Result[OutCount] := AUnits[I];
      Inc(OutCount);
    end;
  end;
  SetLength(Result, OutCount);
end;

function FilterOnScreenMilitary(
  const AUnits: TSelectableUnitArray): TSelectableUnitArray;
var
  I, OutCount: Integer;
begin
  Result := nil;
  SetLength(Result, Length(AUnits));
  OutCount := 0;
  for I := 0 to Length(AUnits) - 1 do
  begin
    if IsMilitaryRole(AUnits[I].Role) and
       (usfAlive in AUnits[I].Flags) and
       (usfOnScreen in AUnits[I].Flags) then
    begin
      Result[OutCount] := AUnits[I];
      Inc(OutCount);
    end;
  end;
  SetLength(Result, OutCount);
end;

function FilterUnitsByTypeId(const AUnits: TSelectableUnitArray;
  ATypeId: Integer; AAliveOnly: Boolean): TSelectableUnitArray;
var
  I, OutCount: Integer;
begin
  Result := nil;
  SetLength(Result, Length(AUnits));
  OutCount := 0;
  for I := 0 to Length(AUnits) - 1 do
  begin
    if (AUnits[I].TypeId = ATypeId) and
       ((not AAliveOnly) or (usfAlive in AUnits[I].Flags)) then
    begin
      Result[OutCount] := AUnits[I];
      Inc(OutCount);
    end;
  end;
  SetLength(Result, OutCount);
end;

function FilterUnitsByTypeIds(const AUnits: TSelectableUnitArray;
  const ATypeIds: array of Integer; AAliveOnly: Boolean): TSelectableUnitArray;
var
  I, J, OutCount: Integer;
  Matched: Boolean;
begin
  Result := nil;
  SetLength(Result, Length(AUnits));
  OutCount := 0;
  for I := 0 to Length(AUnits) - 1 do
  begin
    if AAliveOnly and (not (usfAlive in AUnits[I].Flags)) then
      Continue;

    Matched := False;
    for J := Low(ATypeIds) to High(ATypeIds) do
    begin
      if AUnits[I].TypeId = ATypeIds[J] then
      begin
        Matched := True;
        Break;
      end;
    end;

    if Matched then
    begin
      Result[OutCount] := AUnits[I];
      Inc(OutCount);
    end;
  end;
  SetLength(Result, OutCount);
end;

procedure PartitionMilitaryAndEconomic(const AUnits: TSelectableUnitArray;
  out AMilitary, AEconomic: TSelectableUnitArray; AAliveOnly: Boolean);
var
  I, MilCount, EcoCount: Integer;
begin
  SetLength(AMilitary, Length(AUnits));
  SetLength(AEconomic, Length(AUnits));
  MilCount := 0;
  EcoCount := 0;

  for I := 0 to Length(AUnits) - 1 do
  begin
    if AAliveOnly and (not (usfAlive in AUnits[I].Flags)) then
      Continue;

    if IsMilitaryRole(AUnits[I].Role) then
    begin
      AMilitary[MilCount] := AUnits[I];
      Inc(MilCount);
    end
    else if AUnits[I].Role = urEconomic then
    begin
      AEconomic[EcoCount] := AUnits[I];
      Inc(EcoCount);
    end;
  end;

  SetLength(AMilitary, MilCount);
  SetLength(AEconomic, EcoCount);
end;

function SmartPrioritizeCombatSelection(
  const AUnits: TSelectableUnitArray): TSelectableUnitArray;
var
  Mil, Eco: TSelectableUnitArray;
  I, OutCount: Integer;
begin
  PartitionMilitaryAndEconomic(AUnits, Mil, Eco, True);
  if Length(Mil) > 0 then
  begin
    Result := Mil;
    Exit;
  end;
  if Length(Eco) > 0 then
  begin
    Result := Eco;
    Exit;
  end;

  // Fallback: keep any alive non-military, non-economic entities (buildings/support)
  Result := nil;
  SetLength(Result, Length(AUnits));
  OutCount := 0;
  for I := 0 to Length(AUnits) - 1 do
  begin
    if usfAlive in AUnits[I].Flags then
    begin
      Result[OutCount] := AUnits[I];
      Inc(OutCount);
    end;
  end;
  SetLength(Result, OutCount);
end;

function SmartFilterSelection(const AUnits: TSelectableUnitArray;
  AMode: TSelectionFilterMode; ATypeId: Integer): TSelectableUnitArray;
var
  I, OutCount: Integer;
begin
  Result := nil;
  case AMode of
    sfmAll:
      begin
        SetLength(Result, Length(AUnits));
        OutCount := 0;
        for I := 0 to Length(AUnits) - 1 do
        begin
          if usfAlive in AUnits[I].Flags then
          begin
            Result[OutCount] := AUnits[I];
            Inc(OutCount);
          end;
        end;
        SetLength(Result, OutCount);
      end;
    sfmMilitaryOnly:
      Result := FilterMilitaryUnits(AUnits, True);
    sfmEconomicOnly:
      Result := FilterEconomicUnits(AUnits, True);
    sfmIdleWorkers:
      Result := FilterIdleWorkers(AUnits);
    sfmIdleMilitary:
      Result := FilterIdleMilitary(AUnits);
    sfmOnScreenMilitary:
      Result := FilterOnScreenMilitary(AUnits);
    sfmByTypeId:
      Result := FilterUnitsByTypeId(AUnits, ATypeId, True);
    sfmExcludeBuildings:
      begin
        SetLength(Result, Length(AUnits));
        OutCount := 0;
        for I := 0 to Length(AUnits) - 1 do
        begin
          if (usfAlive in AUnits[I].Flags) and (AUnits[I].Role <> urBuilding) then
          begin
            Result[OutCount] := AUnits[I];
            Inc(OutCount);
          end;
        end;
        SetLength(Result, OutCount);
      end;
    sfmSmartCombatPriority:
      Result := SmartPrioritizeCombatSelection(AUnits);
  else
    SetLength(Result, 0);
  end;
end;

function CollectDistinctTypeIds(const AUnits: TSelectableUnitArray): TTypeIdArray;
var
  I, J, Count: Integer;
  Found: Boolean;
begin
  Result := nil;
  SetLength(Result, Length(AUnits));
  Count := 0;
  for I := 0 to Length(AUnits) - 1 do
  begin
    if not (usfAlive in AUnits[I].Flags) then
      Continue;

    Found := False;
    for J := 0 to Count - 1 do
    begin
      if Result[J] = AUnits[I].TypeId then
      begin
        Found := True;
        Break;
      end;
    end;

    if not Found then
    begin
      Result[Count] := AUnits[I].TypeId;
      Inc(Count);
    end;
  end;
  SetLength(Result, Count);
end;

function CycleSubgroupTypeId(const AUnits: TSelectableUnitArray;
  ACurrentTypeId: Integer; AForward: Boolean): Integer;
var
  Types: TTypeIdArray;
  I, CurIdx, NextIdx: Integer;
begin
  Result := -1;
  Types := CollectDistinctTypeIds(AUnits);
  if Length(Types) = 0 then
    Exit;

  CurIdx := -1;
  for I := 0 to Length(Types) - 1 do
  begin
    if Types[I] = ACurrentTypeId then
    begin
      CurIdx := I;
      Break;
    end;
  end;

  if CurIdx < 0 then
  begin
    if AForward then
      Result := Types[0]
    else
      Result := Types[Length(Types) - 1];
    Exit;
  end;

  if AForward then
    NextIdx := (CurIdx + 1) mod Length(Types)
  else
    NextIdx := (CurIdx - 1 + Length(Types)) mod Length(Types);

  Result := Types[NextIdx];
end;

{ TIdleWorkerCycler }

constructor TIdleWorkerCycler.Create;
begin
  inherited Create;
  Reset;
end;

procedure TIdleWorkerCycler.Reset;
begin
  FLastUnitId := 0;
  FHasLast := False;
end;

function TIdleWorkerCycler.NextIdleWorker(const AUnits: TSelectableUnitArray;
  out ASelectedUnit: TSelectableUnitInfo): Boolean;
var
  IdleList: TSelectableUnitArray;
  I, BestIdx, MinIdx: Integer;
begin
  Result := False;
  ASelectedUnit := MakeSelectableUnit(0, 0, urUnknown, []);

  IdleList := FilterIdleWorkers(AUnits);
  if Length(IdleList) = 0 then
  begin
    Reset;
    Exit;
  end;

  // Deterministic wrap-around cycling by ascending UnitId so list shuffles
  // or unit deaths/additions never cause stuck or skipped idle peasants.
  MinIdx := 0;
  BestIdx := -1;
  for I := 0 to Length(IdleList) - 1 do
  begin
    if IdleList[I].UnitId < IdleList[MinIdx].UnitId then
      MinIdx := I;

    if FHasLast and (IdleList[I].UnitId > FLastUnitId) then
    begin
      if (BestIdx < 0) or (IdleList[I].UnitId < IdleList[BestIdx].UnitId) then
        BestIdx := I;
    end;
  end;

  if BestIdx < 0 then
    BestIdx := MinIdx;

  ASelectedUnit := IdleList[BestIdx];
  FLastUnitId := ASelectedUnit.UnitId;
  FHasLast := True;
  Result := True;
end;

{ ============================================================================
  TCameraBookmarkManager
  ============================================================================ }

constructor TCameraBookmarkManager.Create;
begin
  inherited Create;
  ClearAll;
end;

procedure TCameraBookmarkManager.ClearAll;
var
  I: Integer;
begin
  for I := 1 to CAMERA_BOOKMARK_COUNT do
  begin
    FSlots[I].Defined := False;
    FSlots[I].TargetX := 0.0;
    FSlots[I].TargetY := 0.0;
    FSlots[I].TargetZ := 0.0;
    FSlots[I].Height := 0.0;
    FSlots[I].YawDeg := 0.0;
  end;
end;

function TCameraBookmarkManager.ClearSlot(ASlotIndex: Integer): Boolean;
begin
  Result := (ASlotIndex >= 1) and (ASlotIndex <= CAMERA_BOOKMARK_COUNT);
  if Result then
  begin
    FSlots[ASlotIndex].Defined := False;
    FSlots[ASlotIndex].TargetX := 0.0;
    FSlots[ASlotIndex].TargetY := 0.0;
    FSlots[ASlotIndex].TargetZ := 0.0;
    FSlots[ASlotIndex].Height := 0.0;
    FSlots[ASlotIndex].YawDeg := 0.0;
  end;
end;

function TCameraBookmarkManager.SaveBookmark(ASlotIndex: Integer;
  ATargetX, ATargetY, ATargetZ, AHeight, AYawDeg: Double): Boolean;
begin
  Result := (ASlotIndex >= 1) and (ASlotIndex <= CAMERA_BOOKMARK_COUNT);
  if Result then
  begin
    FSlots[ASlotIndex].Defined := True;
    FSlots[ASlotIndex].TargetX := ATargetX;
    FSlots[ASlotIndex].TargetY := ATargetY;
    FSlots[ASlotIndex].TargetZ := ATargetZ;
    FSlots[ASlotIndex].Height := AHeight;
    FSlots[ASlotIndex].YawDeg := AYawDeg;
  end;
end;

function TCameraBookmarkManager.RecallBookmark(ASlotIndex: Integer;
  out ABookmark: TCameraBookmarkSlot): Boolean;
begin
  ABookmark.Defined := False;
  ABookmark.TargetX := 0.0;
  ABookmark.TargetY := 0.0;
  ABookmark.TargetZ := 0.0;
  ABookmark.Height := 0.0;
  ABookmark.YawDeg := 0.0;

  Result := (ASlotIndex >= 1) and (ASlotIndex <= CAMERA_BOOKMARK_COUNT) and
            FSlots[ASlotIndex].Defined;
  if Result then
    ABookmark := FSlots[ASlotIndex];
end;

function TCameraBookmarkManager.IsDefined(ASlotIndex: Integer): Boolean;
begin
  Result := (ASlotIndex >= 1) and (ASlotIndex <= CAMERA_BOOKMARK_COUNT) and
            FSlots[ASlotIndex].Defined;
end;

{ ============================================================================
  Built-in Deterministic Self-Test Suite
  ============================================================================ }

function RunModernInputSelfTest(out AReport: AnsiString): Boolean;
var
  Passed, Failed: Integer;

  procedure Check(ACondition: Boolean; const AName: AnsiString);
  begin
    if ACondition then
      Inc(Passed)
    else
    begin
      Inc(Failed);
      AReport := AReport + 'FAIL: ' + AName + #13#10;
    end;
  end;

  function MakeIdArr(const AIds: array of TInputUnitId): TUnitIdArray;
  var
    I: Integer;
  begin
    Result := nil;
    SetLength(Result, Length(AIds));
    for I := 0 to Length(AIds) - 1 do
      Result[I] := AIds[I];
  end;

  function IdArrEquals(const A: TUnitIdArray;
    const B: array of TInputUnitId): Boolean;
  var
    I: Integer;
  begin
    Result := Length(A) = Length(B);
    if not Result then
      Exit;
    for I := 0 to Length(A) - 1 do
    begin
      if A[I] <> B[I] then
      begin
        Result := False;
        Exit;
      end;
    end;
  end;

var
  ChordA, ChordB: THotkeyChord;
  MapA, MapB: THotkeyMap;
  ConflictAct: THotkeyAction;
  ConflictSlot: THotkeySlot;
  Conflicts: THotkeyConflictArray;
  Ini: TMemIniFile;
  Lines: TStringList;
  CG: TControlGroupManager;
  SelRes: TControlGroupSelectResult;
  GroupIdx: Integer;
  Op: TControlGroupOp;
  ShouldCenter: Boolean;
  Units, Mil, Eco, Filtered: TSelectableUnitArray;
  Cycler: TIdleWorkerCycler;
  PickedWorker: TSelectableUnitInfo;
  TypeId: Integer;
  Bookmarks: TCameraBookmarkManager;
  SlotData: TCameraBookmarkSlot;
  BookmarkIdx: Integer;
begin
  Passed := 0;
  Failed := 0;
  AReport := '';

  { 1. Chord parsing & formatting }
  Check(TryParseChord('Ctrl+Shift+A', ChordA), 'Parse Ctrl+Shift+A');
  Check((ChordA.VirtualKey = INPUT_VK_A) and
        (ChordA.Modifiers = [hmCtrl, hmShift]), 'Chord Ctrl+Shift+A fields');
  Check(ChordToString(ChordA) = 'Ctrl+Shift+A', 'Format Ctrl+Shift+A');

  Check(TryParseChord('  control + alt + escape ', ChordA), 'Parse alias Control+Alt+Escape');
  Check((ChordA.VirtualKey = VK_ESCAPE) and
        (ChordA.Modifiers = [hmCtrl, hmAlt]), 'Alias Control+Alt+Escape fields');
  Check(ChordToString(ChordA) = 'Ctrl+Alt+Esc', 'Format Ctrl+Alt+Esc');

  Check(TryParseChord('.', ChordA) and (ChordA.VirtualKey = INPUT_VK_OEM_PERIOD),
        'Parse period shortcut');
  Check(TryParseChord('Period', ChordB) and ChordsEqual(ChordA, ChordB),
        'Period alias matches dot');
  Check(TryParseChord('None', ChordA) and IsChordEmpty(ChordA), 'Parse None');
  Check(not TryParseChord('Ctrl+', ChordA), 'Reject trailing plus');
  Check(not TryParseChord('BogusKeyName123', ChordA), 'Reject invalid key');
  Check(not TryParseChord('A+Ctrl', ChordA), 'Reject modifier after key');

  { 2. Built-in Classic & Modern QWER Grid presets + context matching }
  MapA := THotkeyMap.Create(hpClassic);
  MapB := THotkeyMap.Create(hpModernGrid);
  try
    Check(MapA.Preset = hpClassic, 'Classic preset active');
    Check(not MapA.HasConflicts(False), 'Classic preset has 0 conflicts');
    Check(ChordsEqual(MapA.GetChord(haIdlePeasant),
          MakeChord(INPUT_VK_P, [hmCtrl])), 'Classic IdlePeasant = Ctrl+P');
    Check(ChordsEqual(MapA.GetChord(haSelectAllMilitary),
          MakeChord(INPUT_VK_M, [hmCtrl])), 'Classic SelectAllMilitary = Ctrl+M');

    Check(MapB.Preset = hpModernGrid, 'ModernGrid preset active');
    Check(not MapB.HasConflicts(False), 'ModernGrid preset has 0 conflicts');
    Check(ChordsEqual(MapB.GetChord(haIdlePeasant),
          MakeChord(INPUT_VK_OEM_PERIOD, [])), 'ModernGrid IdlePeasant = Period');
    Check(ChordsEqual(MapB.GetChord(haOpenBuildMenu),
          MakeChord(INPUT_VK_Q, [])), 'ModernGrid OpenBuildMenu = Q');
    Check(ChordsEqual(MapB.GetChord(haBuildGridRow1Col1),
          MakeChord(INPUT_VK_Q, [])), 'ModernGrid BuildGridRow1Col1 = Q');
    Check(ChordsEqual(MapB.GetChord(haBuildGridRow3Col4),
          MakeChord(INPUT_VK_V, [])), 'ModernGrid BuildGridRow3Col4 = V');

    // Context resolution: 'A' is AttackMove in hcUnitCommand, BuildGridRow2Col1 in hcBuildMenu
    Check(MapB.MatchKey(INPUT_VK_A, [], hcUnitCommand) = haAttackMove,
          'Context hcUnitCommand resolves A -> AttackMove');
    Check(MapB.MatchKey(INPUT_VK_A, [], hcBuildMenu) = haBuildGridRow2Col1,
          'Context hcBuildMenu resolves A -> BuildGridRow2Col1');
    // Global hotkeys still resolve while in build menu
    Check(MapB.MatchKey(INPUT_VK_OEM_PERIOD, [], hcBuildMenu) = haIdlePeasant,
          'Global IdlePeasant resolves while in hcBuildMenu');

    // Bookmark action helpers
    Check(IsCameraBookmarkRecallAction(haCameraBookmarkRecall3, BookmarkIdx) and
          (BookmarkIdx = 3), 'Bookmark recall slot 3 helper');
    Check(IsCameraBookmarkSaveAction(haCameraBookmarkSave8, BookmarkIdx) and
          (BookmarkIdx = 8), 'Bookmark save slot 8 helper');

    { 3. Conflict detection & resolution }
    // Attempting to bind haStop to 'A' with AllowConflict=False must fail
    Check(not MapB.Bind(haStop, MakeChord(INPUT_VK_A, []), False),
          'Reject conflicting bind when AllowConflict=False');
    Check(MapB.FindConflictingAction(haStop, MakeChord(INPUT_VK_A, []),
          ConflictAct, ConflictSlot, False) and
          (ConflictAct = haAttackMove) and (ConflictSlot = hsPrimary),
          'FindConflictingAction detects haAttackMove');

    // AllowConflict=True stores binding and FindConflicts reports it
    Check(MapB.Bind(haStop, MakeChord(INPUT_VK_A, []), True),
          'Allow conflicting bind when AllowConflict=True');
    Conflicts := MapB.FindConflicts(False);
    Check(Length(Conflicts) = 1, 'Exactly 1 conflict reported');
    Check(MapB.ResolveConflictsByUnbinding(haStop, MakeChord(INPUT_VK_A, []), False) = 1,
          'ResolveConflictsByUnbinding clears 1 conflicting action');
    Check(IsChordEmpty(MapB.GetChord(haAttackMove)),
          'Conflicting action haAttackMove unbound');
    Check(not MapB.HasConflicts(False), '0 conflicts after resolution');

    // Global action conflicting with non-global context
    MapB.ApplyPreset(hpModernGrid);
    Check(MapB.FindConflictingAction(haIdlePeasant, MakeChord(INPUT_VK_A, []),
          ConflictAct, ConflictSlot, False),
          'Global chord conflicts with unit-command/build-menu chord');

    { 4. [Hotkeys] INI round-trip persistence }
    MapA.ApplyPreset(hpModernGrid);
    MapA.DoubleTapWindowMs := 420;
    MapA.Bind(haAttackMove, MakeChord(INPUT_VK_T, [hmAlt]), True);
    MapA.BindSecondary(haIdlePeasant, MakeChord(VK_F9, []), True);
    MapA.Unbind(haGuard, hsPrimary);

    Ini := TMemIniFile.Create('');
    Lines := TStringList.Create;
    try
      MapA.SaveToIni(Ini, MODERN_INPUT_INI_SECTION, True);
      Ini.GetStrings(Lines);
      Ini.Clear;
      Ini.SetStrings(Lines);

      MapB.ApplyPreset(hpClassic);
      MapB.DoubleTapWindowMs := 250;
      Check(MapB.LoadFromIni(Ini, MODERN_INPUT_INI_SECTION), 'LoadFromIni succeeds');
      Check(MapB.Preset = hpCustom, 'Loaded customized map has Preset=Custom');
      Check(MapB.DoubleTapWindowMs = 420, 'DoubleTapWindowMs round-trips');
      Check(ChordsEqual(MapB.GetChord(haAttackMove),
            MakeChord(INPUT_VK_T, [hmAlt])), 'Remapped AttackMove round-trips');
      Check(ChordsEqual(MapB.GetChord(haIdlePeasant, hsSecondary),
            MakeChord(VK_F9, [])), 'Secondary IdlePeasant chord round-trips');
      Check(IsChordEmpty(MapB.GetChord(haGuard)), 'Unbound haGuard round-trips as empty');

      // Partial INI override: Preset=ModernGrid + single key override
      Ini.Clear;
      Ini.WriteString(MODERN_INPUT_INI_SECTION, 'Preset', 'ModernGrid');
      Ini.WriteString(MODERN_INPUT_INI_SECTION, 'IdlePeasant', 'F10');
      Check(MapB.LoadFromIni(Ini, MODERN_INPUT_INI_SECTION), 'Partial INI load succeeds');
      Check(ChordsEqual(MapB.GetChord(haIdlePeasant), MakeChord(VK_F10, [])),
            'Partial INI override applied');
      Check(ChordsEqual(MapB.GetChord(haBuildGridRow1Col1), MakeChord(INPUT_VK_Q, [])),
            'Partial INI preserved ModernGrid baseline');
    finally
      Lines.Free;
      Ini.Free;
    end;
  finally
    MapA.Free;
    MapB.Free;
  end;

  { 5. TControlGroupManager: Assign, Add, StealAssign, StealAdd, Double-Tap, Pruning }
  Check(DecodeControlGroupKey(INPUT_VK_1, [], GroupIdx, Op) and
        (GroupIdx = 1) and (Op = cgoSelect), 'Decode 1 -> Select');
  Check(DecodeControlGroupKey(INPUT_VK_1, [hmCtrl], GroupIdx, Op) and
        (GroupIdx = 1) and (Op = cgoAssign), 'Decode Ctrl+1 -> Assign');
  Check(DecodeControlGroupKey(INPUT_VK_1, [hmShift], GroupIdx, Op) and
        (GroupIdx = 1) and (Op = cgoAdd), 'Decode Shift+1 -> Add');
  Check(DecodeControlGroupKey(INPUT_VK_2, [hmAlt], GroupIdx, Op) and
        (GroupIdx = 2) and (Op = cgoStealAssign), 'Decode Alt+2 -> StealAssign');
  Check(DecodeControlGroupKey(INPUT_VK_3, [hmAlt, hmShift], GroupIdx, Op) and
        (GroupIdx = 3) and (Op = cgoStealAdd), 'Decode Alt+Shift+3 -> StealAdd');
  Check(DecodeControlGroupKey(INPUT_VK_0, [hmCtrl], GroupIdx, Op) and
        (GroupIdx = 0) and (Op = cgoAssign), 'Decode Ctrl+0 -> Group 0');

  CG := TControlGroupManager.Create(300);
  try
    // Ctrl+1 Assign with duplicates
    CG.Assign(1, MakeIdArr([101, 102, 103, 102]));
    Check(IdArrEquals(CG.GetGroupUnits(1), [101, 102, 103]),
          'Assign deduplicates units');

    // Shift+1 Add
    CG.Add(1, MakeIdArr([103, 104]));
    Check(IdArrEquals(CG.GetGroupUnits(1), [101, 102, 103, 104]),
          'Add appends unique units');

    // Alt+2 StealAssign steals 102, 103 from Group 1
    CG.StealAssign(2, MakeIdArr([102, 103, 201]));
    Check(IdArrEquals(CG.GetGroupUnits(1), [101, 104]),
          'StealAssign removed stolen units from Group 1');
    Check(IdArrEquals(CG.GetGroupUnits(2), [102, 103, 201]),
          'StealAssign populated Group 2');

    // Alt+Shift+3 StealAdd steals 104 from Group 1 and 201 from Group 2 while keeping 301
    CG.Assign(3, MakeIdArr([301]));
    CG.StealAdd(3, MakeIdArr([104, 201]));
    Check(IdArrEquals(CG.GetGroupUnits(1), [101]),
          'StealAdd removed 104 from Group 1');
    Check(IdArrEquals(CG.GetGroupUnits(2), [102, 103]),
          'StealAdd removed 201 from Group 2');
    Check(IdArrEquals(CG.GetGroupUnits(3), [301, 104, 201]),
          'StealAdd preserved 301 and appended stolen units');

    // Group membership bitmask
    CG.Add(4, MakeIdArr([101]));
    Check(CG.GetUnitGroupMask(101) = ((1 shl 1) or (1 shl 4)),
          'GetUnitGroupMask matches Groups 1 and 4');

    // Double-tap center-camera detection (window = 300 ms)
    SelRes := CG.Select(1, 1000);
    Check((not SelRes.IsDoubleTap) and (not SelRes.ShouldCenterCamera) and
          IdArrEquals(SelRes.Units, [101]), 'First tap selects without centering');

    SelRes := CG.Select(1, 1250);
    Check(SelRes.IsDoubleTap and SelRes.ShouldCenterCamera,
          'Second tap within 300ms triggers center camera');

    // Third rapid tap starts fresh window (does not immediately center again)
    SelRes := CG.Select(1, 1300);
    Check((not SelRes.IsDoubleTap) and (not SelRes.ShouldCenterCamera),
          'Third tap starts new window');

    // Tap after window expires (> 300ms) does not center
    SelRes := CG.Select(1, 1700);
    Check((not SelRes.IsDoubleTap) and (not SelRes.ShouldCenterCamera),
          'Tap outside DoubleTapWindowMs does not center');

    // Switching to another group within window does not center
    CG.Select(2, 1800, ShouldCenter);
    Check(not ShouldCenter, 'Switching group does not trigger double-tap');

    // Empty group double-tap sets IsDoubleTap=True but ShouldCenterCamera=False
    CG.Select(9, 2000);
    SelRes := CG.Select(9, 2100);
    Check(SelRes.IsDoubleTap and (not SelRes.ShouldCenterCamera),
          'Empty group never requests camera center');

    // Unit death pruning
    CG.RemoveUnitFromAllGroups(101);
    Check((CG.GetGroupCount(1) = 0) and (CG.GetGroupCount(4) = 0),
          'RemoveUnitFromAllGroups clears dead unit across groups');
    Check(CG.PruneMissingUnits(MakeIdArr([102, 301])) = 3,
          'PruneMissingUnits removes 3 dead units (103, 104, 201)');
    Check(IdArrEquals(CG.GetGroupUnits(2), [102]) and
          IdArrEquals(CG.GetGroupUnits(3), [301]),
          'PruneMissingUnits preserves surviving units');

    // Unified ApplyOperation dispatcher (DecodeControlGroupKey -> ApplyOperation)
    SelRes := CG.ApplyOperation(5, cgoStealAssign, MakeIdArr([102, 501]), 2500);
    Check((SelRes.Operation = cgoStealAssign) and (not CG.ContainsUnit(2, 102)) and
          IdArrEquals(SelRes.Units, [102, 501]),
          'ApplyOperation cgoStealAssign steals 102 from Group 2 into Group 5');
    SelRes := CG.ApplyOperation(5, cgoSelect, MakeIdArr([]), 2600);
    Check((not SelRes.ShouldCenterCamera) and IdArrEquals(SelRes.Units, [102, 501]),
          'ApplyOperation first cgoSelect returns Group 5 without centering');
    SelRes := CG.ApplyOperation(5, cgoSelect, MakeIdArr([]), 2750);
    Check(SelRes.IsDoubleTap and SelRes.ShouldCenterCamera,
          'ApplyOperation second cgoSelect within window centers camera');
  finally
    CG.Free;
  end;

  { 6. Smart Selection Filters & Idle Worker Cycler }
  SetLength(Units, 7);
  Units[0] := MakeSelectableUnit(10, 1, urEconomic, [usfAlive, usfIdle]);               // Idle worker A
  Units[1] := MakeSelectableUnit(20, 1, urEconomic, [usfAlive]);                        // Busy worker
  Units[2] := MakeSelectableUnit(30, 1, urEconomic, [usfAlive, usfIdle]);               // Idle worker B
  Units[3] := MakeSelectableUnit(40, 2, urMilitary, [usfAlive, usfOnScreen, usfIdle]);  // Musketeer (idle, on-screen)
  Units[4] := MakeSelectableUnit(50, 3, urMilitary, [usfAlive, usfCavalry]);            // Hussar (busy, off-screen)
  Units[5] := MakeSelectableUnit(60, 2, urMilitary, []);                                // Dead musketeer
  Units[6] := MakeSelectableUnit(70, 9, urBuilding, [usfAlive]);                        // Barracks

  PartitionMilitaryAndEconomic(Units, Mil, Eco, True);
  Check(IdArrEquals(ExtractUnitIds(Mil), [40, 50]), 'Partition military (alive only)');
  Check(IdArrEquals(ExtractUnitIds(Eco), [10, 20, 30]), 'Partition economic (alive only)');

  Filtered := FilterIdleWorkers(Units);
  Check(IdArrEquals(ExtractUnitIds(Filtered), [10, 30]), 'FilterIdleWorkers');

  Filtered := FilterIdleMilitary(Units);
  Check(IdArrEquals(ExtractUnitIds(Filtered), [40]), 'FilterIdleMilitary');

  Filtered := FilterOnScreenMilitary(Units);
  Check(IdArrEquals(ExtractUnitIds(Filtered), [40]), 'FilterOnScreenMilitary');

  Filtered := FilterUnitsByTypeId(Units, 2, True);
  Check(IdArrEquals(ExtractUnitIds(Filtered), [40]), 'FilterUnitsByTypeId (alive)');

  Filtered := FilterUnitsByTypeId(Units, 2, False);
  Check(IdArrEquals(ExtractUnitIds(Filtered), [40, 60]), 'FilterUnitsByTypeId (include dead)');

  // Smart combat prioritization: mixed box -> military only
  Filtered := SmartFilterSelection(Units, sfmSmartCombatPriority);
  Check(IdArrEquals(ExtractUnitIds(Filtered), [40, 50]),
        'SmartCombatPriority selects military from mixed box');

  // Workers + Building box -> workers only
  SetLength(Eco, 2);
  Eco[0] := Units[0];
  Eco[1] := Units[6];
  Filtered := SmartPrioritizeCombatSelection(Eco);
  Check(IdArrEquals(ExtractUnitIds(Filtered), [10]),
        'SmartCombatPriority selects workers over buildings');

  // Subgroup TypeId cycling (alive types in order: 1, 2, 3, 9)
  TypeId := CycleSubgroupTypeId(Units, -1, True);
  Check(TypeId = 1, 'CycleSubgroup first type = 1');
  TypeId := CycleSubgroupTypeId(Units, 1, True);
  Check(TypeId = 2, 'CycleSubgroup next type = 2');
  TypeId := CycleSubgroupTypeId(Units, 1, False);
  Check(TypeId = 9, 'CycleSubgroup prev wraps to 9');

  // Idle Worker Cycler round-robin & dynamic state change
  Cycler := TIdleWorkerCycler.Create;
  try
    Check(Cycler.NextIdleWorker(Units, PickedWorker) and (PickedWorker.UnitId = 10),
          'IdleWorkerCycler 1st -> unit 10');
    Check(Cycler.NextIdleWorker(Units, PickedWorker) and (PickedWorker.UnitId = 30),
          'IdleWorkerCycler 2nd -> unit 30');
    Check(Cycler.NextIdleWorker(Units, PickedWorker) and (PickedWorker.UnitId = 10),
          'IdleWorkerCycler 3rd wraps -> unit 10');

    // Make unit 30 busy -> next press keeps returning only remaining idle worker (10)
    Units[2].Flags := [usfAlive];
    Check(Cycler.NextIdleWorker(Units, PickedWorker) and (PickedWorker.UnitId = 10),
          'IdleWorkerCycler skips worker that became busy');
  finally
    Cycler.Free;
  end;

  { 7. Camera Bookmark Manager }
  Bookmarks := TCameraBookmarkManager.Create;
  try
    Check(not Bookmarks.IsDefined(1), 'Bookmark 1 initially undefined');
    Check(Bookmarks.SaveBookmark(1, 120.5, 10.0, -340.25, 650.0, 45.0),
          'SaveBookmark slot 1');
    Check(Bookmarks.RecallBookmark(1, SlotData) and SlotData.Defined and
          (Abs(SlotData.TargetX - 120.5) < 1.0e-6) and
          (Abs(SlotData.Height - 650.0) < 1.0e-6),
          'RecallBookmark slot 1');
    Check(not Bookmarks.SaveBookmark(0, 0, 0, 0), 'Reject invalid slot 0');
    Check(not Bookmarks.SaveBookmark(9, 0, 0, 0), 'Reject invalid slot 9');
    Check(Bookmarks.ClearSlot(1) and (not Bookmarks.IsDefined(1)),
          'ClearSlot clears bookmark 1');
  finally
    Bookmarks.Free;
  end;

  Result := (Failed = 0) and (Passed > 0);
  if Result then
    AReport := 'XInputModern Self-Test PASSED (' + IntToStr(Passed) + ' checks).'
  else
    AReport := 'XInputModern Self-Test FAILED (' + IntToStr(Passed) +
               ' passed, ' + IntToStr(Failed) + ' failed):' + #13#10 + AReport;
end;

function RunModernInputSelfTest: Boolean;
var
  Report: AnsiString;
begin
  Result := RunModernInputSelfTest(Report);
end;

end.
