unit XDMScript;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, StdCtrls, ExtCtrls, ComCtrls, Menus, Buttons,
  Dialogs, SyncObjs, OSWPersistentClasses, OSWSerializer, OSWTexture, OSWGui, XDecal, XLODActor, dsBase, dsProgram,
  XStateMachine, XStateMachineLibrary, XGameObject, XDateTimeManager, XTrackNode, XGroup, XCameraTrack, XPlayer,
  XAIRegion, XEnvironment, XTrigger, XProject, XQueryMachine, dsTypeArray, dsManager, dsTypeClass, OSWVectorTypes;

type
  TXDMScript = class;
  TXSerialPostInfo = class;
  TXSerialProcInfo = class;
  TXSerialProcList = class;
  TScriptThread = class;

  { InstanceSize 256 }
  TXDMScript = class(TDSManager)
  public
    FProject: TXProject; // +4C
    FPad50: array[0..175] of Byte; // +50
    constructor Create(const S: string; AValue: TDSOptions; AValue2: TDSBaseObject); override; // @008605E0
    function CreateFunction(const S: string; P: Pointer): TDSFunction; override; // @00864E48
    destructor Destroy; override; // @00860788
    function GetOrCreateLockThread: TCriticalSection; // @0085FCA4
    procedure DestroyLockThread; // @0085FCCC
    function GetOrCreateGlobalMachine: TXStateMachine; // @0085FCE0
    function GetOrCreateGlobalState: TXBaseState; // @0085FD30
    procedure DestroyGlobalMachine; // @0085FDA0
    procedure SetProject(Value: TXProject); // @0085FDC4
    function GetTagObject: TObject; // @0085FDC8
    function GetIsPlayerObject: Boolean; // @0085FDD8
    function GetIsTriggerObject: Boolean; // @0085FDFC
    function GetIsGUIBaseControl: Boolean; // @0085FE20
    function GetDateTimeManager: TXDateTimeManager; // @0085FE44
    function GetPlayers: TXPlayers; // @0085FE4C
    function GetTriggerManager: TXTriggerManager; // @0085FE5C
    function GetAIRegionManager: TXAIRegionManager; // @0085FE70
    function GetCameraTrackList: TXCameraTrackList; // @0085FE84
    function GetEnvironment: TXEnvironment; // @0085FE98
    function GetQueryMachine: TXQueryMachine; // @0085FED8
    function GetMachineLibrary: TXStateMachineLibrary; // @0085FF0C
    function GetGroupByInfo(const PlayerName, GroupName: string): TXGroup; // @0085FF34
    function GetQueryMachineResultsByHandle(Index: Integer): TXResults; // @0085FF70
    function GetQueryMachineQueriesByHandle(Index: Integer): TXQueries; // @0085FFB8
    function GetQueryMachineResultByHandle(Index: Integer): TXResult; // @00860000
    function GetQueryMachineQueryByHandle(Index: Integer): TXQuery; // @00860048
    function GetStateMachineByHandle(Index: Integer): TXStateMachine; // @00860090
    function GetStateByHandle(Index: Integer): TXBaseState; // @008600D8
    function GetGameObjectByHandle(Index: Integer): TXGameObject; // @00860120
    function GetGroupByHandle(Handle: Integer): TXGroup; // @00860168
    function GetPlayerByHandle(Index: Integer): TXPlayer; // @00860210
    function GetElementByHandle(Handle: Integer): TOSWBaseGuiControl; // @00860258
    function GetDetectElementByHandle(Handle: Integer): TOSWBaseGuiControl; // @00860300
    function GetAIRegionByHandle(Index: Integer): TXAIRegion; // @008603AC
    function GetDecalByHandle(Index: Integer): TXDecal; // @008603F4
    function GetTrackNodeByHandle(Index: Integer): TXTrackNode; // @0086043C
    function GetLODActorByHandle(Index: Integer): TXLODActor; // @00860484
    function GetParserStructByHandle(Index: Integer): TOSWParserStruct; // @008604CC
    function GetLibMaterialByHandle(Index: Integer): TOSWLibMaterial; // @00860514
    function CompileOptions(ADebug, ARange: Boolean): TDSOptions; // @00860598
    function CompileCode(const Code: string; Options: TDSOptions): TDSProgram; // @008605CC
    procedure RegisterUnits; // @00860910
    procedure ReloadGlobal(S: string); // @00860B10
    function DoParseKeyIndices(const S: string; var AName, S2: string; var First: Integer): Integer; // @00860D2C
    function GetParseLengthOfArray(Index, Index2: Integer): Integer; // @008611EC
    function GetParseLowOfArray(Index, Index2: Integer): Integer; // @008611FC
    function GetParseHighOfArray(Index, Index2: Integer): Integer; // @00861208
    function IsParseArray(const S: string): Boolean; // @00861214
    function GetTypeBase(const AName: string; Context: TDSTypeClass): TDSTypeBase; // @00861280
    function GetOrCreateTypeBase(const S: string; AValue: TDSTypeClass): TDSTypeBase; // @008612B0
    procedure LoadGlobalFromMods(Value, Value2, Value3: Boolean); // @008614FC
    procedure LoadGlobal(AParserEx: TOSWParserEx; Value, Value2, Value3, Value4, Value5: Boolean); overload; // @00861684
    procedure LoadGlobal(const Path: string; Reload: Boolean); overload; // @00861E6C
    procedure CleanGlobal; // @00862064
    procedure LoadFrameworkFromMods(const S: string; AParserStruct: TOSWParserStruct); // @008621FC
    procedure LoadFramework(Node: TOSWParserStruct; Reload: Boolean); // @00862A48
    procedure CompileFramework(Reload, Value, ADebug, ARange: Boolean); // @00863090
    procedure CleanFrameworkProgram(Full: Boolean); // @008634F0
    procedure CleanFrameworkCode; // @008636C8
    procedure CleanFramework(Full: Boolean); // @008637A0
    procedure SetFrameworkCode(const Value: string); // @008637B4
    procedure SaveFrameworkCode(S: string); // @00863938
    procedure CleanFrameworkInvalidObjects; // @00863CB8
    function IsGlobalType(AValue: TDSTypeBase): Boolean; // @008642B0
    procedure RemGlobalSubTypes(AValue: TDSTypeBase); // @008642F0
    procedure AddGlobalSubTypes(AValue: TDSTypeBase); // @0086431C
    procedure VariableSaveToParser(AValue, AValue2: Integer); // @0086434C ?
    procedure GlobalVariablesSaveToParser(Node: TOSWParserStruct; const Filter: string; Expand, SkipPrivate, MakeChild: Boolean); // @0086459C
    procedure VariablesLoadFromParser(Node: TOSWParserStruct; AValue: TDSTypeBase; Data: Integer); // @0086462C
    procedure GlobalVariablesLoadFromParser(Node: TOSWParserStruct; const Key: string; SkipPrivate, FindChild: Boolean); // @00864798
    procedure GlobalVariablesLoadFromStack(Stack: TXStateMachineStack; const ClassVar, Key: string); // @00864880
    procedure GlobalVariablesSaveToStack(Stack: TXStateMachineStack; const ClassVar, Filter: string); // @00864A00
    function GetAddressGlobalVariable(const VarName, MemberName: string): Integer; // @00864B80
    function GetPointerGlobalVariable(const VarName, MemberName: string): Pointer; // @00864C2C
    function IsGlobalProtected(const AName: string): Boolean; // @00864C44
    function IsGlobalPrivate(const AName: string): Boolean; // @00864C60
    procedure GlobalConstantsSaveToParser(Node: TOSWParserStruct; const Filter: string); // @00864C7C
    function CompileProg(const Code: string): TDSProgram; // @00864CD8
    procedure EvaluateProg(Prog: TDSProgram; Owner: TObject); // @00864CE8
    procedure EvaluateCode(const Code: string); // @00864D0C
    function EvaluateFile(const FileName: string): Boolean; // @00864D30
    function EvaluateCodeThread(const Code: string): Boolean; // @00864D90
    function EvaluateFileThread(const FileName: string): Boolean; // @00864DD0
    function RefreshFileList(const Path: string): Integer; overload; // @00864E30
    function RefreshFileList(const Path: string; List: TStringList): Integer; overload; // @00864E3C
    function GetOrCreateSerialTypes: TDSTypeClass; // @00864EE0
    procedure DestroySerialTypes; // @00864F18
    procedure CleanSerialTypes; // @00864F30
    function IndexOfSameSerialTypes(AValue: TDSTypeBase): Integer; // @00864F68
    function IndexOfSerialTypes(AValue: TDSTypeBase): Integer; overload; // @00864FC8
    function IndexOfSerialTypes(const AName: string): Integer; overload; // @00864FE0
    function GetSerialTypesByName(const AName: string): TDSTypeBase; // @00864FF8
    function GetSerialTypesByIndex(Index: Integer): TDSTypeBase; // @00865030
    function CountSerialTypes: Integer; // @00865068
    function AddSerialTypes(AValue: TDSTypeBase): Integer; // @00865080
    function AddNewSerialTypesClass(const AName: string): TDSTypeClass; // @008650B4
    function GetOrAddNewSerialTypesArray(const S: string): TDSTypeBase; // @008650E8
    function GetItemTypeOfArray(AValue: TDSTypeArray): TDSTypeBase; // @0086529C
    function GetStreamSizeTypeBase(AValue: TDSTypeBase; Data: Pointer; const Name: string; Owner: TXStateMachine; UseCallback: Boolean): Integer; // @008652B0
    procedure SaveStreamTypeBase(var P0: Integer; P1, P2: Integer); stdcall; // @00865444
    procedure SeekStreamTypeBase(Stream: TStream; SrcType: TDSTypeBase; const Name: string; Owner: TXStateMachine; UseCallback: Boolean); // @008655BC
    procedure LoadStreamTypeBase(Stream: TStream; SrcType, DestType: TDSTypeBase; Data: Pointer;
      const Name: string; Machine: TXStateMachine; UseCallback, SkipFields: Boolean); // @008655DC
    function GetSerialProcInfo(AValue: TDSTypeBase): TXSerialProcInfo; overload; // @00865DA4
    function GetSerialProcInfo(const AName: string): TXSerialProcInfo; overload; // @00865DBC
    function GetSerialProcInfo(AValue: TDSTypeBase; UseCallback: Boolean; var Over: Boolean; var Info: TXSerialProcInfo): Boolean; overload; // @00865DD4
    function GetSerialProcInfo(const AName: string; UseCallback: Boolean; var Over: Boolean; var Info: TXSerialProcInfo): Boolean; overload; // @00865E1C
    function DataTypeToSerialTypes(AValue: TDSTypeBase): Integer; // @00865E64
    function ArgumentsToSerialTypes(AStateMachine: TXStateMachine): Integer; // @00865EF0
    function MachineLibraryToSerialTypes(Clean: Boolean): Integer; // @00865F80
    procedure SerializedToSerialTypes(Clean: Boolean); // @00865FD8
    procedure LoadSerialTypeClassFromStruct(AClass: TDSTypeClass; Struct: TOSWParserStruct); // @00866078
    procedure SaveSerialTypeClassToStruct(AValue: TDSTypeClass; Node: TOSWParserStruct); // @00866344
    function LoadSerialTypeArrayFromStruct(Node: TOSWParserStruct): TDSTypeArray; // @00866404
    procedure SaveSerialTypeArrayToStruct(AValue: TDSTypeArray; Node: TOSWParserStruct); // @008664D4
    procedure LoadSerialFromParser(AParserStruct: TOSWParserStruct; Value: Boolean); // @00866544
    procedure SaveSerialToParser(Node: TOSWParserStruct; Clean: Boolean); // @00866744
    procedure LoadSerialFromBinStream(Stream: TStream; Value: Boolean); // @0086680C
    procedure SaveSerialToBinStream(Stream: TStream); // @00866880
    function CountGlobalSerialized: Integer; // @008668C4
    procedure LoadSerializedFromBinStream(Stream: TStream); // @00866960
    procedure SaveSerializedToBinStream(Stream: TStream); // @00866C9C
    procedure CallProcBeforeSerial(Stream: TStream); // @00866E80
    procedure CallProcAfterSerial(Stream: TStream); // @00866F30
    procedure CallProcFinalSerial(Stream: TStream); // @00866FE0
    procedure CallProcBeforeUnSerial(Stream: TStream); // @00867090
    procedure CallProcAfterUnSerial(Stream: TStream); // @00867140
    procedure CallProcFinalUnSerial(Stream: TStream); // @008671F0
    procedure LoadFromBinStream(Stream: TStream); // @00867288
    procedure SaveToBinStream(Stream: TStream); // @00867334
    procedure EditCloseSerialTypes; // @00867414
    function IsSameTypes(AValue, AValue2: TDSTypeBase; SkipFields: Boolean): Boolean; // @00867454
    procedure AssignData(Src, Dst: TDSTypeBase; SrcData, DstData: Pointer; Compat: Boolean); // @00867564
    procedure ConstructorData(AValue: TDSTypeBase; Data: Pointer); // @00867794
    procedure DestructorData(AValue: TDSTypeBase; Data: Pointer); // @00867964
    procedure CreateData(AValue: TDSTypeBase; var P: Pointer; Zero, Init: Boolean); // @00867B10
    procedure DestroyData(AValue: TDSTypeBase; var P: Pointer; Final: Boolean); // @00867B60
    function GetOrCreateSerialProcList: TXSerialProcList; // @00867B88
    procedure DestroySerialProcList; // @00867BB0
    procedure CleanSerialProcList; // @00867BC8
    procedure PrepareSerialProcList; // @00867BDC
    function GetFunction(const P0: string): TDSFunction; // @00868A8C
    procedure OnCodeChanged(AObject: TObject); // @00868AB8
    property OrCreateLockThread: TCriticalSection read GetOrCreateLockThread; // ?
    property OrCreateGlobalMachine: TXStateMachine read GetOrCreateGlobalMachine; // ?
    property OrCreateGlobalState: TXBaseState read GetOrCreateGlobalState; // ?
    property TagObject: TObject read GetTagObject; // ?
    property IsPlayerObject: Boolean read GetIsPlayerObject; // ?
    property IsTriggerObject: Boolean read GetIsTriggerObject; // ?
    property IsGUIBaseControl: Boolean read GetIsGUIBaseControl; // ?
    property DateTimeManager: TXDateTimeManager read GetDateTimeManager; // ?
    property Players: TXPlayers read GetPlayers; // ?
    property TriggerManager: TXTriggerManager read GetTriggerManager; // ?
    property AIRegionManager: TXAIRegionManager read GetAIRegionManager; // ?
    property CameraTrackList: TXCameraTrackList read GetCameraTrackList; // ?
    property Environment: TXEnvironment read GetEnvironment; // ?
    property QueryMachine: TXQueryMachine read GetQueryMachine; // ?
    property MachineLibrary: TXStateMachineLibrary read GetMachineLibrary; // ?
    property QueryMachineResultsByHandle[Index: Integer]: TXResults read GetQueryMachineResultsByHandle; // ?
    property QueryMachineQueriesByHandle[Index: Integer]: TXQueries read GetQueryMachineQueriesByHandle; // ?
    property QueryMachineResultByHandle[Index: Integer]: TXResult read GetQueryMachineResultByHandle; // ?
    property QueryMachineQueryByHandle[Index: Integer]: TXQuery read GetQueryMachineQueryByHandle; // ?
    property StateMachineByHandle[Index: Integer]: TXStateMachine read GetStateMachineByHandle; // ?
    property StateByHandle[Index: Integer]: TXBaseState read GetStateByHandle; // ?
    property GameObjectByHandle[Index: Integer]: TXGameObject read GetGameObjectByHandle; // ?
    property GroupByHandle[Handle: Integer]: TXGroup read GetGroupByHandle; // ?
    property PlayerByHandle[Index: Integer]: TXPlayer read GetPlayerByHandle; // ?
    property ElementByHandle[Handle: Integer]: TOSWBaseGuiControl read GetElementByHandle; // ?
    property DetectElementByHandle[Handle: Integer]: TOSWBaseGuiControl read GetDetectElementByHandle; // ?
    property AIRegionByHandle[Index: Integer]: TXAIRegion read GetAIRegionByHandle; // ?
    property DecalByHandle[Index: Integer]: TXDecal read GetDecalByHandle; // ?
    property TrackNodeByHandle[Index: Integer]: TXTrackNode read GetTrackNodeByHandle; // ?
    property LODActorByHandle[Index: Integer]: TXLODActor read GetLODActorByHandle; // ?
    property ParserStructByHandle[Index: Integer]: TOSWParserStruct read GetParserStructByHandle; // ?
    property LibMaterialByHandle[Index: Integer]: TOSWLibMaterial read GetLibMaterialByHandle; // ?
    property OrCreateSerialTypes: TDSTypeClass read GetOrCreateSerialTypes; // ?
    property SerialTypesByName[const AName: string]: TDSTypeBase read GetSerialTypesByName; // ?
    property SerialTypesByIndex[Index: Integer]: TDSTypeBase read GetSerialTypesByIndex; // ?
    property OrAddNewSerialTypesArray[const S: string]: TDSTypeBase read GetOrAddNewSerialTypesArray; // ?
    property ItemTypeOfArray[AValue: TDSTypeArray]: TDSTypeBase read GetItemTypeOfArray; // ?
    property OrCreateSerialProcList: TXSerialProcList read GetOrCreateSerialProcList; // ?
    property Project: TXProject read FProject write SetProject; // ?
    property FrameworkCode: string write SetFrameworkCode; // ?
  end;

  { InstanceSize 16 }
  TXSerialPostInfo = class(TObject)
  public
    FData: Pointer; // +4
    FName: string; // +8
    FMachine: TXStateMachine; // +C
    property Data: Pointer read FData write FData; // ?
    property Machine: TXStateMachine read FMachine write FMachine; // ?
    property Name: string read FName write FName; // ?
  end;

  { InstanceSize 60 }
  TXSerialProcInfo = class(TObject)
  public
    FField0593: TPersistentObjectList; // +4
    TypeName: string; // +8
    Member1137: TDSBaseObject; // +C
    Member1170: string; // +10
    Member1232: string; // +14
    Member1172: string; // +18
    Member1234: string; // +1C
    Member1236: string; // +20
    Serialize: TDSBaseObject; // +24
    Unserialize: TDSBaseObject; // +28
    Member1171: TDSBaseObject; // +2C
    Member1233: TDSBaseObject; // +30
    Member1235: TDSBaseObject; // +34
    Member1133: Boolean; // +38
    destructor Destroy; override; // @00868BA4
    procedure CallProc(Func: TDSFunction; Data, A1, A2, A3, A4, A5, A6: Pointer); // @00868AC0
    constructor Create; // @00868B60
    procedure DoSerialize(Stream, Data, Name, Machine, AType: Pointer); // @00868BD4
    procedure DoUnserialize(Stream, Data, Name, Machine, AType, SrcType, Mode: Pointer); // @00868C24
    function GetSerializeSize(Data, Name, Machine, AType: Pointer): Integer; // @00868CA0
    procedure DoSeek(Stream, Name, Machine, AType: Pointer); // @00868CF8
    procedure CallPost(Index: Integer); // @00868D48
    procedure DoPostList; // @00868DA4
    procedure ClearPostList; // @00868DD0
    procedure AddPost(Data: Pointer; const AName: string; Machine: TXStateMachine); // @00868DDC
  end;

  { InstanceSize 28 }
  TXSerialProcList = class(TPersistentObjectList)
  public
    constructor Create; override; // @00868E20
    destructor Destroy; override; // @00868E5C
    function AddSerialProc: TXSerialProcInfo; // @00868E88
    function GetSerialProc(Index: Integer): TXSerialProcInfo; overload; // @00868EA8
    function GetSerialProc(const AName: string): TXSerialProcInfo; overload; // @00868EBC
    function GetSerialProc(AType: TDSTypeBase): TXSerialProcInfo; overload; // @00868ED8
    function IndexOfSerialProc(const AName: string): Integer; overload; // @00868EF4
    function IndexOfSerialProc(AType: TDSTypeBase): Integer; overload; // @00868F38
    procedure DoPostList; // @00868F64
  end;

  { InstanceSize 68 }
  TScriptThread = class(TThread)
  public
    FProgram: TDSProgram; // +40
    destructor Destroy; override; // @0085F9A0
    constructor Create(AValue: TDSProgram); // @0085F960
  end;

function DMScript: TXDMScript; // @0085F9D4
procedure ReleasedmScript; // @0085FA10
function IsdmScriptInitialized: Boolean; // @0085FA2C
procedure CallScriptMethod(Proc: Integer; const Args: array of Pointer); // @0085FA38
procedure CallScriptProcArg(Code: Integer; Sender: Pointer); // @0085FA68
procedure CallScriptProc(Proc: Integer; const Args: array of Pointer); // @0085FA80
procedure DScriptConsoleWriteln(S: string); stdcall; // @0085FB10
function DScriptConsoleRead: string; // @0085FB88 ?
function DScriptConsoleReadln: string; // @0085FBAC ?
procedure DScriptConsoleWriteToFile(S: string); stdcall; // @0085FC54

implementation

uses
  XMisc;

{ Reads a value that was written with the type SrcType into Data of the type DestType. Without a destination the value
  is skipped. Type kinds: 1 opcode, 2 ordinal, 3 float, 4 string, 5 set, 6 array, 7 record. }


constructor TScriptThread.Create(AValue: TDSProgram); {@0085F960}
begin
end;

destructor TScriptThread.Destroy; {@0085F9A0}
begin
end;

function DMScript: TXDMScript; {@0085F9D4}
begin
end;

procedure ReleasedmScript; {@0085FA10}
begin
end;

function IsdmScriptInitialized: Boolean; {@0085FA2C}
begin
end;

procedure CallScriptMethod(Proc: Integer; const Args: array of Pointer); {@0085FA38}
begin
end;

procedure CallScriptProcArg(Code: Integer; Sender: Pointer); {@0085FA68}
begin
end;

procedure CallScriptProc(Proc: Integer; const Args: array of Pointer); {@0085FA80}
begin
end;

procedure DScriptConsoleWriteln(S: string); stdcall; {@0085FB10}
begin
end;

function DScriptConsoleRead: string; {@0085FB88}
begin
end;

function DScriptConsoleReadln: string; {@0085FBAC}
begin
end;

procedure DScriptConsoleWriteToFile(S: string); stdcall; {@0085FC54}
begin
end;

function TXDMScript.GetOrCreateLockThread: TCriticalSection; {@0085FCA4}
begin
end;

procedure TXDMScript.DestroyLockThread; {@0085FCCC}
begin
end;

function TXDMScript.GetOrCreateGlobalMachine: TXStateMachine; {@0085FCE0}
begin
end;

function TXDMScript.GetOrCreateGlobalState: TXBaseState; {@0085FD30}
begin
end;

procedure TXDMScript.DestroyGlobalMachine; {@0085FDA0}
begin
end;

procedure TXDMScript.SetProject(Value: TXProject); {@0085FDC4}
begin
end;

function TXDMScript.GetTagObject: TObject; {@0085FDC8}
begin
end;

function TXDMScript.GetIsPlayerObject: Boolean; {@0085FDD8}
begin
end;

function TXDMScript.GetIsTriggerObject: Boolean; {@0085FDFC}
begin
end;

function TXDMScript.GetIsGUIBaseControl: Boolean; {@0085FE20}
begin
end;

function TXDMScript.GetDateTimeManager: TXDateTimeManager; {@0085FE44}
begin
end;

function TXDMScript.GetPlayers: TXPlayers; {@0085FE4C}
begin
end;

function TXDMScript.GetTriggerManager: TXTriggerManager; {@0085FE5C}
begin
end;

function TXDMScript.GetAIRegionManager: TXAIRegionManager; {@0085FE70}
begin
end;

function TXDMScript.GetCameraTrackList: TXCameraTrackList; {@0085FE84}
begin
end;

function TXDMScript.GetEnvironment: TXEnvironment; {@0085FE98}
begin
end;

function TXDMScript.GetQueryMachine: TXQueryMachine; {@0085FED8}
begin
end;

function TXDMScript.GetMachineLibrary: TXStateMachineLibrary; {@0085FF0C}
begin
end;

function TXDMScript.GetGroupByInfo(const PlayerName, GroupName: string): TXGroup; {@0085FF34}
begin
end;

function TXDMScript.GetQueryMachineResultsByHandle(Index: Integer): TXResults; {@0085FF70}
begin
end;

function TXDMScript.GetQueryMachineQueriesByHandle(Index: Integer): TXQueries; {@0085FFB8}
begin
end;

function TXDMScript.GetQueryMachineResultByHandle(Index: Integer): TXResult; {@00860000}
begin
end;

function TXDMScript.GetQueryMachineQueryByHandle(Index: Integer): TXQuery; {@00860048}
begin
end;

function TXDMScript.GetStateMachineByHandle(Index: Integer): TXStateMachine; {@00860090}
begin
end;

function TXDMScript.GetStateByHandle(Index: Integer): TXBaseState; {@008600D8}
begin
end;

function TXDMScript.GetGameObjectByHandle(Index: Integer): TXGameObject; {@00860120}
begin
end;

function TXDMScript.GetGroupByHandle(Handle: Integer): TXGroup; {@00860168}
begin
end;

function TXDMScript.GetPlayerByHandle(Index: Integer): TXPlayer; {@00860210}
begin
end;

function TXDMScript.GetElementByHandle(Handle: Integer): TOSWBaseGuiControl; {@00860258}
begin
end;

function TXDMScript.GetDetectElementByHandle(Handle: Integer): TOSWBaseGuiControl; {@00860300}
begin
end;

function TXDMScript.GetAIRegionByHandle(Index: Integer): TXAIRegion; {@008603AC}
begin
end;

function TXDMScript.GetDecalByHandle(Index: Integer): TXDecal; {@008603F4}
begin
end;

function TXDMScript.GetTrackNodeByHandle(Index: Integer): TXTrackNode; {@0086043C}
begin
end;

function TXDMScript.GetLODActorByHandle(Index: Integer): TXLODActor; {@00860484}
begin
end;

function TXDMScript.GetParserStructByHandle(Index: Integer): TOSWParserStruct; {@008604CC}
begin
end;

function TXDMScript.GetLibMaterialByHandle(Index: Integer): TOSWLibMaterial; {@00860514}
begin
end;

function TXDMScript.CompileOptions(ADebug, ARange: Boolean): TDSOptions; {@00860598}
begin
end;

function TXDMScript.CompileCode(const Code: string; Options: TDSOptions): TDSProgram; {@008605CC}
begin
end;

constructor TXDMScript.Create(const S: string; AValue: TDSOptions; AValue2: TDSBaseObject); {@008605E0}
begin
end;

destructor TXDMScript.Destroy; {@00860788}
begin
end;

procedure TXDMScript.RegisterUnits; {@00860910}
begin
end;

procedure TXDMScript.ReloadGlobal(S: string); {@00860B10}
begin
end;

function TXDMScript.DoParseKeyIndices(const S: string; var AName, S2: string; var First: Integer): Integer; {@00860D2C}
begin
end;

function TXDMScript.GetParseLengthOfArray(Index, Index2: Integer): Integer; {@008611EC}
begin
end;

function TXDMScript.GetParseLowOfArray(Index, Index2: Integer): Integer; {@008611FC}
begin
end;

function TXDMScript.GetParseHighOfArray(Index, Index2: Integer): Integer; {@00861208}
begin
end;

function TXDMScript.IsParseArray(const S: string): Boolean; {@00861214}
begin
end;

function TXDMScript.GetTypeBase(const AName: string; Context: TDSTypeClass): TDSTypeBase; {@00861280}
begin
end;

function TXDMScript.GetOrCreateTypeBase(const S: string; AValue: TDSTypeClass): TDSTypeBase; {@008612B0}
begin
end;

procedure TXDMScript.LoadGlobalFromMods(Value, Value2, Value3: Boolean); {@008614FC}
begin
end;

procedure TXDMScript.LoadGlobal(AParserEx: TOSWParserEx; Value, Value2, Value3, Value4, Value5: Boolean); {@00861684}
begin
end;

procedure TXDMScript.LoadGlobal(const Path: string; Reload: Boolean); {@00861E6C}
begin
end;

procedure TXDMScript.CleanGlobal; {@00862064}
begin
end;

procedure TXDMScript.LoadFrameworkFromMods(const S: string; AParserStruct: TOSWParserStruct); {@008621FC}
begin
end;

procedure TXDMScript.LoadFramework(Node: TOSWParserStruct; Reload: Boolean); {@00862A48}
begin
end;

procedure TXDMScript.CompileFramework(Reload, Value, ADebug, ARange: Boolean); {@00863090}
begin
end;

procedure TXDMScript.CleanFrameworkProgram(Full: Boolean); {@008634F0}
begin
end;

procedure TXDMScript.CleanFrameworkCode; {@008636C8}
begin
end;

procedure TXDMScript.CleanFramework(Full: Boolean); {@008637A0}
begin
end;

procedure TXDMScript.SetFrameworkCode(const Value: string); {@008637B4}
begin
end;

procedure TXDMScript.SaveFrameworkCode(S: string); {@00863938}
begin
end;

procedure TXDMScript.CleanFrameworkInvalidObjects; {@00863CB8}
begin
end;

function TXDMScript.IsGlobalType(AValue: TDSTypeBase): Boolean; {@008642B0}
begin
end;

procedure TXDMScript.RemGlobalSubTypes(AValue: TDSTypeBase); {@008642F0}
begin
end;

procedure TXDMScript.AddGlobalSubTypes(AValue: TDSTypeBase); {@0086431C}
begin
end;

procedure TXDMScript.VariableSaveToParser(AValue, AValue2: Integer); {@0086434C}
begin
end;

procedure TXDMScript.GlobalVariablesSaveToParser(Node: TOSWParserStruct; const Filter: string; Expand, SkipPrivate, MakeChild: Boolean); {@0086459C}
begin
end;

procedure TXDMScript.VariablesLoadFromParser(Node: TOSWParserStruct; AValue: TDSTypeBase; Data: Integer); {@0086462C}
begin
end;

procedure TXDMScript.GlobalVariablesLoadFromParser(Node: TOSWParserStruct; const Key: string; SkipPrivate, FindChild: Boolean); {@00864798}
begin
end;

procedure TXDMScript.GlobalVariablesLoadFromStack(Stack: TXStateMachineStack; const ClassVar, Key: string); {@00864880}
begin
end;

procedure TXDMScript.GlobalVariablesSaveToStack(Stack: TXStateMachineStack; const ClassVar, Filter: string); {@00864A00}
begin
end;

function TXDMScript.GetAddressGlobalVariable(const VarName, MemberName: string): Integer; {@00864B80}
begin
end;

function TXDMScript.GetPointerGlobalVariable(const VarName, MemberName: string): Pointer; {@00864C2C}
begin
end;

function TXDMScript.IsGlobalProtected(const AName: string): Boolean; {@00864C44}
begin
end;

function TXDMScript.IsGlobalPrivate(const AName: string): Boolean; {@00864C60}
begin
end;

procedure TXDMScript.GlobalConstantsSaveToParser(Node: TOSWParserStruct; const Filter: string); {@00864C7C}
begin
end;

function TXDMScript.CompileProg(const Code: string): TDSProgram; {@00864CD8}
begin
end;

procedure TXDMScript.EvaluateProg(Prog: TDSProgram; Owner: TObject); {@00864CE8}
begin
end;

procedure TXDMScript.EvaluateCode(const Code: string); {@00864D0C}
begin
end;

function TXDMScript.EvaluateFile(const FileName: string): Boolean; {@00864D30}
begin
end;

function TXDMScript.EvaluateCodeThread(const Code: string): Boolean; {@00864D90}
begin
end;

function TXDMScript.EvaluateFileThread(const FileName: string): Boolean; {@00864DD0}
begin
end;

function TXDMScript.RefreshFileList(const Path: string): Integer; {@00864E30}
begin
end;

function TXDMScript.RefreshFileList(const Path: string; List: TStringList): Integer; {@00864E3C}
begin
end;

function TXDMScript.CreateFunction(const S: string; P: Pointer): TDSFunction; {@00864E48}
begin
end;

function TXDMScript.GetOrCreateSerialTypes: TDSTypeClass; {@00864EE0}
begin
end;

procedure TXDMScript.DestroySerialTypes; {@00864F18}
begin
end;

procedure TXDMScript.CleanSerialTypes; {@00864F30}
begin
end;

function TXDMScript.IndexOfSameSerialTypes(AValue: TDSTypeBase): Integer; {@00864F68}
begin
end;

function TXDMScript.IndexOfSerialTypes(AValue: TDSTypeBase): Integer; {@00864FC8}
begin
end;

function TXDMScript.IndexOfSerialTypes(const AName: string): Integer; {@00864FE0}
begin
end;

function TXDMScript.GetSerialTypesByName(const AName: string): TDSTypeBase; {@00864FF8}
begin
end;

function TXDMScript.GetSerialTypesByIndex(Index: Integer): TDSTypeBase; {@00865030}
begin
end;

function TXDMScript.CountSerialTypes: Integer; {@00865068}
begin
end;

function TXDMScript.AddSerialTypes(AValue: TDSTypeBase): Integer; {@00865080}
begin
end;

function TXDMScript.AddNewSerialTypesClass(const AName: string): TDSTypeClass; {@008650B4}
begin
end;

function TXDMScript.GetOrAddNewSerialTypesArray(const S: string): TDSTypeBase; {@008650E8}
begin
end;

function TXDMScript.GetItemTypeOfArray(AValue: TDSTypeArray): TDSTypeBase; {@0086529C}
begin
end;

function TXDMScript.GetStreamSizeTypeBase(AValue: TDSTypeBase; Data: Pointer; const Name: string; Owner: TXStateMachine; UseCallback: Boolean): Integer; {@008652B0}
begin
end;

procedure TXDMScript.SaveStreamTypeBase(var P0: Integer; P1, P2: Integer); stdcall; {@00865444}
begin
end;

procedure TXDMScript.SeekStreamTypeBase(Stream: TStream; SrcType: TDSTypeBase; const Name: string; Owner: TXStateMachine; UseCallback: Boolean); {@008655BC}
begin
end;

procedure TXDMScript.LoadStreamTypeBase(Stream: TStream; SrcType, DestType: TDSTypeBase; Data: Pointer; const Name: string; Machine: TXStateMachine; UseCallback, SkipFields: Boolean);
const
  cSameType: Boolean = True;
  cOtherType: Boolean = False;
var
  I: Integer;
  IsSame: Boolean;
  Variable, DestVariable: TDSVariable;
  SrcArray, DestArray: TDSTypeArray;
  Over: Boolean;
  Info: TXSerialProcInfo;
begin
  if (SrcType <> nil) or (DestType <> nil) then
  begin
    if (DestType = nil) or (Data = nil) then
    begin
      case SrcType.FKind of
        1, 2, 3, 5:
          Stream.Seek(SrcType.GetSize, soCurrent);
        4:
          SeekStrStream(Stream);
        7:
          begin
            GetSerialProcInfo(SrcType.FName, UseCallback, Over, Info);
            if not Over then
              for I := 0 to TDSTypeCompileBase(SrcType).GetVariablesCount - 1 do
              begin
                Variable := TDSTypeCompileBase(SrcType).GetVariableByIndex(I);
                LoadStreamTypeBase(Stream, Variable.FDataType, nil, nil, Variable.FName, Machine, True, False);
              end;
            if Info <> nil then
              Info.DoSeek(Stream, @Name, Machine, SrcType);
          end;
        6:
          begin
            SrcArray := TDSTypeArray(SrcType);
            case GetItemTypeOfArray(SrcArray).FKind of
              1, 2, 3, 5:
                Stream.Seek(SrcType.GetSize, soCurrent);
              4, 7:
                for I := 0 to SrcArray.FHigh - SrcArray.FLow do
                  LoadStreamTypeBase(Stream, TDSTypeArray(SrcType).FElemType, nil, nil, Name, Machine, True, False);
            end;
          end;
      end;
    end
    else if (SrcType = nil) or IsSameTypes(SrcType, DestType, SkipFields) then
    begin
      case DestType.FKind of
        1:
          Stream.Seek(DestType.GetSize, soCurrent);
        2, 3, 5:
          Stream.Read(Data^, DestType.GetSize);
        4:
          PString(Data)^ := LoadStrStream(Stream);
        7:
          begin
            GetSerialProcInfo(DestType.FName, UseCallback, Over, Info);
            if not Over then
              for I := 0 to TDSTypeCompileBase(DestType).GetVariablesCount - 1 do
              begin
                DestVariable := TDSTypeCompileBase(DestType).GetVariableByIndex(I);
                LoadStreamTypeBase(Stream, nil, DestVariable.FDataType, Pointer(Integer(DestVariable.FAddress) + Integer(Data)), DestVariable.FName, Machine, True, True);
              end;
            if Info <> nil then
              Info.DoUnserialize(Stream, Data, @Name, Machine, DestType, SrcType, @cSameType);
          end;
        6:
          begin
            DestArray := TDSTypeArray(DestType);
            case GetItemTypeOfArray(DestArray).FKind of
              1:
                Stream.Seek(DestType.GetSize, soCurrent);
              2, 3, 5:
                Stream.Read(Data^, DestType.GetSize);
              4, 7:
                for I := 0 to DestArray.FHigh - DestArray.FLow do
                  LoadStreamTypeBase(Stream, nil, TDSTypeArray(DestType).FElemType, Pointer(TDSTypeArray(DestType).FElemType.GetSize * I + Integer(Data)), Name, Machine, True, True);
            end;
          end;
      end;
    end
    else if SrcType.FKind = DestType.FKind then
    begin
      if SrcType.FKind = 7 then
      begin
        GetSerialProcInfo(SrcType.FName, UseCallback, Over, Info);
        if not Over then
          for I := 0 to TDSTypeCompileBase(SrcType).GetVariablesCount - 1 do
          begin
            Variable := TDSTypeCompileBase(SrcType).GetVariableByIndex(I);
            DestVariable := DestType.GetVarByName(Variable.FName);
            if DestVariable <> nil then
              LoadStreamTypeBase(Stream, Variable.FDataType, DestVariable.FDataType, Pointer(Integer(DestVariable.FAddress) + Integer(Data)), DestVariable.FName, Machine, True, False)
            else
              LoadStreamTypeBase(Stream, Variable.FDataType, nil, nil, Variable.FName, Machine, True, False);
          end;
        if Info <> nil then
          Info.DoUnserialize(Stream, Data, @Name, Machine, DestType, SrcType, @cOtherType);
      end
      else if SrcType.FKind = 6 then
      begin
        if TDSTypeArray(SrcType).FElemType.FKind = TDSTypeArray(DestType).FElemType.FKind then
        begin
          IsSame := IsSameTypes(TDSTypeArray(SrcType).FElemType, TDSTypeArray(DestType).FElemType, False);
          for I := 0 to TDSTypeArray(SrcType).FHigh - TDSTypeArray(SrcType).FLow do
            if (TDSTypeArray(DestType).FLow <= I) and (TDSTypeArray(DestType).FHigh >= I) then
              LoadStreamTypeBase(Stream, TDSTypeArray(SrcType).FElemType, TDSTypeArray(DestType).FElemType, Pointer(TDSTypeArray(DestType).FElemType.GetSize * I + Integer(Data)), Name, Machine, True, IsSame)
            else
              LoadStreamTypeBase(Stream, TDSTypeArray(SrcType).FElemType, nil, nil, Name, Machine, True, False);
        end
        else
          for I := 0 to TDSTypeArray(SrcType).FHigh - TDSTypeArray(SrcType).FLow do
            LoadStreamTypeBase(Stream, TDSTypeArray(SrcType).FElemType, nil, nil, Name, Machine, True, False);
      end
      else
        LoadStreamTypeBase(Stream, SrcType, nil, nil, Name, Machine, UseCallback, False);
    end
    else
      LoadStreamTypeBase(Stream, SrcType, nil, nil, Name, Machine, UseCallback, False);
  end;
end;

function TXDMScript.GetSerialProcInfo(AValue: TDSTypeBase): TXSerialProcInfo; {@00865DA4}
begin
end;

function TXDMScript.GetSerialProcInfo(const AName: string): TXSerialProcInfo; {@00865DBC}
begin
end;

function TXDMScript.GetSerialProcInfo(AValue: TDSTypeBase; UseCallback: Boolean; var Over: Boolean; var Info: TXSerialProcInfo): Boolean; {@00865DD4}
begin
end;

function TXDMScript.GetSerialProcInfo(const AName: string; UseCallback: Boolean; var Over: Boolean; var Info: TXSerialProcInfo): Boolean; {@00865E1C}
begin
end;

function TXDMScript.DataTypeToSerialTypes(AValue: TDSTypeBase): Integer; {@00865E64}
begin
end;

function TXDMScript.ArgumentsToSerialTypes(AStateMachine: TXStateMachine): Integer; {@00865EF0}
begin
end;

function TXDMScript.MachineLibraryToSerialTypes(Clean: Boolean): Integer; {@00865F80}
begin
end;

procedure TXDMScript.SerializedToSerialTypes(Clean: Boolean); {@00865FD8}
begin
end;

procedure TXDMScript.LoadSerialTypeClassFromStruct(AClass: TDSTypeClass; Struct: TOSWParserStruct); {@00866078}
begin
end;

procedure TXDMScript.SaveSerialTypeClassToStruct(AValue: TDSTypeClass; Node: TOSWParserStruct); {@00866344}
begin
end;

function TXDMScript.LoadSerialTypeArrayFromStruct(Node: TOSWParserStruct): TDSTypeArray; {@00866404}
begin
end;

procedure TXDMScript.SaveSerialTypeArrayToStruct(AValue: TDSTypeArray; Node: TOSWParserStruct); {@008664D4}
begin
end;

procedure TXDMScript.LoadSerialFromParser(AParserStruct: TOSWParserStruct; Value: Boolean); {@00866544}
begin
end;

procedure TXDMScript.SaveSerialToParser(Node: TOSWParserStruct; Clean: Boolean); {@00866744}
begin
end;

procedure TXDMScript.LoadSerialFromBinStream(Stream: TStream; Value: Boolean); {@0086680C}
begin
end;

procedure TXDMScript.SaveSerialToBinStream(Stream: TStream); {@00866880}
begin
end;

function TXDMScript.CountGlobalSerialized: Integer; {@008668C4}
begin
end;

procedure TXDMScript.LoadSerializedFromBinStream(Stream: TStream); {@00866960}
begin
end;

procedure TXDMScript.SaveSerializedToBinStream(Stream: TStream); {@00866C9C}
begin
end;

procedure TXDMScript.CallProcBeforeSerial(Stream: TStream); {@00866E80}
begin
end;

procedure TXDMScript.CallProcAfterSerial(Stream: TStream); {@00866F30}
begin
end;

procedure TXDMScript.CallProcFinalSerial(Stream: TStream); {@00866FE0}
begin
end;

procedure TXDMScript.CallProcBeforeUnSerial(Stream: TStream); {@00867090}
begin
end;

procedure TXDMScript.CallProcAfterUnSerial(Stream: TStream); {@00867140}
begin
end;

procedure TXDMScript.CallProcFinalUnSerial(Stream: TStream); {@008671F0}
begin
end;

procedure TXDMScript.LoadFromBinStream(Stream: TStream); {@00867288}
begin
end;

procedure TXDMScript.SaveToBinStream(Stream: TStream); {@00867334}
begin
end;

procedure TXDMScript.EditCloseSerialTypes; {@00867414}
begin
end;

function TXDMScript.IsSameTypes(AValue, AValue2: TDSTypeBase; SkipFields: Boolean): Boolean; {@00867454}
begin
end;

procedure TXDMScript.AssignData(Src, Dst: TDSTypeBase; SrcData, DstData: Pointer; Compat: Boolean); {@00867564}
begin
end;

procedure TXDMScript.ConstructorData(AValue: TDSTypeBase; Data: Pointer); {@00867794}
begin
end;

procedure TXDMScript.DestructorData(AValue: TDSTypeBase; Data: Pointer); {@00867964}
begin
end;

procedure TXDMScript.CreateData(AValue: TDSTypeBase; var P: Pointer; Zero, Init: Boolean); {@00867B10}
begin
end;

procedure TXDMScript.DestroyData(AValue: TDSTypeBase; var P: Pointer; Final: Boolean); {@00867B60}
begin
end;

function TXDMScript.GetOrCreateSerialProcList: TXSerialProcList; {@00867B88}
begin
end;

procedure TXDMScript.DestroySerialProcList; {@00867BB0}
begin
end;

procedure TXDMScript.CleanSerialProcList; {@00867BC8}
begin
end;

procedure TXDMScript.PrepareSerialProcList; {@00867BDC}
begin
end;

function TXDMScript.GetFunction(const P0: string): TDSFunction; {@00868A8C}
begin
end;

procedure TXDMScript.OnCodeChanged(AObject: TObject); {@00868AB8}
begin
end;

procedure TXSerialProcInfo.CallProc(Func: TDSFunction; Data, A1, A2, A3, A4, A5, A6: Pointer); {@00868AC0}
begin
end;

constructor TXSerialProcInfo.Create; {@00868B60}
begin
end;

destructor TXSerialProcInfo.Destroy; {@00868BA4}
begin
end;

procedure TXSerialProcInfo.DoSerialize(Stream, Data, Name, Machine, AType: Pointer); {@00868BD4}
begin
end;

procedure TXSerialProcInfo.DoUnserialize(Stream, Data, Name, Machine, AType, SrcType, Mode: Pointer); {@00868C24}
begin
end;

function TXSerialProcInfo.GetSerializeSize(Data, Name, Machine, AType: Pointer): Integer; {@00868CA0}
begin
end;

procedure TXSerialProcInfo.DoSeek(Stream, Name, Machine, AType: Pointer); {@00868CF8}
begin
end;

procedure TXSerialProcInfo.CallPost(Index: Integer); {@00868D48}
begin
end;

procedure TXSerialProcInfo.DoPostList; {@00868DA4}
begin
end;

procedure TXSerialProcInfo.ClearPostList; {@00868DD0}
begin
end;

procedure TXSerialProcInfo.AddPost(Data: Pointer; const AName: string; Machine: TXStateMachine); {@00868DDC}
begin
end;

constructor TXSerialProcList.Create; {@00868E20}
begin
end;

destructor TXSerialProcList.Destroy; {@00868E5C}
begin
end;

function TXSerialProcList.AddSerialProc: TXSerialProcInfo; {@00868E88}
begin
end;

function TXSerialProcList.GetSerialProc(Index: Integer): TXSerialProcInfo; {@00868EA8}
begin
end;

function TXSerialProcList.GetSerialProc(const AName: string): TXSerialProcInfo; {@00868EBC}
begin
end;

function TXSerialProcList.GetSerialProc(AType: TDSTypeBase): TXSerialProcInfo; {@00868ED8}
begin
end;

function TXSerialProcList.IndexOfSerialProc(const AName: string): Integer; {@00868EF4}
begin
end;

function TXSerialProcList.IndexOfSerialProc(AType: TDSTypeBase): Integer; {@00868F38}
begin
end;

procedure TXSerialProcList.DoPostList; {@00868F64}
begin
end;

end.
