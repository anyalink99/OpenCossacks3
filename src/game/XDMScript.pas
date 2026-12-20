unit XDMScript;

interface

uses Classes, SyncObjs, dsProgram, dsTypeArray, dsBase, dsManager, dsTypeClass, XPlayer, XGameObject, XGroup, OSWGui, XAIRegion, XCameraTrack, XDecal, XEnvironment, XLODActor, XProject, XQueryMachine, XStateMachine, XTrackNode, OSWSerializer, XDateTimeManager, XTrigger, OSWPersistentClasses, OSWVectorLists, OSWTexture, XStateMachineLibrary;

{$IFNDEF FPC}
type
  PtrInt = Integer;
  PtrUInt = Cardinal;
{$ENDIF}

type
  TXSerialProcInfo = class;
  TXSerialProcList = class;

  TXDMScript = class(TDSManager) // @size $100
  public
    constructor Create(const AName: AnsiString; AFlags: TDSOptions;
      AParent: TDSBaseObject); override; // @addr $706550 @slot $10
    destructor Destroy; override; // @addr $7066F8
    procedure DestroyGlobalMachine; // @addr $705D10
    procedure DestroySerialTypes; // @addr $70AE88
    procedure CleanFrameworkCode; // @addr $709638
    procedure CleanFramework(DiscardGlobals: Boolean); // @addr $709710
    procedure CleanGlobal; // @addr $707FD4
    procedure LoadGlobal(Parser: TOSWParserEx; Clean, LoadConstants, LoadClasses,
      LoadVariables, MarkClasses: Boolean); overload; // @addr $7075F4
    procedure LoadGlobalFromMods(LoadConstants, LoadClasses, LoadVariables: Boolean); // @addr $70746C
    procedure LoadFrameworkFromMods(const FileName: AnsiString; Node: TOSWParserStruct); // @addr $70816C
    procedure LoadFramework(Node: TOSWParserStruct; Rebuild: Boolean); // @addr $7089B8
    function DoParseKeyIndices(const Key: AnsiString; var KeyName, Remaining: AnsiString;
      var LowerBound: Integer): Integer; // @addr $706C9C
    function GetParseKeyOfArray(const Key: AnsiString): AnsiString; // @unbound
    function GetParseLengthOfArray(LowerBound, UpperBound: Integer): Integer; // @addr $70715C
    function GetParseLowOfArray(LowerBound, UpperBound: Integer): Integer; // @addr $70716C
    function GetParseHighOfArray(LowerBound, UpperBound: Integer): Integer; // @addr $707178
    function IsParseArray(const Key: AnsiString): Boolean; // @addr $707184
    function GetOrCreateTypeBase(const Name: AnsiString; Scope: TDSTypeClass): TDSTypeBase; // @addr $707220
    function IsGlobalSerialized(const Name: AnsiString): Boolean; // @unbound
    function IsGlobalPrivate(const Name: AnsiString): Boolean; // @addr $70ABD0
    procedure GlobalConstantsSaveToParser(Node: TOSWParserStruct; const Name: AnsiString); // @addr $70ABEC
    procedure GlobalVariablesSaveToParser(Node: TOSWParserStruct; const Name: AnsiString;
      ExpandArrays, PublicOnly, AddChild: Boolean); // @addr $70A50C
    procedure VariablesLoadFromParser(Node: TOSWParserStruct; ValueType: TDSTypeBase;
      Data: PtrInt); // @addr $70A59C
    procedure GlobalVariablesLoadFromParser(Node: TOSWParserStruct; const Name: AnsiString;
      PublicOnly, FindChild: Boolean); // @addr $70A708
    procedure GlobalVariablesLoadFromStack(Stack: TXStateMachineStack; const ClassName,
      Name: AnsiString); // @addr $70A7F0
    procedure GlobalVariablesSaveToStack(Stack: TXStateMachineStack; const ClassName,
      Name: AnsiString); // @addr $70A970
    procedure VariableSaveToParser(Node: TOSWParserStruct; const Key: AnsiString;
      ValueType: TDSTypeBase; Data: PtrInt; ExpandArrays, AddChild: Boolean); // @addr $70A2BC
    function IndexOfSerialTypes(const Name: AnsiString): Integer; overload; // @addr $70AF50 @identity IndexOfSerialTypeByName
    function GetSerialTypesByName(const Name: AnsiString): TDSTypeBase; // @addr $70AF68
    function GetOrAddNewSerialTypesClass(const Name: AnsiString): TDSTypeClass; // @unbound
    function AddNewSerialTypesArray(const Name: AnsiString; LowerBound, UpperBound: Integer; ElementType: TDSTypeBase): TDSTypeArray; // @unbound
    function GetOrAddNewSerialTypesArray(const Name: AnsiString; LowerBound, UpperBound: Integer; ElementType: TDSTypeBase): TDSTypeArray; overload; // @unbound
    function AddNewSerialTypesClass(const Name: AnsiString): TDSTypeClass; // @addr $70B024
    function GetOrAddNewSerialTypesArray(const Name: AnsiString): TDSTypeBase; overload; // @addr $70B058
    function LoadSerialTypeArrayFromStruct(Node: TOSWParserStruct): TDSTypeArray; // @addr $70C374
    procedure EditCloseSerialTypes; // @addr $70D384
    procedure CreateData(ValueType: TDSTypeBase; var Data: Pointer; ZeroFill, Construct: Boolean); // @addr $70DA80
    function CreateFunction(const Declaration: AnsiString; Callback: Pointer): TDSFunction; override; // @addr $70ADB8 @slot $30
    procedure LoadSerialTypeClassFromStruct(ClassType: TDSTypeClass; Node: TOSWParserStruct); // @addr $70BFE8
    procedure SaveSerialTypeArrayToStruct(ValueType: TDSTypeArray; Node: TOSWParserStruct); // @addr $70C444
    procedure SaveSerialTypeClassToStruct(ValueType: TDSTypeClass; Node: TOSWParserStruct); // @addr $70C2B4
    procedure DestroyData(ValueType: TDSTypeBase; var Data: Pointer; Destruct: Boolean); // @addr $70DAD0
    function GetItemTypeOfArray(ArrayType: TDSTypeArray): TDSTypeBase; // @addr $70B20C
    procedure DestroySerialProcList; // @addr $70DB20
    procedure CleanSerialProcList; // @addr $70DB38
    function GetOrCreateSerialProcList: TXSerialProcList; // @addr $70DAF8
    function GetSerialProcInfo(ValueType: TDSTypeBase; UseProc: Boolean; var ReplacesDefault: Boolean; var Info: TXSerialProcInfo): Boolean; overload; // @addr $70BD44 @identity GetSerialProcByType
    function GetSerialProcInfo(ValueType: TDSTypeBase): TXSerialProcInfo; overload; // @addr $70BD14
    function GetSerialProcInfo(const AName: AnsiString; UseProc: Boolean; var ReplacesDefault: Boolean; var Info: TXSerialProcInfo): Boolean; overload; // @addr $70BD8C @identity GetSerialProcByName
    function GetSerialProcInfo(const AName: AnsiString): TXSerialProcInfo; overload; // @addr $70BD2C @identity FindSerialProcByName
    function CompileProg(const Code: AnsiString): TDSProgram; // @addr $70AC48
    procedure EvaluateProg(ProgramObject: TDSProgram; Target: TObject); // @addr $70AC58
    function CompileCode(const Code: AnsiString; AFlags: TDSOptions): TDSProgram; // @addr $70653C
    function CompileOptions(Debug, RangeChecking: Boolean): TDSOptions; // @addr $706508
    procedure CompileFramework(Rebuild, Execute, Debug, RangeChecking: Boolean); // @addr $709000
    procedure CleanFrameworkProgram(DiscardGlobals: Boolean); // @addr $709460
    function IsGlobalType(ValueType: TDSTypeBase): Boolean; // @addr $70A220
    procedure RemGlobalSubTypes(ValueType: TDSTypeBase); // @addr $70A260
    procedure AddGlobalSubtypes(ValueType: TDSTypeBase); // @addr $70A28C
    function IsGlobalProtected(const Name: AnsiString): Boolean; // @addr $70ABB4
    procedure DestroyLockThread; // @addr $705C3C
    function GetOrCreateLockThread: TCriticalSection; // @addr $705C14
    procedure RegisterUnits; // @addr $706880
  public
    FProject: TXProject; // @offset $4C
    procedure SetProject(Value: TXProject); // @addr $705D34
  public
    FCurrentStateMachine: TXStateMachine; // @offset $50
    FIntegerArray: TPersistentObjectList; // @offset $54
    FVectorArray: TAffineVectorList; // @offset $58
    FObjectArray: TPersistentObjectList; // @offset $5C
    FGroupList: TPersistentObjectList; // @offset $60
    FObjectList: TPersistentObjectList; // @offset $64
    FFileList: TStringList; // @offset $68
    FIsPlayingCurrentScenarioImmediately: Boolean; // @offset $6C
    FParserRoot: TOSWParserStruct; // @offset $70
    FActiveParser: TOSWParserStruct; // @offset $74
    FFileStream: TStream; // @offset $78
    FQueryMachine: TXQueryMachine; // @offset $7C
    FEvaluationStateMachine: TXStateMachine; // @offset $80
    FGlobalVariables: TPersistentObjectList; // @offset $84
    FGlobalTypes: TPersistentObjectList; // @offset $88
    FGlobalConstants: TPersistentObjectList; // @offset $8C
    FGlobalSource: AnsiString; // @offset $90
    FFramework: TDSProgram; // @offset $94
    FFrameworkFiles: TStrings; // @offset $98
    FPrivateObjects: TStrings; // @offset $9C
    FProtectedObjects: TStrings; // @offset $A0
    FSerializedObjects: TStrings; // @offset $A4
    FGlobalScriptMachine: TXStateMachine; // @offset $A8
    FGlobalScriptState: TXDWSState; // @offset $AC
    FGlobalDefinitionsFileName: AnsiString; // @offset $B0
    FTypeBaseByTypeName: TDSTypeClass; // @offset $B4
    FSerialProcList: TXSerialProcList; // @offset $B8
    FBeforeSerializeName: AnsiString; // @offset $BC
    FAfterSerializeName: AnsiString; // @offset $C0
    FFinalSerializeName: AnsiString; // @offset $C4
    FBeforeUnserializeName: AnsiString; // @offset $C8
    FAfterUnserializeName: AnsiString; // @offset $CC
    FFinalUnserializeName: AnsiString; // @offset $D0
    FBeforeSerialize: TDSFunction; // @offset $D4
    FAfterSerialize: TDSFunction; // @offset $D8
    FFinalSerialize: TDSFunction; // @offset $DC
    FBeforeUnserialize: TDSFunction; // @offset $E0
    FAfterUnserialize: TDSFunction; // @offset $E4
    FFinalUnserialize: TDSFunction; // @offset $E8
    FSerialTypeCount: Integer; // @offset $EC
    FSerialMachineObjectCount: Integer; // @offset $F0
    FSerialVariableCount: Integer; // @offset $F4
    FFrameworkDebug: Boolean; // @offset $F8
    FFrameworkRangeChecking: Boolean; // @offset $F9
    FGlobalDefinitionsChanged: Boolean; // @offset $FA
    FThreadLock: TCriticalSection; // @offset $FC
    procedure OnCodeChanged(Sender: TObject); // @addr $70EA28
    function GetOrCreateSerialTypes: TDSTypeClass; // @addr $70AE50
    function GetSerialTypesByIndex(Index: Integer): TDSTypeBase; // @addr $70AFA0
    function CountSerialTypes: Integer; // @addr $70AFD8
    function AddSerialTypes(ValueType: TDSTypeBase): Integer; // @addr $70AFF0
    function IndexOfSerialTypes(ValueType: TDSTypeBase): Integer; overload; // @addr $70AF38
    function IndexOfSameSerialTypes(ValueType: TDSTypeBase): Integer; // @addr $70AED8
    function DataTypeToSerialTypes(ValueType: TDSTypeBase): Integer; // @addr $70BDD4
    function ArgumentsToSerialTypes(Machine: TXStateMachine): Integer; // @addr $70BE60
    procedure CallProcBeforeSerial(Stream: TStream); // @addr $70CDF0
    procedure CallProcAfterSerial(Stream: TStream); // @addr $70CEA0
    procedure CallProcBeforeUnserial(Stream: TStream); // @addr $70D000
    procedure CallProcAfterUnserial(Stream: TStream); // @addr $70D0B0
    procedure LoadFromBinStream(Stream: TStream); // @addr $70D1F8
    procedure CallProcFinalUnserial(Stream: TStream); // @addr $70D160
    function GetMachineLibrary: TXStateMachineLibrary; // @addr $705E7C
    procedure LoadSerialFromBinStream(Stream: TStream; Clean: Boolean); // @addr $70C77C
    procedure SaveSerialToBinStream(Stream: TStream); // @addr $70C7F0
    procedure LoadSerializedFromBinStream(Stream: TStream); // @addr $70C8D0
    procedure SaveSerializedToBinStream(Stream: TStream); // @addr $70CC0C
    function CountGlobalSerialized: Integer; // @addr $70C834
    procedure CleanFrameworkInvalidObjects; // @addr $709C28
    procedure PrepareSerialProcList; // @addr $70DB4C
    function GetPlayers: TXPlayers; // @addr $705DBC
    function GetPlayerByHandle(Handle: PtrInt): TXPlayer; // @addr $706180
    function GetGameObjectByInfo(const PlayerName, ObjectName: AnsiString): TXGameObject; // @unbound
    function GetTargetGameObjectByInfo(const PlayerName, ObjectName: AnsiString): TXGameObject; // @unbound
    function GetGroupByInfo(const PlayerName, GroupName: AnsiString): TXGroup; // @addr $705EA4
    function GetGroupByHandle(Handle: Integer): TXGroup; // @addr $7060D8
    function GetGameObjectByHandle(Handle: PtrInt): TXGameObject; // @addr $706090
    function GetTagObject: TObject; // @addr $705D38
    function GetIsQueryMachine: Boolean; // @unbound
    function GetIsTriggerObject: Boolean; // @unbound
    function GetIsGuiBaseControl: Boolean; // @unbound
    function GetIsGameObject: Boolean; // @addr $705D48
    function GetIsGroupObject: Boolean; // @addr $705D6C
    function GetIsPlayerObject: Boolean; // @addr $705D90
    function GetCameraTrackList: TXCameraTrackList; // @addr $705DF4
    function GetEnvironment: TXEnvironment; // @addr $705E08
    function GetQueryMachine: TXQueryMachine; // @addr $705E48
    function GetQueryMachineResultsByHandle(Handle: PtrInt): TXResults; // @addr $705EE0
    function GetQueryMachineQueriesByHandle(Handle: PtrInt): TXQueries; // @addr $705F28
    function GetQueryMachineResultByHandle(Handle: PtrInt): TXResult; // @addr $705F70
    function GetQueryMachineQueryByHandle(Handle: PtrInt): TXQuery; // @addr $705FB8
    function GetStateMachineByHandle(Handle: PtrInt): TXStateMachine; // @addr $706000
    function GetStateByHandle(Handle: PtrInt): TXBaseState; // @addr $706048
    function GetElementByHandle(Handle: PtrInt): TOSWBaseGuiControl; // @addr $7061C8
    function GetAIRegionByHandle(Handle: PtrInt): TXAIRegion; // @addr $70631C
    function GetDecalByHandle(Handle: PtrInt): TXDecal; // @addr $706364
    function GetTrackNodeByHandle(Handle: PtrInt): TXTrackNode; // @addr $7063AC
    function GetLODActorByHandle(Handle: PtrInt): TXLODActor; // @addr $7063F4
    function GetDateTimeManager: TXDateTimeManager; // @addr $705DB4
    function GetTriggerManager: TXTriggerManager; // @addr $705DCC
    function GetAIRegionManager: TXAIRegionManager; // @addr $705DE0
    function GetParserStructByHandle(Handle: PtrInt): TOSWParserStruct; // @addr $70643C
    function GetLibMaterialByHandle(Handle: PtrInt): TOSWLibMaterial; // @addr $706484
    procedure DestroyQueryMachine; // @addr $705E8C
    function EvaluateFile(const FileName: AnsiString): Boolean; // @addr $70ACA0
    function GetAddressGlobalVariable(const keyclass, keyvar: AnsiString): PtrInt; // @addr $70AAF0
    function GetPointerGlobalVariable(const keyclass, keyvar: AnsiString): Pointer; // @addr $70AB9C
    procedure EvaluateCode(const code: AnsiString); // @addr $70AC7C
    function EvaluateCodeThread(const code: AnsiString): Boolean; // @addr $70AD00
    function EvaluateFileThread(const filename: AnsiString): Boolean; // @addr $70AD40
    function RefreshFileList(const path: AnsiString): Integer; overload; // @addr $70ADA0
    function RefreshFileList(const Mask: AnsiString; Files: TStringList): Integer; overload; // @addr $70ADAC @identity RefreshFileListToList
    procedure CleanSerialTypes; // @addr $70AEA0
    function GetWireTypeSize32(ValueType: TDSTypeBase): Integer;
    function MatchesSerializedTypeSize(ValueType: TDSTypeBase; SavedTypeSize: Integer): Boolean;
    function GetStreamSizeTypeBase(const typ: TDSTypeBase; const addr: Pointer; const nam: AnsiString; const sm: TXStateMachine; useproc: Boolean): Integer; // @addr $70B220
    procedure SaveStreamTypeBase(const fs: TStream; const typ: TDSTypeBase; const addr: Pointer; const nam: AnsiString; const sm: TXStateMachine; useproc: Boolean); // @addr $70B3B4
    procedure SeekStreamTypeBase(const fs: TStream; const typ: TDSTypeBase; const nam: AnsiString; const sm: TXStateMachine; useproc: Boolean); // @addr $70B52C
    procedure LoadStreamTypeBase(const fs: TStream; const typ: TDSTypeBase; const addr: Pointer; const nam: AnsiString; const sm: TXStateMachine; useproc: Boolean); overload; // @addr $70BB04
    procedure LoadStreamTypeBase(Stream: TStream; StoredType, CurrentType: TDSTypeBase; Data: Pointer; const Name: AnsiString; Machine: TXStateMachine; UseProc, SameType: Boolean); overload; // @addr $70B54C @identity LoadStreamTypeBaseValue
    function MachineLibraryToSerialTypes(const clean: Boolean): Integer; // @addr $70BEF0
    procedure SerializedToSerialTypes(const clean: Boolean); // @addr $70BF48
    procedure LoadSerialFromParser(Root: TOSWParserStruct; Clean: Boolean); // @addr $70C4B4
    procedure SaveSerialToParser(Root: TOSWParserStruct; Clean: Boolean); // @addr $70C6B4
    function IsSameTypes(const typ1, typ2: TDSTypeBase; const compared: Boolean): Boolean; // @addr $70D3C4
    procedure AssignData(const typsrc, typdst: TDSTypeBase; const addrsrc, addrdst: Pointer; const compared: Boolean); // @addr $70D4D4
    procedure ConstructorData(ValueType: TDSTypeBase; Data: Pointer); // @addr $70D704
    procedure DestructorData(ValueType: TDSTypeBase; Data: Pointer); // @addr $70D8D4
    function GetFunction(const Name: AnsiString): TDSFunction; // @addr $70E9FC
    function GetDetectElementByHandle(Handle: PtrInt): TOSWBaseGuiControl; // @addr $706270
    function GetDetectClassInstance(Handle: PtrInt): TClass; // @addr $7064CC
    procedure SaveToBinStream(Stream: TStream); // @addr $70D2A4
    procedure CallProcFinalSerial(Stream: TStream); // @addr $70CF50
    function GetTypeBase(const Name: AnsiString; Scope: TDSTypeClass): TDSTypeBase; // @addr $7071F0
    procedure LoadGlobal(const FileName: AnsiString; Clean: Boolean); overload; // @addr $707DDC @identity LoadGlobalFile
    procedure ReloadGlobal(FileName: AnsiString); // @addr $706A80
    function GetOrCreateGlobalMachine: TXStateMachine; // @addr $705C50
    function GetOrCreateGlobalState: TXBaseState; // @addr $705CA0
    procedure LoadFrameworkCode(FileName: AnsiString); // @unbound
    procedure SetFrameworkCode(const Text: AnsiString); // @addr $709724
    procedure SaveFrameworkCode(FileName: AnsiString); // @addr $7098A8
  published
    property Project: TXProject read FProject write SetProject;
    property Players: TXPlayers read GetPlayers;
    property TagObject: TObject read GetTagObject;
    property StateMachine: TXStateMachine read FCurrentStateMachine write FCurrentStateMachine;
    property IsQueryMachine: Boolean read GetIsQueryMachine;
    property IsGameObject: Boolean read GetIsGameObject;
    property IsGroupObject: Boolean read GetIsGroupObject;
    property IsPlayerObject: Boolean read GetIsPlayerObject;
    property IsTriggerObject: Boolean read GetIsTriggerObject;
    property IsGUIBaseControl: Boolean read GetIsGuiBaseControl;
    property Environment: TXEnvironment read GetEnvironment;
    property DateTimeManager: TXDateTimeManager read GetDateTimeManager;
    property TriggerManager: TXTriggerManager read GetTriggerManager;
    property AIRegionManager: TXAIRegionManager read GetAIRegionManager;
    property CameraTrackList: TXCameraTrackList read GetCameraTrackList;
    property MachineLibrary: TXStateMachineLibrary read GetMachineLibrary;
    property FileList: TStringList read FFileList;
    property GroupList: TPersistentObjectList read FGroupList;
    property ArrayList: TPersistentObjectList read FIntegerArray;
    property ObjectList: TPersistentObjectList read FObjectList;
    property RayCastList: TPersistentObjectList read FObjectArray;
    property ArrayAffineVector: TAffineVectorList read FVectorArray;
    property ScenarioPlaying: Boolean read FIsPlayingCurrentScenarioImmediately write FIsPlayingCurrentScenarioImmediately;
    property Parser: TOSWParserStruct read FParserRoot;
    property Stream: TStream read FFileStream write FFileStream;
    property ActiveParser: TOSWParserStruct read FActiveParser write FActiveParser;
    property QueryMachine: TXQueryMachine read GetQueryMachine;
    property GlobalProg: TDSProgram read FFramework;
    property GlobalCode: AnsiString read FGlobalSource write SetFrameworkCode;
    property GlobalState: TXBaseState read GetOrCreateGlobalState;
    property GlobalMachine: TXStateMachine read GetOrCreateGlobalMachine;
    property GlobalFileName: AnsiString read FGlobalDefinitionsFileName;
    property SerialTypes: TDSTypeClass read FTypeBaseByTypeName;
    property SerialTypsNum: Integer read FSerialTypeCount;
    property SerialArgsNum: Integer read FSerialMachineObjectCount;
    property SerialGlobNum: Integer read FSerialVariableCount;
    property OptDebugEnabled: Boolean read FFrameworkDebug write FFrameworkDebug;
    property OptRangeChecking: Boolean read FFrameworkRangeChecking write FFrameworkRangeChecking;
    property CodeChanged: Boolean read FGlobalDefinitionsChanged write FGlobalDefinitionsChanged;
    property LockThread: TCriticalSection read FThreadLock;
  end;

  TXSerialPostInfo = class(TObject) // @size $10
  public
    Data: Pointer; // @offset $04
    Name: AnsiString; // @offset $08
    Machine: TXStateMachine; // @offset $0C
  end;

  TXSerialProcInfo = class(TObject) // @size $3C
  public
    procedure DoUnserialize(Stream, Data, Name, Machine, ValueType, SavedType, ExactType: Pointer); // @addr $70EB94
    procedure DoSeek(Stream, Name, Machine, ValueType: Pointer); // @addr $70EC68
    procedure DoSerialize(Stream, Data, Name, Machine, ValueType: Pointer); // @addr $70EB44
    function GetSerializeSize(Data, Name, Machine, ValueType: Pointer): Integer; // @addr $70EC10
    procedure CallProc(Handler: TDSFunction; Arg0, Arg1, Arg2, Arg3, Arg4, Arg5, Arg6: Pointer); // @addr $70EA30
    procedure AddPost(Data: Pointer; const Name: AnsiString; Machine: TXStateMachine); // @addr $70ED4C
    destructor Destroy; override; // @addr $70EB14
    constructor Create; // @addr $70EAD0
  public
    FPendingPostUnserialize: TPersistentObjectList; // @offset $04
    TypeName: AnsiString; // @offset $08
    ResolvedType: TDSTypeBase; // @offset $0C
    SerializeName: AnsiString; // @offset $10
    UnserializeName: AnsiString; // @offset $14
    SerializeSizeName: AnsiString; // @offset $18
    UnserializePostName: AnsiString; // @offset $1C
    UnserializeSeekName: AnsiString; // @offset $20
    Serialize: TDSFunction; // @offset $24
    Unserialize: TDSFunction; // @offset $28
    SerializeSize: TDSFunction; // @offset $2C
    UnserializePost: TDSFunction; // @offset $30
    UnserializeSeek: TDSFunction; // @offset $34
    ReplacesDefault: Boolean; // @offset $38
    procedure DoPostList; // @addr $70ED14
    procedure CallPost(Index: Integer); // @addr $70ECB8
    procedure ClearPostList; // @addr $70ED40
  end;

  TXSerialProcList = class(TPersistentObjectList) // @size $1C
  public
    function GetSerialProc(ValueType: TDSTypeBase): TXSerialProcInfo; overload; // @addr $70EE48 @identity GetSerialProcByType
    function IndexOfSerialProc(ValueType: TDSTypeBase): Integer; overload; // @addr $70EEA8 @identity IndexOfSerialProcByType
    function GetSerialProc(const AName: AnsiString): TXSerialProcInfo; overload; // @addr $70EE2C @identity GetSerialProcByName
    function IndexOfSerialProc(const AName: AnsiString): Integer; overload; // @addr $70EE64
    function AddSerialProc: TXSerialProcInfo; // @addr $70EDF8
    destructor Destroy; override; // @addr $70EDCC
    constructor Create; override; // @addr $70ED90
    procedure DoPostList; // @addr $70EED4
    function GetSerialProc(Index: Integer): TXSerialProcInfo; overload; // @addr $70EE18
  end;

  TScriptThread = class(TThread) // @size $44
  public
    procedure Execute; override; // @addr $7058B8
    destructor Destroy; override; // @addr $705910
    constructor Create(AProgram: TDSProgram); // @addr $7058D0
  public
    FProgram: TDSProgram; // @offset $40
  end;

procedure CallScriptMethod(const Address: PtrInt; const Arguments: array of Pointer); // @addr $7059A8 @ida "void __usercall $name(int Address@<eax>, void **Arguments@<edx>, int HighIndex@<ecx>);"
procedure CallScriptProcArg(Address: PtrInt; Argument: Pointer); // @addr $7059D8
procedure CallScriptProc(const Address: PtrInt; const Arguments: array of Pointer); // @addr $7059F0 @ida "void __usercall $name(int Address@<eax>, void **Arguments@<edx>, int HighIndex@<ecx>);"
function DMScript: TXDMScript; // @addr $705944
procedure ReleaseDMScript; // @addr $705980
function IsDMScriptInitialized: Boolean; // @addr $70599C

{$IFDEF FPC}
function IsPtr(Value: Byte): Boolean;
function IsObject(Value: Pointer): Boolean;
function IsValidObject(Value: Pointer; ExpectedClass: TClass): Boolean;
function IsValidObjectAddr(Handle: PtrInt): Boolean; overload;
function IsValidObjectAddr(Handle: PtrInt; ExpectedClass: TClass): Boolean; overload;
{$ENDIF}

procedure DScriptConsoleWrite(val: AnsiString); stdcall; // @addr $705A24
procedure DScriptConsoleWriteln(val: AnsiString); stdcall; // @addr $705A80
function DScriptConsoleRead: AnsiString; stdcall; // @addr $705AF8 @ida "void __stdcall $name(char **a_Result);"
function DScriptConsoleReadln: AnsiString; stdcall; // @addr $705B1C @ida "void __stdcall $name(char **a_Result);"
procedure DScriptConsoleClear; stdcall; // @addr $705B68
procedure DScriptConsoleWriteToFile(filename: AnsiString); stdcall; // @addr $705BC4

implementation

uses debug, XDScriptCamera, XDScriptEnviroment, XDScriptGameObject, XDScriptGroup,
  XDScriptGUI, XDScriptLan, XDScriptMap, XDScriptMisc,
  XDScriptPlayer, XDScriptProject, XDScriptSound, XDScriptStateMachine,
  XDScriptTrigger, XDScriptUser, XDScriptBehaviour, XDScriptQueryMachine,
  XDScriptParser, XDScriptEditor, XDScriptDebug, XDScriptSteamAPP, XDScriptOC3, SysUtils, OSWUtils, XMisc,
  XFOWRender, XRace, XRenderer, OSWRegExpr, {$IFNDEF LINUX}Windows, {$ENDIF}Types, OSWApplicationFileIO, OSWMod, OSWGeometry, XGui, XResource{$IFNDEF FPC}, FastMM4{$ENDIF}{$IFDEF FPC}{$IFNDEF LINUX}, XLiveModSwitcher{$ENDIF}{$ENDIF}{$IFDEF CPUX86_64}{$IFDEF FPC}, XScriptBytecodeVM, XScriptHandleTable, XEnemySearchAccel{$ENDIF}{$ENDIF};

const
  ExactSerializedType: Integer = 1; // @addr $8FA4F8
  ConvertedSerializedType: Integer = 0; // @addr $8FA4FC

var
  GameScriptManager: TXDMScript; // @addr $905134
  ConsoleBuffer: AnsiString; // @addr $905138

{ @routine $7058B8 TScriptThread_Execute }
procedure TScriptThread.Execute;
begin
  if FProgram <> nil then FProgram.Evaluate;
  Terminate;
end;
{ @end $7058B8 }

{ @routine $7058D0 TScriptThread_Create }
constructor TScriptThread.Create(AProgram: TDSProgram);
begin
  FProgram := AProgram;
  FreeOnTerminate := True;
  inherited Create(False);
end;
{ @end $7058D0 }

{ @routine $705910 TScriptThread_Destroy }
destructor TScriptThread.Destroy;
begin
  if FProgram <> nil then FreeAndNil(FProgram);
  inherited Destroy;
end;
{ @end $705910 }

{$IFDEF FPC}
function IsPtr(Value: Byte): Boolean;
begin
  Result := (Value and $30) = $10;
end;

{$IFNDEF LINUX}
function IsReadableAddress(Addr: Pointer; Size: PtrUInt): Boolean; inline;
var
  MBI: TMemoryBasicInformation;
  AddrU, RegionEnd: PtrUInt;
begin
  Result := False;
  AddrU := PtrUInt(Addr);
  if AddrU < $10000 then Exit;
  {$IFDEF CPUX86_64}
  if AddrU > $00007FFFFFFF0000 then Exit;
  {$ENDIF}
  if VirtualQuery(Addr, MBI, SizeOf(MBI)) <> SizeOf(MBI) then Exit;
  if MBI.State <> MEM_COMMIT then Exit;
  if (MBI.Protect and (PAGE_NOACCESS or PAGE_GUARD)) <> 0 then Exit;
  if (MBI.Protect and (PAGE_READONLY or PAGE_READWRITE or PAGE_WRITECOPY or
      PAGE_EXECUTE_READ or PAGE_EXECUTE_READWRITE or PAGE_EXECUTE_WRITECOPY)) = 0 then Exit;
  RegionEnd := PtrUInt(MBI.BaseAddress) + PtrUInt(MBI.RegionSize);
  Result := (RegionEnd >= AddrU) and ((RegionEnd - AddrU) >= Size);
end;
{$ENDIF}

function IsObject(Value: Pointer): Boolean;
var
  VMT: PVmt;
begin
  Result := False;
  if Value = nil then Exit;
  if PtrUInt(Value) < $10000 then Exit;
  {$IFDEF CPUX86_64}
  if PtrUInt(Value) > $00007FFFFFFF0000 then Exit;
  if (PtrUInt(Value) and 7) <> 0 then Exit;
  {$ENDIF}
  {$IFNDEF LINUX}
  { Pre-verify page readability via VirtualQuery so invalid/stale pointers
    never trigger a hardware Access Violation or Win64 SEH RtlUnwindEx trap. }
  if not IsReadableAddress(Value, SizeOf(Pointer)) then Exit;
  {$ENDIF}
  try
    VMT := PPointer(Value)^;
    if VMT = nil then Exit;
    if PtrUInt(VMT) < $10000 then Exit;
    {$IFDEF CPUX86_64}
    if PtrUInt(VMT) > $00007FFFFFFF0000 then Exit;
    if (PtrUInt(VMT) and 7) <> 0 then Exit;
    {$ENDIF}
    {$IFNDEF LINUX}
    if not IsReadableAddress(VMT, 2 * SizeOf(PtrInt)) then Exit;
    {$ENDIF}
    Result := (VMT^.vInstanceSize >= SizeOf(Pointer)) and
              (VMT^.vInstanceSize < $10000000) and
              (VMT^.vInstanceSize = -VMT^.vInstanceSize2);
  except
    Result := False;
  end;
end;

function IsValidObject(Value: Pointer; ExpectedClass: TClass): Boolean;
begin
  if Value = nil then Result := False
  else Result := IsObject(Value) and (TObject(Value) is ExpectedClass);
end;

function IsValidObjectAddr(Handle: PtrInt): Boolean;
begin
  if Handle = 0 then Result := False
  else Result := IsObject(Pointer(Handle));
end;

function IsValidObjectAddr(Handle: PtrInt; ExpectedClass: TClass): Boolean;
begin
  if Handle = 0 then Result := False
  else Result := IsObject(Pointer(Handle)) and (TObject(Handle) is ExpectedClass);
end;

{$IFDEF CPUX86_64}
function ResolveScriptObjectHandle(Handle: PtrInt; ExpectedClass: TClass): TObject; inline;
begin
  if Handle <= 0 then
  begin
    Result := nil;
    Exit;
  end;
  if Handle <= High(Int32) then
  begin
    { Zero-exception O(1) fast path for 31-bit generational script handles.
      Never fall through to raw pointer dereference for stale/wrong-class handles. }
    Result := ScriptHandleToObj(TScriptHandle(Handle), ExpectedClass);
    Exit;
  end;
  { Genuine 64-bit canonical pointer (> 2 GiB): validate via zero-SEH IsObject }
  if ExpectedClass = nil then
  begin
    if IsValidObjectAddr(Handle) then
      Result := TObject(Handle)
    else
      Result := nil;
  end
  else if IsValidObjectAddr(Handle, ExpectedClass) then
    Result := TObject(Handle)
  else
    Result := nil;
end;
{$ENDIF}
{$ENDIF}

{ @routine $705944 DMScript }
function DMScript: TXDMScript;
begin
  if GameScriptManager = nil then
    GameScriptManager := TXDMScript.CreateInitialize('DMScript', nil);
  Result := GameScriptManager;
end;
{ @end $705944 }

{ @routine $705980 ReleaseDMScript }
procedure ReleaseDMScript;
begin
  if GameScriptManager <> nil then
  begin
    GameScriptManager.Free;
    GameScriptManager := nil;
  end;
end;
{ @end $705980 }

{ @routine $70599C IsDMScriptInitialized }
function IsDMScriptInitialized: Boolean;
begin
  Result := GameScriptManager <> nil;
end;
{ @end $70599C }

{$IFDEF CPUX86_64}
type
  TScriptCall0 = procedure; stdcall;
  TScriptCall1 = procedure(A0: Pointer); stdcall;
  TScriptCall2 = procedure(A0, A1: Pointer); stdcall;
  TScriptCall3 = procedure(A0, A1, A2: Pointer); stdcall;
  TScriptCall4 = procedure(A0, A1, A2, A3: Pointer); stdcall;
  TScriptCall5 = procedure(A0, A1, A2, A3, A4: Pointer); stdcall;
  TScriptCall6 = procedure(A0, A1, A2, A3, A4, A5: Pointer); stdcall;
  TScriptCall7 = procedure(A0, A1, A2, A3, A4, A5, A6: Pointer); stdcall;
  TScriptCall8 = procedure(A0, A1, A2, A3, A4, A5, A6, A7: Pointer); stdcall;
  TScriptCall9 = procedure(A0, A1, A2, A3, A4, A5, A6, A7, A8: Pointer); stdcall;
  TScriptCall10 = procedure(A0, A1, A2, A3, A4, A5, A6, A7, A8, A9: Pointer); stdcall;
  TScriptCall11 = procedure(A0, A1, A2, A3, A4, A5, A6, A7, A8, A9, A10: Pointer); stdcall;
  TScriptCall12 = procedure(A0, A1, A2, A3, A4, A5, A6, A7, A8, A9, A10, A11: Pointer); stdcall;
  TScriptCall13 = procedure(A0, A1, A2, A3, A4, A5, A6, A7, A8, A9, A10, A11, A12: Pointer); stdcall;
  TScriptCall14 = procedure(A0, A1, A2, A3, A4, A5, A6, A7, A8, A9, A10, A11, A12, A13: Pointer); stdcall;
  TScriptCall15 = procedure(A0, A1, A2, A3, A4, A5, A6, A7, A8, A9, A10, A11, A12, A13, A14: Pointer); stdcall;
  TScriptCall16 = procedure(A0, A1, A2, A3, A4, A5, A6, A7, A8, A9, A10, A11, A12, A13, A14, A15: Pointer); stdcall;
  TScriptCall17 = procedure(A0, A1, A2, A3, A4, A5, A6, A7, A8, A9, A10, A11, A12, A13, A14, A15, A16: Pointer); stdcall;
  TScriptCall18 = procedure(A0, A1, A2, A3, A4, A5, A6, A7, A8, A9, A10, A11, A12, A13, A14, A15, A16, A17: Pointer); stdcall;
  TScriptCall19 = procedure(A0, A1, A2, A3, A4, A5, A6, A7, A8, A9, A10, A11, A12, A13, A14, A15, A16, A17, A18: Pointer); stdcall;
  TScriptCall20 = procedure(A0, A1, A2, A3, A4, A5, A6, A7, A8, A9, A10, A11, A12, A13, A14, A15, A16, A17, A18, A19: Pointer); stdcall;
  TScriptCall21 = procedure(A0, A1, A2, A3, A4, A5, A6, A7, A8, A9, A10, A11, A12, A13, A14, A15, A16, A17, A18, A19, A20: Pointer); stdcall;
  TScriptCall22 = procedure(A0, A1, A2, A3, A4, A5, A6, A7, A8, A9, A10, A11, A12, A13, A14, A15, A16, A17, A18, A19, A20, A21: Pointer); stdcall;
  TScriptCall23 = procedure(A0, A1, A2, A3, A4, A5, A6, A7, A8, A9, A10, A11, A12, A13, A14, A15, A16, A17, A18, A19, A20, A21, A22: Pointer); stdcall;
  TScriptCall24 = procedure(A0, A1, A2, A3, A4, A5, A6, A7, A8, A9, A10, A11, A12, A13, A14, A15, A16, A17, A18, A19, A20, A21, A22, A23: Pointer); stdcall;

procedure InvokeScriptStdCallWin64(Entry: Pointer; const Args: array of Pointer);
begin
  if Entry = nil then Exit;
  {$IFDEF FPC}
  if IsBytecodeEntryPoint(Entry) then
  begin
    if not ExecuteBytecodeEntryPoint(Entry, Args, 'InvokeScriptStdCallWin64') then
      {$IFNDEF UTILITY}eLog('InvokeScriptStdCallWin64: bytecode VM error at 0x%x (argc=%d)', [PtrUInt(Entry), Length(Args)]){$ENDIF};
    Exit;
  end;
  if not IsNativeImageCodeAddress(Entry) then
  begin
    LogScriptVMDiagnostic(
      'Blocked non-bytecode InvokeScriptStdCallWin64 at 0x' +
      IntToHex(PtrUInt(Entry), 16) + ' (argc=' + IntToStr(Length(Args)) + ')'
    );
    {$IFNDEF UTILITY}eLog('Blocked non-bytecode InvokeScriptStdCallWin64 at 0x%x (argc=%d)', [PtrUInt(Entry), Length(Args)]){$ENDIF};
    Exit;
  end;
  {$ENDIF}
  case Length(Args) of
    0: TScriptCall0(Entry)();
    1: TScriptCall1(Entry)(Args[0]);
    2: TScriptCall2(Entry)(Args[0], Args[1]);
    3: TScriptCall3(Entry)(Args[0], Args[1], Args[2]);
    4: TScriptCall4(Entry)(Args[0], Args[1], Args[2], Args[3]);
    5: TScriptCall5(Entry)(Args[0], Args[1], Args[2], Args[3], Args[4]);
    6: TScriptCall6(Entry)(Args[0], Args[1], Args[2], Args[3], Args[4], Args[5]);
    7: TScriptCall7(Entry)(Args[0], Args[1], Args[2], Args[3], Args[4], Args[5], Args[6]);
    8: TScriptCall8(Entry)(Args[0], Args[1], Args[2], Args[3], Args[4], Args[5], Args[6], Args[7]);
    9: TScriptCall9(Entry)(Args[0], Args[1], Args[2], Args[3], Args[4], Args[5], Args[6], Args[7], Args[8]);
    10: TScriptCall10(Entry)(Args[0], Args[1], Args[2], Args[3], Args[4], Args[5], Args[6], Args[7], Args[8], Args[9]);
    11: TScriptCall11(Entry)(Args[0], Args[1], Args[2], Args[3], Args[4], Args[5], Args[6], Args[7], Args[8], Args[9], Args[10]);
    12: TScriptCall12(Entry)(Args[0], Args[1], Args[2], Args[3], Args[4], Args[5], Args[6], Args[7], Args[8], Args[9], Args[10], Args[11]);
    13: TScriptCall13(Entry)(Args[0], Args[1], Args[2], Args[3], Args[4], Args[5], Args[6], Args[7], Args[8], Args[9], Args[10], Args[11], Args[12]);
    14: TScriptCall14(Entry)(Args[0], Args[1], Args[2], Args[3], Args[4], Args[5], Args[6], Args[7], Args[8], Args[9], Args[10], Args[11], Args[12], Args[13]);
    15: TScriptCall15(Entry)(Args[0], Args[1], Args[2], Args[3], Args[4], Args[5], Args[6], Args[7], Args[8], Args[9], Args[10], Args[11], Args[12], Args[13], Args[14]);
    16: TScriptCall16(Entry)(Args[0], Args[1], Args[2], Args[3], Args[4], Args[5], Args[6], Args[7], Args[8], Args[9], Args[10], Args[11], Args[12], Args[13], Args[14], Args[15]);
    17: TScriptCall17(Entry)(Args[0], Args[1], Args[2], Args[3], Args[4], Args[5], Args[6], Args[7], Args[8], Args[9], Args[10], Args[11], Args[12], Args[13], Args[14], Args[15], Args[16]);
    18: TScriptCall18(Entry)(Args[0], Args[1], Args[2], Args[3], Args[4], Args[5], Args[6], Args[7], Args[8], Args[9], Args[10], Args[11], Args[12], Args[13], Args[14], Args[15], Args[16], Args[17]);
    19: TScriptCall19(Entry)(Args[0], Args[1], Args[2], Args[3], Args[4], Args[5], Args[6], Args[7], Args[8], Args[9], Args[10], Args[11], Args[12], Args[13], Args[14], Args[15], Args[16], Args[17], Args[18]);
    20: TScriptCall20(Entry)(Args[0], Args[1], Args[2], Args[3], Args[4], Args[5], Args[6], Args[7], Args[8], Args[9], Args[10], Args[11], Args[12], Args[13], Args[14], Args[15], Args[16], Args[17], Args[18], Args[19]);
    21: TScriptCall21(Entry)(Args[0], Args[1], Args[2], Args[3], Args[4], Args[5], Args[6], Args[7], Args[8], Args[9], Args[10], Args[11], Args[12], Args[13], Args[14], Args[15], Args[16], Args[17], Args[18], Args[19], Args[20]);
    22: TScriptCall22(Entry)(Args[0], Args[1], Args[2], Args[3], Args[4], Args[5], Args[6], Args[7], Args[8], Args[9], Args[10], Args[11], Args[12], Args[13], Args[14], Args[15], Args[16], Args[17], Args[18], Args[19], Args[20], Args[21]);
    23: TScriptCall23(Entry)(Args[0], Args[1], Args[2], Args[3], Args[4], Args[5], Args[6], Args[7], Args[8], Args[9], Args[10], Args[11], Args[12], Args[13], Args[14], Args[15], Args[16], Args[17], Args[18], Args[19], Args[20], Args[21], Args[22]);
    24: TScriptCall24(Entry)(Args[0], Args[1], Args[2], Args[3], Args[4], Args[5], Args[6], Args[7], Args[8], Args[9], Args[10], Args[11], Args[12], Args[13], Args[14], Args[15], Args[16], Args[17], Args[18], Args[19], Args[20], Args[21], Args[22], Args[23]);
  else
    raise Exception.CreateFmt('InvokeScriptStdCallWin64: unsupported argument count %d', [Length(Args)]);
  end;
end;
{$ENDIF}

{ @routine $7059A8 CallScriptMethod }
procedure CallScriptMethod(const Address: PtrInt; const Arguments: array of Pointer);
{$IFDEF CPUX86_64}
var
  Entry: Pointer;
begin
  Entry := Pointer(Address);
  if Entry = nil then Exit;
  {$IFDEF FPC}
  if IsBytecodeEntryPoint(Entry) then
  begin
    if not ExecuteBytecodeEntryPoint(Entry, Arguments, 'CallScriptMethod') then
      {$IFNDEF UTILITY}eLog('CallScriptMethod: bytecode VM error at 0x%x (argc=%d)', [PtrUInt(Entry), Length(Arguments)]){$ENDIF};
    Exit;
  end;
  if IsNativeImageCodeAddress(Entry) then
    InvokeScriptStdCallWin64(Entry, Arguments)
  else
  begin
    LogScriptVMDiagnostic(
      'Blocked non-bytecode CallScriptMethod at 0x' +
      IntToHex(PtrUInt(Entry), 16) + ' (argc=' + IntToStr(Length(Arguments)) + ')'
    );
    {$IFNDEF UTILITY}eLog('Blocked non-bytecode CallScriptMethod at 0x%x (argc=%d)', [PtrUInt(Entry), Length(Arguments)]){$ENDIF};
  end;
  {$ELSE}
  InvokeScriptStdCallWin64(Entry, Arguments);
  {$ENDIF}
end;
{$ELSE}
var
  Argument: Pointer;
  Index: Integer;
begin
  for Index := Length(Arguments) - 1 downto 0 do
  begin
    Argument := Arguments[Index];
    asm
      push Argument
    end;
  end;
  asm
    call Address
  end;
end;
{$ENDIF}
{ @end $7059A8 }

{ @routine $7059D8 CallScriptProcArg }
procedure CallScriptProcArg(Address: PtrInt; Argument: Pointer);
{$IFDEF CPUX86_64}
var
  Entry: Pointer;
begin
  Entry := Pointer(Address);
  if Entry = nil then Exit;
  {$IFDEF FPC}
  if IsBytecodeEntryPoint(Entry) then
  begin
    if not ExecuteBytecodeEntryPoint(Entry, [Argument], 'CallScriptProcArg') then
      {$IFNDEF UTILITY}eLog('CallScriptProcArg: bytecode VM error at 0x%x', [PtrUInt(Entry)]){$ENDIF};
    Exit;
  end;
  LogScriptVMDiagnostic(
    'Blocked non-bytecode CallScriptProcArg at 0x' +
    IntToHex(PtrUInt(Entry), 16)
  );
  {$IFNDEF UTILITY}eLog('Blocked non-bytecode CallScriptProcArg at 0x%x', [PtrUInt(Entry)]){$ENDIF};
  {$ELSE}
  InvokeScriptStdCallWin64(Entry, [nil, Argument]);
  {$ENDIF}
end;
{$ELSE}
begin
  asm
    push Argument
    push 0
    call Address
  end;
end;
{$ENDIF}
{ @end $7059D8 }

{ @routine $7059F0 CallScriptProc }
procedure CallScriptProc(const Address: PtrInt; const Arguments: array of Pointer);
{$IFDEF CPUX86_64}
var
  Entry: Pointer;
  {$IFNDEF FPC}
  FullArgs: array of Pointer;
  Index: Integer;
  {$ENDIF}
begin
  Entry := Pointer(Address);
  if Entry = nil then Exit;
  {$IFDEF FPC}
  if IsBytecodeEntryPoint(Entry) then
  begin
    if not ExecuteBytecodeEntryPoint(Entry, Arguments, 'CallScriptProc') then
      {$IFNDEF UTILITY}eLog('CallScriptProc: bytecode VM error at 0x%x (argc=%d)', [PtrUInt(Entry), Length(Arguments)]){$ENDIF};
    Exit;
  end;
  LogScriptVMDiagnostic(
    'Blocked non-bytecode CallScriptProc at 0x' +
    IntToHex(PtrUInt(Entry), 16) + ' (argc=' + IntToStr(Length(Arguments)) + ')'
  );
  {$IFNDEF UTILITY}eLog('Blocked non-bytecode CallScriptProc at 0x%x (argc=%d)', [PtrUInt(Entry), Length(Arguments)]){$ENDIF};
  {$ELSE}
  SetLength(FullArgs, Length(Arguments) + 1);
  FullArgs[0] := nil;
  for Index := 0 to Length(Arguments) - 1 do
    FullArgs[Index + 1] := Arguments[Index];
  InvokeScriptStdCallWin64(Entry, FullArgs);
  {$ENDIF}
end;
{$ELSE}
var
  Argument: Pointer;
  Index: Integer;
begin
  for Index := Length(Arguments) - 1 downto 0 do
  begin
    Argument := Arguments[Index];
    asm
      push Argument
    end;
  end;
  asm
    push 0
    call Address
  end;
end;
{$ENDIF}
{ @end $7059F0 }

{$IFNDEF LINUX}{$I-}{$ENDIF}

{ @routine $705A24 DScriptConsoleWrite }
procedure DScriptConsoleWrite(val: AnsiString); stdcall;
begin
  Write(val);
  ConsoleBuffer := ConsoleBuffer + val;
end;
{ @end $705A24 }

{ @routine $705A80 DScriptConsoleWriteln }
procedure DScriptConsoleWriteln(val: AnsiString); stdcall;
begin
  Writeln(val);
  ConsoleBuffer := ConsoleBuffer + val + #13#10;
end;
{ @end $705A80 }

{ @routine $705AF8 DScriptConsoleRead }
function DScriptConsoleRead: AnsiString; stdcall;
begin
  Read(Result);
  ConsoleBuffer := ConsoleBuffer + Result;
end;
{ @end $705AF8 }

{ @routine $705B1C DScriptConsoleReadln }
function DScriptConsoleReadln: AnsiString; stdcall;
begin
  Readln(Result);
  ConsoleBuffer := ConsoleBuffer + Result + #13#10;
end;
{ @end $705B1C }

{ @routine $705B68 DScriptConsoleClear }
procedure DScriptConsoleClear; stdcall;
{$IFNDEF LINUX}
var
  ScreenInfo: TConsoleScreenBufferInfo;
  Position: TCoord;
  Console: THandle;
  Index: Integer;
{$ENDIF}
begin
  {$IFNDEF LINUX}
  Console := GetStdHandle(STD_OUTPUT_HANDLE);
  GetConsoleScreenBufferInfo(Console, ScreenInfo);
  for Index := 1 to ScreenInfo.dwSize.Y do
    Writeln('');
  Position.X := 0;
  Position.Y := 0;
  SetConsoleCursorPosition(Console, Position);
  {$ENDIF}
  ConsoleBuffer := '';
end;
{ @end $705B68 }

{ @routine $705BC4 DScriptConsoleWriteToFile }
procedure DScriptConsoleWriteToFile(filename: AnsiString); stdcall;
begin
  if filename <> '' then
    SaveStringToFile(filename, ConsoleBuffer);
end;
{ @end $705BC4 }

{$I+}

{ @routine $705C14 TXDMScript_GetOrCreateLockThread }
function TXDMScript.GetOrCreateLockThread: SyncObjs.TCriticalSection;
begin
  if FThreadLock = nil then FThreadLock := SyncObjs.TCriticalSection.Create;
  Result := FThreadLock;
end;
{ @end $705C14 }

{ @routine $705C3C TXDMScript_DestroyLockThread }
procedure TXDMScript.DestroyLockThread;
begin
  if FThreadLock <> nil then FreeAndNil(FThreadLock);
end;
{ @end $705C3C }

{ @routine $705C50 TXDMScript_GetOrCreateGlobalMachine }
function TXDMScript.GetOrCreateGlobalMachine: TXStateMachine;
begin
  if FGlobalScriptMachine = nil then
  begin
    FGlobalScriptMachine := TXStateMachine.Create;
    FGlobalScriptState := TXDWSState(FGlobalScriptMachine.AddNewState);
    FGlobalScriptState.FName := '';
    FGlobalScriptState.FChanged := False;
  end;
  Result := FGlobalScriptMachine;
end;
{ @end $705C50 }

{ @routine $705CA0 TXDMScript_GetOrCreateGlobalState }
function TXDMScript.GetOrCreateGlobalState: TXBaseState;
begin
  if FGlobalScriptState = nil then
    if FGlobalScriptMachine = nil then
      GetOrCreateGlobalMachine
    else if FGlobalScriptMachine.StateCount > 0 then
      FGlobalScriptState := TXDWSState(FGlobalScriptMachine.GetStates(0))
    else
    begin
      FGlobalScriptState := TXDWSState(FGlobalScriptMachine.AddNewState);
      FGlobalScriptState.FName := '';
      FGlobalScriptState.FChanged := False;
    end;
  Result := FGlobalScriptState;
end;
{ @end $705CA0 }

{ @routine $705D10 TXDMScript_DestroyGlobalMachine }
procedure TXDMScript.DestroyGlobalMachine;
begin
  if FGlobalScriptMachine <> nil then
  begin
    FreeAndNil(FGlobalScriptMachine);
    FGlobalScriptState := nil;
  end;
end;
{ @end $705D10 }

{ @routine $705D34 TXDMScript_SetProject }
procedure TXDMScript.SetProject(Value: TXProject);
begin
  FProject := Value;
end;
{ @end $705D34 }

{ @routine $705D38 TXDMScript_GetTagObject }
function TXDMScript.GetTagObject: TObject;
begin
  if FCurrentStateMachine <> nil then
    Result := TObject(FCurrentStateMachine.FTagObjectByStateMachine)
  else
    Result := nil;
end;
{ @end $705D38 }

function TXDMScript.GetIsQueryMachine: Boolean;
begin
  if GetTagObject is TXQueryMachine then Result := True else Result := False;
end;

{ @routine $705D48 TXDMScript_GetIsGameObject }
function TXDMScript.GetIsGameObject: Boolean;
begin
  if GetTagObject is TXGameObject then
    Result := True
  else
    Result := False;
end;
{ @end $705D48 }

{ @routine $705D6C TXDMScript_GetIsGroupObject }
function TXDMScript.GetIsGroupObject: Boolean;
begin
  if GetTagObject is TXGroup then
    Result := True
  else
    Result := False;
end;
{ @end $705D6C }

{ @routine $705D90 TXDMScript_GetIsPlayerObject }
function TXDMScript.GetIsPlayerObject: Boolean;
begin
  if GetTagObject is TXPlayer then
    Result := True
  else
    Result := False;
end;
{ @end $705D90 }

function TXDMScript.GetIsTriggerObject: Boolean;
begin
  if GetTagObject is TXTrigger then Result := True else Result := False;
end;

function TXDMScript.GetIsGuiBaseControl: Boolean;
begin
  if GetTagObject is TXBaseControl then Result := True else Result := False;
end;

{ @routine $705DB4 TXDMScript_GetDateTimeManager }
function TXDMScript.GetDateTimeManager: TXDateTimeManager;
begin
  Result := ActiveManager;
end;
{ @end $705DB4 }

{ @routine $705DBC TXDMScript_GetPlayers }
function TXDMScript.GetPlayers: TXPlayers;
begin
  if FProject <> nil then
    Result := FProject.FPlayers
  else
    Result := nil;
end;
{ @end $705DBC }

{ @routine $705DCC TXDMScript_GetTriggerManager }
function TXDMScript.GetTriggerManager: TXTriggerManager;
begin
  if FProject <> nil then Result := FProject.GetTriggerManager else Result := nil;
end;
{ @end $705DCC }

{ @routine $705DE0 TXDMScript_GetAIRegionManager }
function TXDMScript.GetAIRegionManager: TXAIRegionManager;
begin
  if FProject <> nil then
    Result := FProject.GetAIRegionManager
  else
    Result := nil;
end;
{ @end $705DE0 }

{ @routine $705DF4 TXDMScript_GetCameraTrackList }
function TXDMScript.GetCameraTrackList: TXCameraTrackList;
begin
  if FProject <> nil then Result := FProject.GetCameraTrackList else Result := nil;
end;
{ @end $705DF4 }

{ @routine $705E08 TXDMScript_GetEnvironment }
function TXDMScript.GetEnvironment: TXEnvironment;
var
  Env: TXEnvironment;
begin
  Env := nil;
  if (FProject <> nil) and (FProject.RenderTree <> nil) and (FProject.RenderTree.Environment <> nil) then
    Env := TXEnvironment(FProject.RenderTree.Environment);
  Result := Env;
end;
{ @end $705E08 }

{ @routine $705E48 TXDMScript_GetQueryMachine }
function TXDMScript.GetQueryMachine: TXQueryMachine;
begin
  if FQueryMachine = nil then
  begin
    FQueryMachine := TXQueryMachine.Create(FProject);
    FQueryMachine.FLocaleTableList := FProject.Resources.FLocaleTableList;
  end;
  Result := FQueryMachine;
end;
{ @end $705E48 }

{ @routine $705E7C TXDMScript_GetMachineLibrary }
function TXDMScript.GetMachineLibrary: TXStateMachineLibrary;
begin
  if FProject <> nil then
    Result := FProject.MachineLibrary
  else
    Result := nil;
end;
{ @end $705E7C }

{ @routine $705E8C TXDMScript_DestroyQueryMachine }
procedure TXDMScript.DestroyQueryMachine;
begin
  if FQueryMachine <> nil then
  begin
    FQueryMachine.Free;
    FQueryMachine := nil;
  end;
end;
{ @end $705E8C }

{ @routine $705EA4 TXDMScript_GetGroupByInfo }
function TXDMScript.GetGroupByInfo(const PlayerName, GroupName: AnsiString): TXGroup;
var
  Player: TXPlayer;
begin
  if GetPlayers <> nil then
    Player := GetPlayers.GetPlayerByName(PlayerName)
  else
    Player := nil;
  if Player <> nil then
    Result := TXGroups(Player.FGroups).GetGroupByName(GroupName)
  else
    Result := nil;
end;
{ @end $705EA4 }

function TXDMScript.GetGameObjectByInfo(const PlayerName, ObjectName: AnsiString): TXGameObject;
begin
  if GetPlayers <> nil then
    Result := GetPlayers.GetGameObject(PlayerName, ObjectName)
  else
    Result := nil;
end;

function TXDMScript.GetTargetGameObjectByInfo(const PlayerName, ObjectName: AnsiString): TXGameObject;
begin
  if GetPlayers <> nil then
    Result := GetPlayers.GetGameObject(PlayerName, ObjectName)
  else
    Result := nil;
end;

{ @routine $705EE0 TXDMScript_GetQueryMachineResultsByHandle }
function TXDMScript.GetQueryMachineResultsByHandle(Handle: PtrInt): TXResults;
begin
  {$IFDEF CPUX86_64}{$IFDEF FPC}
  Result := TXResults(ResolveScriptObjectHandle(Handle, TXResults));
  {$ELSE}
  try
    Result := TXResults(Handle);
    if not (TObject(Result) is TXResults) then
      Result := nil;
  except
    Result := nil;
  end;
  {$ENDIF}{$ELSE}
  try
    {$IFDEF FPC}
    if IsValidObjectAddr(Handle, TXResults) then
      Result := TXResults(Handle)
    else
      Result := nil;
    {$ELSE}
    Result := TXResults(Handle);
    if not (TObject(Result) is TXResults) then
      Result := nil;
    {$ENDIF}
  except
    Result := nil;
  end;
  {$ENDIF}
end;
{ @end $705EE0 }

{ @routine $705F28 TXDMScript_GetQueryMachineQueriesByHandle }
function TXDMScript.GetQueryMachineQueriesByHandle(Handle: PtrInt): TXQueries;
begin
  {$IFDEF CPUX86_64}{$IFDEF FPC}
  Result := TXQueries(ResolveScriptObjectHandle(Handle, TXQueries));
  {$ELSE}
  try
    Result := TXQueries(Handle);
    if not (TObject(Result) is TXQueries) then
      Result := nil;
  except
    Result := nil;
  end;
  {$ENDIF}{$ELSE}
  try
    {$IFDEF FPC}
    if IsValidObjectAddr(Handle, TXQueries) then
      Result := TXQueries(Handle)
    else
      Result := nil;
    {$ELSE}
    Result := TXQueries(Handle);
    if not (TObject(Result) is TXQueries) then
      Result := nil;
    {$ENDIF}
  except
    Result := nil;
  end;
  {$ENDIF}
end;
{ @end $705F28 }

{ @routine $705F70 TXDMScript_GetQueryMachineResultByHandle }
function TXDMScript.GetQueryMachineResultByHandle(Handle: PtrInt): TXResult;
begin
  {$IFDEF CPUX86_64}{$IFDEF FPC}
  Result := TXResult(ResolveScriptObjectHandle(Handle, TXResult));
  {$ELSE}
  try
    Result := TXResult(Handle);
    if not (TObject(Result) is TXResult) then
      Result := nil;
  except
    Result := nil;
  end;
  {$ENDIF}{$ELSE}
  try
    {$IFDEF FPC}
    if IsValidObjectAddr(Handle, TXResult) then
      Result := TXResult(Handle)
    else
      Result := nil;
    {$ELSE}
    Result := TXResult(Handle);
    if not (TObject(Result) is TXResult) then
      Result := nil;
    {$ENDIF}
  except
    Result := nil;
  end;
  {$ENDIF}
end;
{ @end $705F70 }

{ @routine $705FB8 TXDMScript_GetQueryMachineQueryByHandle }
function TXDMScript.GetQueryMachineQueryByHandle(Handle: PtrInt): TXQuery;
begin
  {$IFDEF CPUX86_64}{$IFDEF FPC}
  Result := TXQuery(ResolveScriptObjectHandle(Handle, TXQuery));
  {$ELSE}
  try
    Result := TXQuery(Handle);
    if not (TObject(Result) is TXQuery) then
      Result := nil;
  except
    Result := nil;
  end;
  {$ENDIF}{$ELSE}
  try
    {$IFDEF FPC}
    if IsValidObjectAddr(Handle, TXQuery) then
      Result := TXQuery(Handle)
    else
      Result := nil;
    {$ELSE}
    Result := TXQuery(Handle);
    if not (TObject(Result) is TXQuery) then
      Result := nil;
    {$ENDIF}
  except
    Result := nil;
  end;
  {$ENDIF}
end;
{ @end $705FB8 }

{ @routine $706000 TXDMScript_GetStateMachineByHandle }
function TXDMScript.GetStateMachineByHandle(Handle: PtrInt): TXStateMachine;
begin
  {$IFDEF CPUX86_64}{$IFDEF FPC}
  Result := TXStateMachine(ResolveScriptObjectHandle(Handle, TXStateMachine));
  {$ELSE}
  try
    Result := TXStateMachine(Handle);
    if not (TObject(Result) is TXStateMachine) then
      Result := nil;
  except
    Result := nil;
  end;
  {$ENDIF}{$ELSE}
  try
    {$IFDEF FPC}
    if IsValidObjectAddr(Handle, TXStateMachine) then
      Result := TXStateMachine(Handle)
    else
      Result := nil;
    {$ELSE}
    Result := TXStateMachine(Handle);
    if not (TObject(Result) is TXStateMachine) then
      Result := nil;
    {$ENDIF}
  except
    Result := nil;
  end;
  {$ENDIF}
end;
{ @end $706000 }

{ @routine $706048 TXDMScript_GetStateByHandle }
function TXDMScript.GetStateByHandle(Handle: PtrInt): TXBaseState;
begin
  {$IFDEF CPUX86_64}{$IFDEF FPC}
  Result := TXBaseState(ResolveScriptObjectHandle(Handle, TXBaseState));
  {$ELSE}
  try
    Result := TXBaseState(Handle);
    if not (TObject(Result) is TXBaseState) then
      Result := nil;
  except
    Result := nil;
  end;
  {$ENDIF}{$ELSE}
  try
    {$IFDEF FPC}
    if IsValidObjectAddr(Handle, TXBaseState) then
      Result := TXBaseState(Handle)
    else
      Result := nil;
    {$ELSE}
    Result := TXBaseState(Handle);
    if not (TObject(Result) is TXBaseState) then
      Result := nil;
    {$ENDIF}
  except
    Result := nil;
  end;
  {$ENDIF}
end;
{ @end $706048 }

{ @routine $706090 TXDMScript_GetGameObjectByHandle }
function TXDMScript.GetGameObjectByHandle(Handle: PtrInt): TXGameObject;
begin
  {$IFDEF CPUX86_64}{$IFDEF FPC}
  Result := TXGameObject(ResolveScriptObjectHandle(Handle, TXGameObject));
  {$ELSE}
  try
    Result := TXGameObject(Handle);
    if not (TObject(Result) is TXGameObject) then
      Result := nil;
  except
    Result := nil;
  end;
  {$ENDIF}{$ELSE}
  try
    {$IFDEF FPC}
    if IsValidObjectAddr(Handle, TXGameObject) then
      Result := TXGameObject(Handle)
    else
      Result := nil;
    {$ELSE}
    Result := TXGameObject(Handle);
    if not (TObject(Result) is TXGameObject) then
      Result := nil;
    {$ENDIF}
  except
    Result := nil;
  end;
  {$ENDIF}
end;
{ @end $706090 }

{ @routine $7060D8 TXDMScript_GetGroupByHandle }
function TXDMScript.GetGroupByHandle(Handle: Integer): TXGroup;
var
  Player: TXPlayer;
  PlayerIndex, GroupIndex: Word;
begin
  Result := nil;
  if ((TGroupHandle(Handle)[ghPlayerIndex] and $8000) = $8000) and
    ((TGroupHandle(Handle)[ghGroupIndex] and $8000) = $8000) then
  begin
    PlayerIndex := TGroupHandle(Handle)[ghPlayerIndex] and not $8000;
    GroupIndex := TGroupHandle(Handle)[ghGroupIndex] and not $8000;
    if (FProject <> nil) and (FProject.FPlayers <> nil) then
    begin
      Player := FProject.FPlayers.GetPlayer(PlayerIndex);
      if (Player <> nil) and (Player.FGroups <> nil) and
        (GroupIndex < Player.FGroups.Count) then
        Result := TXGroups(Player.FGroups).GetItems(GroupIndex);
    end;
  end;
end;
{ @end $7060D8 }

{ @routine $706180 TXDMScript_GetPlayerByHandle }
function TXDMScript.GetPlayerByHandle(Handle: PtrInt): TXPlayer;
begin
  {$IFDEF CPUX86_64}{$IFDEF FPC}
  Result := TXPlayer(ResolveScriptObjectHandle(Handle, TXPlayer));
  {$ELSE}
  try
    Result := TXPlayer(Handle);
    if not (TObject(Result) is TXPlayer) then
      Result := nil;
  except
    Result := nil;
  end;
  {$ENDIF}{$ELSE}
  try
    {$IFDEF FPC}
    if IsValidObjectAddr(Handle, TXPlayer) then
      Result := TXPlayer(Handle)
    else
      Result := nil;
    {$ELSE}
    Result := TXPlayer(Handle);
    if not (TObject(Result) is TXPlayer) then
      Result := nil;
    {$ENDIF}
  except
    Result := nil;
  end;
  {$ENDIF}
end;
{ @end $706180 }

{ @routine $7061C8 TXDMScript_GetElementByHandle }
function TXDMScript.GetElementByHandle(Handle: PtrInt): TOSWBaseGuiControl;
begin
  {$IFDEF CPUX86_64}{$IFDEF FPC}
  if Handle > 0 then
    Result := TOSWBaseGuiControl(ResolveScriptObjectHandle(Handle, TOSWBaseGuiControl))
  else if Handle = 0 then
    Result := nil
  else if (FProject <> nil) and (FProject.GetGuiBaseControl <> nil) then
  begin
    case Handle of
      -1: Result := FProject.GetGuiBaseControl.FBottomLayer;
      -2: Result := FProject.GetGuiBaseControl.FInputLayer;
      -3: Result := FProject.GetGuiBaseControl.FTopLayer;
      -4: Result := FProject.GetGuiBaseControl;
    else
      Result := nil;
    end;
  end
  else
    Result := nil;
  {$ELSE}
  try
    if Handle = 0 then
      Result := nil
    else if Handle = -1 then
      Result := FProject.GetGuiBaseControl.FBottomLayer
    else if Handle = -2 then
      Result := FProject.GetGuiBaseControl.FInputLayer
    else if Handle = -3 then
      Result := FProject.GetGuiBaseControl.FTopLayer
    else if Handle = -4 then
      Result := FProject.GetGuiBaseControl
    else if TObject(Handle) is TOSWBaseGuiControl then
      Result := TOSWBaseGuiControl(Handle)
    else
      Result := nil;
  except
    Result := nil;
  end;
  {$ENDIF}{$ELSE}
  try
    if Handle = 0 then
      Result := nil
    else if Handle = -1 then
      Result := FProject.GetGuiBaseControl.FBottomLayer
    else if Handle = -2 then
      Result := FProject.GetGuiBaseControl.FInputLayer
    else if Handle = -3 then
      Result := FProject.GetGuiBaseControl.FTopLayer
    else if Handle = -4 then
      Result := FProject.GetGuiBaseControl
    else
    begin
      {$IFDEF FPC}
      if IsValidObjectAddr(Handle, TOSWBaseGuiControl) then
        Result := TOSWBaseGuiControl(Handle)
      else
        Result := nil;
      {$ELSE}
      if TObject(Handle) is TOSWBaseGuiControl then
        Result := TOSWBaseGuiControl(Handle)
      else
        Result := nil;
      {$ENDIF}
    end;
  except
    Result := nil;
  end;
  {$ENDIF}
end;
{ @end $7061C8 }

{ @routine $706270 TXDMScript_GetDetectElementByHandle }
function TXDMScript.GetDetectElementByHandle(Handle: PtrInt): TOSWBaseGuiControl;
begin
  {$IFDEF CPUX86_64}{$IFDEF FPC}
  if Handle > 0 then
    Result := TOSWBaseGuiControl(ResolveScriptObjectHandle(Handle, TOSWBaseGuiControl))
  else if Handle = 0 then
    Result := nil
  else if (FProject <> nil) and (FProject.GetGuiBaseControl <> nil) then
  begin
    case Handle of
      -1: Result := FProject.GetGuiBaseControl.FBottomLayer;
      -2: Result := FProject.GetGuiBaseControl.FInputLayer;
      -3: Result := FProject.GetGuiBaseControl.FTopLayer;
      -4: Result := FProject.GetGuiBaseControl;
    else
      Result := nil;
    end;
  end
  else
    Result := nil;
  {$ELSE}
  try
    if Handle = 0 then
      Result := nil
    else if Handle = -1 then
      Result := FProject.GetGuiBaseControl.FBottomLayer
    else if Handle = -2 then
      Result := FProject.GetGuiBaseControl.FInputLayer
    else if Handle = -3 then
      Result := FProject.GetGuiBaseControl.FTopLayer
    else if Handle = -4 then
      Result := FProject.GetGuiBaseControl
    else if (FastMM4.DetectClassInstance(Pointer(Handle)) <> nil) and (TObject(Handle) is TOSWBaseGuiControl) then
      Result := TOSWBaseGuiControl(Handle)
    else
      Result := nil;
  except
    Result := nil;
  end;
  {$ENDIF}{$ELSE}
  try
    if Handle = 0 then
      Result := nil
    else if Handle = -1 then
      Result := FProject.GetGuiBaseControl.FBottomLayer
    else if Handle = -2 then
      Result := FProject.GetGuiBaseControl.FInputLayer
    else if Handle = -3 then
      Result := FProject.GetGuiBaseControl.FTopLayer
    else if Handle = -4 then
      Result := FProject.GetGuiBaseControl
    else
    begin
      {$IFDEF FPC}
      if IsValidObjectAddr(Handle, TOSWBaseGuiControl) then
        Result := TOSWBaseGuiControl(Handle)
      else
        Result := nil;
      {$ELSE}
      if (FastMM4.DetectClassInstance(Pointer(Handle)) <> nil) and (TObject(Handle) is TOSWBaseGuiControl) then
        Result := TOSWBaseGuiControl(Handle)
      else
        Result := nil;
      {$ENDIF}
    end;
  except
    Result := nil;
  end;
  {$ENDIF}
end;
{ @end $706270 }

{ @routine $70631C TXDMScript_GetAIRegionByHandle }
function TXDMScript.GetAIRegionByHandle(Handle: PtrInt): TXAIRegion;
begin
  {$IFDEF CPUX86_64}{$IFDEF FPC}
  Result := TXAIRegion(ResolveScriptObjectHandle(Handle, TXAIRegion));
  {$ELSE}
  try
    Result := TXAIRegion(Handle);
    if not (TObject(Result) is TXAIRegion) then
      Result := nil;
  except
    Result := nil;
  end;
  {$ENDIF}{$ELSE}
  try
    {$IFDEF FPC}
    if IsValidObjectAddr(Handle, TXAIRegion) then
      Result := TXAIRegion(Handle)
    else
      Result := nil;
    {$ELSE}
    Result := TXAIRegion(Handle);
    if not (TObject(Result) is TXAIRegion) then
      Result := nil;
    {$ENDIF}
  except
    Result := nil;
  end;
  {$ENDIF}
end;
{ @end $70631C }

{ @routine $706364 TXDMScript_GetDecalByHandle }
function TXDMScript.GetDecalByHandle(Handle: PtrInt): TXDecal;
begin
  {$IFDEF CPUX86_64}{$IFDEF FPC}
  Result := TXDecal(ResolveScriptObjectHandle(Handle, TXDecal));
  {$ELSE}
  try
    Result := TXDecal(Handle);
    if not (TObject(Result) is TXDecal) then
      Result := nil;
  except
    Result := nil;
  end;
  {$ENDIF}{$ELSE}
  try
    {$IFDEF FPC}
    if IsValidObjectAddr(Handle, TXDecal) then
      Result := TXDecal(Handle)
    else
      Result := nil;
    {$ELSE}
    Result := TXDecal(Handle);
    if not (TObject(Result) is TXDecal) then
      Result := nil;
    {$ENDIF}
  except
    Result := nil;
  end;
  {$ENDIF}
end;
{ @end $706364 }

{ @routine $7063AC TXDMScript_GetTrackNodeByHandle }
function TXDMScript.GetTrackNodeByHandle(Handle: PtrInt): TXTrackNode;
begin
  {$IFDEF CPUX86_64}{$IFDEF FPC}
  Result := TXTrackNode(ResolveScriptObjectHandle(Handle, TXTrackNode));
  {$ELSE}
  try
    Result := TXTrackNode(Handle);
    if not (TObject(Result) is TXTrackNode) then
      Result := nil;
  except
    Result := nil;
  end;
  {$ENDIF}{$ELSE}
  try
    {$IFDEF FPC}
    if IsValidObjectAddr(Handle, TXTrackNode) then
      Result := TXTrackNode(Handle)
    else
      Result := nil;
    {$ELSE}
    Result := TXTrackNode(Handle);
    if not (TObject(Result) is TXTrackNode) then
      Result := nil;
    {$ENDIF}
  except
    Result := nil;
  end;
  {$ENDIF}
end;
{ @end $7063AC }

{ @routine $7063F4 TXDMScript_GetLODActorByHandle }
function TXDMScript.GetLODActorByHandle(Handle: PtrInt): TXLODActor;
begin
  {$IFDEF CPUX86_64}{$IFDEF FPC}
  Result := TXLODActor(ResolveScriptObjectHandle(Handle, TXLODActor));
  {$ELSE}
  try
    Result := TXLODActor(Handle);
    if not (TObject(Result) is TXLODActor) then
      Result := nil;
  except
    Result := nil;
  end;
  {$ENDIF}{$ELSE}
  try
    {$IFDEF FPC}
    if IsValidObjectAddr(Handle, TXLODActor) then
      Result := TXLODActor(Handle)
    else
      Result := nil;
    {$ELSE}
    Result := TXLODActor(Handle);
    if not (TObject(Result) is TXLODActor) then
      Result := nil;
    {$ENDIF}
  except
    Result := nil;
  end;
  {$ENDIF}
end;
{ @end $7063F4 }

{ @routine $70643C TXDMScript_GetParserStructByHandle }
function TXDMScript.GetParserStructByHandle(Handle: PtrInt): TOSWParserStruct;
begin
  {$IFDEF CPUX86_64}{$IFDEF FPC}
  Result := TOSWParserStruct(ResolveScriptObjectHandle(Handle, TOSWParserStruct));
  {$ELSE}
  try
    Result := TOSWParserStruct(Handle);
    if not (TObject(Result) is TOSWParserStruct) then
      Result := nil;
  except
    Result := nil;
  end;
  {$ENDIF}{$ELSE}
  try
    {$IFDEF FPC}
    if IsValidObjectAddr(Handle, TOSWParserStruct) then
      Result := TOSWParserStruct(Handle)
    else
      Result := nil;
    {$ELSE}
    Result := TOSWParserStruct(Handle);
    if not (TObject(Result) is TOSWParserStruct) then
      Result := nil;
    {$ENDIF}
  except
    Result := nil;
  end;
  {$ENDIF}
end;
{ @end $70643C }

{ @routine $706484 TXDMScript_GetLibMaterialByHandle }
function TXDMScript.GetLibMaterialByHandle(Handle: PtrInt): TOSWLibMaterial;
begin
  {$IFDEF CPUX86_64}{$IFDEF FPC}
  Result := TOSWLibMaterial(ResolveScriptObjectHandle(Handle, TOSWLibMaterial));
  {$ELSE}
  try
    Result := TOSWLibMaterial(Handle);
    if not (TObject(Result) is TOSWLibMaterial) then
      Result := nil;
  except
    Result := nil;
  end;
  {$ENDIF}{$ELSE}
  try
    {$IFDEF FPC}
    if IsValidObjectAddr(Handle, TOSWLibMaterial) then
      Result := TOSWLibMaterial(Handle)
    else
      Result := nil;
    {$ELSE}
    Result := TOSWLibMaterial(Handle);
    if not (TObject(Result) is TOSWLibMaterial) then
      Result := nil;
    {$ENDIF}
  except
    Result := nil;
  end;
  {$ENDIF}
end;
{ @end $706484 }

{ @routine $7064CC TXDMScript_GetDetectClassInstance }
function TXDMScript.GetDetectClassInstance(Handle: PtrInt): TClass;
{$IFDEF FPC}
var
  Instance: TObject;
begin
  {$IFDEF CPUX86_64}
  if Handle <= 0 then
  begin
    Result := nil;
    Exit;
  end;
  if Handle <= High(Int32) then
  begin
    Result := ScriptDetectClass(TScriptHandle(Handle));
    Exit;
  end;
  if IsValidObjectAddr(Handle, TObject) then
    Result := TObject(Handle).ClassType
  else
    Result := nil;
  {$ELSE}
  try
    if IsValidObjectAddr(Handle, TObject) then Instance := TObject(Handle)
    else Instance := nil;
    if Instance <> nil then Result := Instance.ClassType
    else Result := nil;
  except
    Result := nil;
  end;
  {$ENDIF}
{$ELSE}
var
  InstanceClass: TClass;
begin
  try
    InstanceClass := FastMM4.DetectClassInstance(Pointer(Handle));
  except
    InstanceClass := nil;
  end;
  Result := InstanceClass;
{$ENDIF}
end;
{ @end $7064CC }

{ @routine $706508 TXDMScript_CompileOptions }
function TXDMScript.CompileOptions(Debug, RangeChecking: Boolean): TDSOptions;
begin
  if Debug then
    Result := [dsoDebug, dsoGlobal]
  else
    Result := [dsoOptimization, dsoGlobal];
  if RangeChecking then
    Result := Result + [dsoRangeChecking];
end;
{ @end $706508 }

{ @routine $70653C TXDMScript_CompileCode }
function TXDMScript.CompileCode(const Code: AnsiString; AFlags: TDSOptions): TDSProgram;
begin
  Result := inherited CompileCode(Code, AFlags, '');
end;
{ @end $70653C }

{ @routine $706550 TXDMScript_Create }
constructor TXDMScript.Create(const AName: AnsiString; AFlags: TDSOptions;
  AParent: TDSBaseObject);
begin
  inherited Create(AName, AFlags, AParent);
  FParserRoot := TOSWParserStruct.Create(nil);
  FActiveParser := FParserRoot;
  FIntegerArray := TPersistentObjectList.Create;
  FIntegerArray.ReleaseStorageOnClear := False;
  FVectorArray := TAffineVectorList.Create;
  FVectorArray.ReleaseOnClear := False;
  FObjectArray := TPersistentObjectList.Create;
  FObjectArray.ReleaseStorageOnClear := False;
  FGroupList := TPersistentObjectList.Create;
  FGroupList.ReleaseStorageOnClear := False;
  FObjectList := TPersistentObjectList.Create;
  FObjectList.ReleaseStorageOnClear := False;
  FFileList := TStringList.Create;
  FIsPlayingCurrentScenarioImmediately := False;
  FFileStream := nil;
  FThreadLock := nil;
  FQueryMachine := nil;
  FEvaluationStateMachine := TXStateMachine.Create;
  RegisterUnits;
  FFramework := nil;
  FGlobalConstants := TPersistentObjectList.Create;
  FGlobalTypes := TPersistentObjectList.Create;
  FGlobalVariables := TPersistentObjectList.Create;
  FGlobalSource := '';
  FFrameworkFiles := TStringList.Create;
  FProtectedObjects := TStringList.Create;
  FPrivateObjects := TStringList.Create;
  FSerializedObjects := TStringList.Create;
  FGlobalScriptMachine := nil;
  FGlobalScriptState := nil;
end;
{ @end $706550 }

{ @routine $7066F8 TXDMScript_Destroy }
destructor TXDMScript.Destroy;
begin
  FActiveParser := nil;
  if FQueryMachine <> nil then FreeAndNil(FQueryMachine);
  DestroySerialTypes;
  DestroySerialProcList;
  CleanFramework(False);
  if FParserRoot <> nil then FreeAndNil(FParserRoot);
  if FIntegerArray <> nil then FreeAndNil(FIntegerArray);
  if FVectorArray <> nil then FreeAndNil(FVectorArray);
  if FObjectArray <> nil then FreeAndNil(FObjectArray);
  if FGroupList <> nil then FreeAndNil(FGroupList);
  if FObjectList <> nil then FreeAndNil(FObjectList);
  if FFileStream <> nil then FreeAndNil(FFileStream);
  if FFileList <> nil then FreeAndNil(FFileList);
  if FFramework <> nil then FreeAndNil(FFramework);
  if FFrameworkFiles <> nil then FreeAndNil(FFrameworkFiles);
  if FProtectedObjects <> nil then FreeAndNil(FProtectedObjects);
  if FPrivateObjects <> nil then FreeAndNil(FPrivateObjects);
  if FSerializedObjects <> nil then FreeAndNil(FSerializedObjects);
  if FGlobalVariables <> nil then FreeAndNil(FGlobalVariables);
  if FGlobalTypes <> nil then FreeAndNil(FGlobalTypes);
  if FGlobalConstants <> nil then FreeAndNil(FGlobalConstants);
  if FEvaluationStateMachine <> nil then FreeAndNil(FEvaluationStateMachine);
  DestroyGlobalMachine;
  DestroyLockThread;
  inherited Destroy;
  GameScriptManager := nil;
end;
{ @end $7066F8 }

{ @routine $706880 TXDMScript_RegisterUnits }
procedure TXDMScript.RegisterUnits;
begin
  CreateFunction('procedure ConsoleWrite(val: String)', @DScriptConsoleWrite);
  CreateFunction('procedure ConsoleWriteln(val: String)', @DScriptConsoleWriteln);
  CreateFunction(' function ConsoleRead: String', @DScriptConsoleRead);
  CreateFunction(' function ConsoleReadln: String', @DScriptConsoleReadln);
  CreateFunction('procedure ConsoleClear', @DScriptConsoleClear);
  CreateFunction('procedure ConsoleWriteToFile(filename: String)', @DScriptConsoleWriteToFile);
  XDScriptCamera.RegisterUnit(Self);
  XDScriptEnviroment.RegisterUnit(Self);
  XDScriptGameObject.RegisterUnit(Self);
  XDScriptGroup.RegisterUnit(Self);
  XDScriptGUI.RegisterUnit(Self);
  XDScriptLan.RegisterUnit(Self);
  XDScriptMap.RegisterUnit(Self);
  XDScriptMisc.RegisterUnit(Self);
  XDScriptPlayer.RegisterUnit(Self);
  XDScriptProject.RegisterUnit(Self);
  XDScriptSound.RegisterUnit(Self);
  XDScriptStateMachine.RegisterUnit(Self);
  XDScriptTrigger.RegisterUnit(Self);
  XDScriptUser.RegisterUnit(Self);
  XDScriptBehaviour.RegisterUnit(Self);
  XDScriptQueryMachine.RegisterUnit(Self);
  XDScriptParser.RegisterUnit(Self);
  XDScriptEditor.RegisterUnit(Self);
  XDScriptDebug.RegisterUnit(Self);
  XDScriptSteamAPP.RegisterUnit(Self);
  XDScriptOC3.RegisterUnit(Self);
end;
{ @end $706880 }

{ @routine $706A80 TXDMScript_ReloadGlobal }
procedure TXDMScript.ReloadGlobal(FileName: AnsiString);
var
  DefinitionsFile: AnsiString;
begin
  try
    CleanFramework(True);
    CleanGlobal;
    CleanSerialTypes;
    CleanVariables;
    CleanConstants;
    CleanTypes;
    CleanFunctions;
    CleanSpecials;
    RegisterUnits;
    if FileName = '' then
      DefinitionsFile := FGlobalDefinitionsFileName
    else
      DefinitionsFile := FileName;
    LoadGlobal(DefinitionsFile, True);
  except
    on E: Exception do
      {$IFNDEF UTILITY}eLog('TXDMScript.ReloadGlobal exception: %s: %s', [E.ClassName, E.Message]){$ENDIF};
  end;
end;
{ @end $706A80 }

{ @routine $706C9C TXDMScript_DoParseKeyIndices }
function TXDMScript.DoParseKeyIndices(const Key: AnsiString;
  var KeyName, Remaining: AnsiString; var LowerBound: Integer): Integer;
var
  Index, Subindex: Integer;
  Count, Subcount, Destination: Integer;
  Text, Part, LowText, HighText: AnsiString;
  LowerBounds, UpperBounds: array of Integer;

  // @nested $706B88 SeparateOp
  function SeparateOp(const Text: AnsiString;
    var Left, Right: AnsiString): Boolean; // @addr $706B88
  var
    Separator: Integer;
  begin
    Separator := Pos('..', Text);
    if Separator > 1 then
    begin
      Left := Trim(Copy(Text, 1, Separator - 1));
      Right := Trim(Copy(Text, Separator + 2, Length(Text) - Separator + 1));
      Result := True;
    end
    else
    begin
      Left := Text;
      Right := Text;
      Result := False;
    end;
  end;

  // @nested $706C68 ConstToNumber
  procedure ConstToNumber(var Text: AnsiString); // @addr $706C68
  var
    Constant: TDSConstant;
  begin
    if not IsStrANumber(Text) then
    begin
      Constant := GetConstByName(Text);
      if Constant <> nil then
        Text := Constant.TextValue;
    end;
  end;

begin
  if IsDelimiterCharExists(Key, '[') and (GetDelimiterStringCount(Key, '[', '"') > 1) then
  begin
    KeyName := GetDelimiterStringByIndex(Key, '[', '"', 0);
    Count := GetDelimiterStringCount(Key, '[', '"');
    SetLength(LowerBounds, Count - 1);
    SetLength(UpperBounds, Count - 1);
    Destination := 0;
    for Index := 1 to Count - 1 do
    begin
      Text := GetDelimiterStringByIndex(Key, '[', '"', Index);
      Text := StringReplace(Text, ']', '', [rfReplaceAll]);
      Text := Trim(Text);
      if IsDelimiterCharExists(Text, ',') then
      begin
        Subcount := GetDelimiterStringCount(Text, ',', '"');
        if Subcount > 1 then
        begin
          SetLength(LowerBounds, Length(LowerBounds) + Subcount - 1);
          SetLength(UpperBounds, Length(UpperBounds) + Subcount - 1);
        end;
        for Subindex := 0 to Subcount - 1 do
        begin
          Part := GetDelimiterStringByIndex(Text, ',', '"', Subindex);
          Part := Trim(Part);
          if not IsStrANumber(Part) then
          begin
            SeparateOp(Part, LowText, HighText);
            ConstToNumber(LowText);
            ConstToNumber(HighText);
          end
          else
          begin
            LowText := Part;
            HighText := Part;
          end;
          LowerBounds[Destination] := StrToIntDef(LowText, 0);
          UpperBounds[Destination] := StrToIntDef(HighText, 0);
          Destination := Destination + 1;
        end;
      end
      else
      begin
        if not IsStrANumber(Text) then
        begin
          SeparateOp(Text, LowText, HighText);
          ConstToNumber(LowText);
          ConstToNumber(HighText);
        end
        else
        begin
          LowText := Text;
          HighText := Text;
        end;
        LowerBounds[Destination] := StrToIntDef(LowText, 0);
        UpperBounds[Destination] := StrToIntDef(HighText, 0);
        Destination := Destination + 1;
      end;
    end;
  end
  else
  begin
    KeyName := Key;
    SetLength(LowerBounds, 1);
    SetLength(UpperBounds, 1);
    LowerBounds[0] := 0;
    UpperBounds[0] := 0;
  end;
  if Length(UpperBounds) > 1 then
  begin
    Remaining := '';
    for Index := 1 to Length(UpperBounds) - 1 do
    begin
      if LowerBounds[Index] = UpperBounds[Index] then
      begin
        if Remaining = '' then
          Remaining := IntToStr(UpperBounds[Index])
        else
          Remaining := Remaining + ',' + IntToStr(UpperBounds[Index]);
      end
      else if Remaining = '' then
        Remaining := IntToStr(LowerBounds[Index]) + '..' + IntToStr(UpperBounds[Index])
      else
        Remaining := Remaining + ',' + IntToStr(LowerBounds[Index]) + '..' + IntToStr(UpperBounds[Index]);
    end;
    Remaining := KeyName + '[' + Remaining + ']';
  end
  else
    Remaining := KeyName;
  LowerBound := LowerBounds[0];
  Result := UpperBounds[0];
  LowerBounds := nil;
  UpperBounds := nil;
end;
{ @end $706C9C }

{ @routine $70715C TXDMScript_GetParseLengthOfArray }
function TXDMScript.GetParseLengthOfArray(LowerBound, UpperBound: Integer): Integer;
begin
  if LowerBound = UpperBound then
  begin
    Result := UpperBound;
    Exit;
  end;
  Result := UpperBound - LowerBound + 1;
end;
{ @end $70715C }

{ @routine $70716C TXDMScript_GetParseLowOfArray }
function TXDMScript.GetParseLowOfArray(LowerBound, UpperBound: Integer): Integer;
begin
  if LowerBound = UpperBound then
  begin
    Result := 0;
    Exit;
  end;
  Result := LowerBound;
end;
{ @end $70716C }

{ @routine $707178 TXDMScript_GetParseHighOfArray }
function TXDMScript.GetParseHighOfArray(LowerBound, UpperBound: Integer): Integer;
begin
  if LowerBound = UpperBound then
  begin
    Result := UpperBound - 1;
    Exit;
  end;
  Result := UpperBound;
end;
{ @end $707178 }

{ @routine $707184 TXDMScript_IsParseArray }
function TXDMScript.IsParseArray(const Key: AnsiString): Boolean;
var
  LowerBound: Integer;
  KeyName, Remaining: AnsiString;
  UpperBound: Integer;
begin
  UpperBound := DoParseKeyIndices(Key, KeyName, Remaining, LowerBound);
  Result := GetParseLengthOfArray(LowerBound, UpperBound) > 0;
end;
{ @end $707184 }

function TXDMScript.GetParseKeyOfArray(const Key: AnsiString): AnsiString;
var
  LowerBound: Integer;
  KeyName, Remaining: AnsiString;
begin
  DoParseKeyIndices(Key, KeyName, Remaining, LowerBound);
  Result := KeyName;
end;

{ @routine $7071F0 TXDMScript_GetTypeBase }
function TXDMScript.GetTypeBase(const Name: AnsiString; Scope: TDSTypeClass): TDSTypeBase;
begin
  Result := BuiltInOrignByName(Name);
  if not Assigned(Result) then
  begin
    if not Assigned(Scope) then Result := GetTypeByName(Name)
    else Result := Scope.GetTypeByName(Name);
  end;
end;
{ @end $7071F0 }

{ @routine $707220 TXDMScript_GetOrCreateTypeBase }
function TXDMScript.GetOrCreateTypeBase(const Name: AnsiString; Scope: TDSTypeClass): TDSTypeBase;
var
  UpperBound, LowerBound: Integer;
  KeyName, Remaining, ArrayName: AnsiString;
  ArrayType, ValueType: TDSTypeBase;
begin
  UpperBound := DoParseKeyIndices(Name, KeyName, Remaining, LowerBound);
  ValueType := BuiltInOrignByName(Remaining);
  if ValueType = nil then
    if Scope = nil then
      ValueType := GetTypeByName(DSTypeArraySyntaxToName(Remaining))
    else
      ValueType := Scope.GetTypeByName(DSTypeArraySyntaxToName(Remaining));
  if (ValueType = nil) and (GetParseLengthOfArray(LowerBound, UpperBound) > 0) then
    ValueType := GetOrCreateTypeBase(Remaining, Scope);
  if (ValueType <> nil) and (GetParseLengthOfArray(LowerBound, UpperBound) > 0) then
  begin
    ArrayName := DSTypeArrayName(GetParseLowOfArray(LowerBound, UpperBound),
      GetParseHighOfArray(LowerBound, UpperBound), ValueType, '');
    if Scope = nil then
    begin
      ArrayType := GetTypeByName(ArrayName);
      if ArrayType = nil then
      begin
        ArrayType := CreateArrayType(ArrayName, GetParseLowOfArray(LowerBound, UpperBound),
          GetParseHighOfArray(LowerBound, UpperBound), ValueType);
        if ArrayType <> nil then
          FGlobalTypes.Add(ArrayType)
        else
          {$IFNDEF UTILITY}eLog('GetOrCreateTypeBase() - failed to create array: ' + ArrayName){$ENDIF};
      end;
    end
    else
    begin
      ArrayType := Scope.GetTypeByName(ArrayName);
      if ArrayType = nil then
      begin
        ArrayType := Scope.CreateArrayType(ArrayName, [], GetParseLowOfArray(LowerBound, UpperBound),
          GetParseHighOfArray(LowerBound, UpperBound), ValueType);
        {$IFNDEF UTILITY}
        if ArrayType = nil then
          eLog('GetOrCreateTypeBase() - failed to create array: ' + ArrayName);
        {$ENDIF}
      end;
    end;
    ValueType := ArrayType;
  end;
  Result := ValueType;
end;
{ @end $707220 }

{ @routine $70746C TXDMScript_LoadGlobalFromMods }
procedure TXDMScript.LoadGlobalFromMods(LoadConstants, LoadClasses, LoadVariables: Boolean);
var
  Index: Integer;
  Stream: TStream;
  Parser: TOSWParserEx;
begin
  if ApplicationFileIOStored then
    for Index := 0 to ApplicationFileIO.FMods.GetCount - 1 do
      if not ApplicationFileIO.FMods.GetMod(Index).FDisabled and
        ApplicationFileIO.FMods.GetMod(Index).FileExist(
          ApplicationFileIO.FMods.Normalize(FGlobalDefinitionsFileName)) then
      begin
        Stream := ApplicationFileIO.FMods.GetMod(Index).FileStream(
          ApplicationFileIO.FMods.Normalize(FGlobalDefinitionsFileName), fmShareDenyNone, True);
        if Stream <> nil then
          try
            Parser := TOSWParserEx.Create;
            Parser.LoadFromStream(Stream);
            LoadGlobal(Parser, False, LoadConstants, LoadClasses, LoadVariables, False);
            {$IFDEF FPC}{$IFNDEF LINUX}
            if IsLiveModReloadInProgress then
              PumpReloadMessages(FProject, 2, 12);
            {$ENDIF}{$ENDIF}
          finally
            Parser.Free;
            Stream.Free;
          end;
      end;
end;
{ @end $70746C }

{ @routine $7075F4 TXDMScript_LoadGlobal }
procedure TXDMScript.LoadGlobal(Parser: TOSWParserEx; Clean, LoadConstants, LoadClasses,
  LoadVariables, MarkClasses: Boolean);
var
  Variable: TDSVariable;
  ValueType: TDSTypeBase;
  ClassType: TDSTypeClass;
  Index, MemberIndex: Integer;
  Storage: Pointer;
  Node, Entry: TOSWParserStruct;
  Constant: TDSConstant;
begin
  if (Parser <> nil) and (Parser.GetCount > 0) then
  begin
    if Clean then
      CleanGlobal;
    Node := Parser.GetSection(0);
    if LoadConstants then
      for Index := 0 to Node.GetCount - 1 do
      begin
        Entry := Node.GetChildByIndex(Index);
        Constant := GetConstByName(Entry.Name);
        if Constant = nil then
        begin
          Constant := TDSConstant(CreateConstant(Entry.Name + '=' + Entry.Value));
          if Constant <> nil then
            FGlobalConstants.Add(Constant)
          else
            {$IFNDEF UTILITY}eLog('LoadGlobal() - failed to create constant: ' + Entry.Name + '=' + Entry.Value){$ENDIF};
        end
        else if not Clean then
          ChangeConstant(Entry.Name + '=' + Entry.Value, Constant)
        else
          {$IFNDEF UTILITY}eLog('LoadGlobal() - already existed constant: ' + Entry.Name + '=' + Entry.Value){$ENDIF};
      end;
    if LoadClasses or LoadVariables then
      if Parser.GetCount > 1 then
      begin
        Node := Parser.GetSection(1);
        for Index := 0 to Node.GetCount - 1 do
        begin
          Entry := Node.GetChildByIndex(Index);
          if Entry.GetCount > 0 then
          begin
            if LoadClasses then
            begin
              ClassType := TDSTypeClass(GetTypeByName(Entry.Name));
              if ClassType = nil then
                ClassType := TDSTypeClass(CreateClassType(Entry.Name, dstPackedSize4, nil, True));
              if ClassType <> nil then
              begin
                for MemberIndex := 0 to Entry.GetCount - 1 do
                begin
                  ValueType := GetOrCreateTypeBase(Entry.GetChildByIndex(MemberIndex).Value, ClassType);
                  if ValueType <> nil then
                  begin
                    Variable := ClassType.GetVarByName(Entry.GetChildByIndex(MemberIndex).Name);
                    if Variable = nil then
                    begin
                      Variable := ClassType.CreateVariable(Entry.GetChildByIndex(MemberIndex).Name,
                        [dsoOptimization, dsoVisPublic], ValueType, 0, Point(0, 0));
                      {$IFNDEF UTILITY}
                      if Variable = nil then
                        eLog('LoadGlobal() - failed to create member of class: ' +
                          Entry.Name + '::' + Entry.GetChildByIndex(MemberIndex).Name + '=' +
                          Entry.GetChildByIndex(MemberIndex).Value);
                      {$ENDIF}
                    end
                    else if Clean then
                      {$IFNDEF UTILITY}eLog('LoadGlobal() - already existed member of class: ' +
                        Entry.Name + '::' + Entry.GetChildByIndex(MemberIndex).Name + '=' +
                        Entry.GetChildByIndex(MemberIndex).Value){$ENDIF}
                    else if (Variable.ValueType <> ValueType) and not (dsoSizeClose in ClassType.Flags) then
                    begin
                      {$IFNDEF UTILITY}eLog('LoadGlobal() - recreate existed member of class: ' +
                        Entry.Name + '::' + Entry.GetChildByIndex(MemberIndex).Name + '=' +
                        Entry.GetChildByIndex(MemberIndex).Value){$ENDIF};
                      ClassType.RemoveVariable(Variable);
                      FreeAndNil(Variable);
                      Variable := ClassType.CreateVariable(Entry.GetChildByIndex(MemberIndex).Name,
                        [dsoOptimization, dsoVisPublic], ValueType, 0, Point(0, 0));
                      {$IFNDEF UTILITY}
                      if Variable = nil then
                        eLog('LoadGlobal() - failed to create member of class: ' +
                          Entry.Name + '::' + Entry.GetChildByIndex(MemberIndex).Name + '=' +
                          Entry.GetChildByIndex(MemberIndex).Value);
                      {$ENDIF}
                    end;
                  end
                  else
                    {$IFNDEF UTILITY}eLog('LoadGlobal() - failed to create member of class: ' +
                      Entry.Name + '::' + Entry.GetChildByIndex(MemberIndex).Name + '=' +
                      Entry.GetChildByIndex(MemberIndex).Value){$ENDIF};
                end;
                if MarkClasses then
                  ClassType.EditClose;
                if FGlobalTypes.IndexOf(ClassType) = -1 then
                  FGlobalTypes.Add(ClassType);
              end
              else
                {$IFNDEF UTILITY}eLog('LoadGlobal() - failed to create class: ' + Entry.Name){$ENDIF};
            end;
          end
          else if LoadVariables then
          begin
            Variable := GetVarByName(Entry.Name);
            if Variable <> nil then
            begin
              {$IFNDEF UTILITY}
              if Clean then
                eLog('LoadGlobal() - already existed variable: ' + Entry.Name + '=' + Entry.Value);
              {$ENDIF}
            end
            else
            begin
              ValueType := GetOrCreateTypeBase(Entry.Value, nil);
              if ValueType <> nil then
              begin
                GetMem(Storage, ValueType.GetSize);
                FillChar(Storage^, ValueType.GetSize, 0);
                Variable := CreateVariable(Entry.Name, ValueType, Storage);
                if Variable = nil then
                begin
                  FreeMem(Storage);
                  {$IFNDEF UTILITY}eLog('LoadGlobal() - failed to create variable: ' + Entry.Name + '=' + Entry.Value){$ENDIF};
                end
                else
                  FGlobalVariables.Add(Variable);
              end;
            end;
          end;
        end;
      end;
  end;
end;
{ @end $7075F4 }

{ @routine $707DDC TXDMScript_LoadGlobalFile }
procedure TXDMScript.LoadGlobal(const FileName: AnsiString; Clean: Boolean); // @identity LoadGlobalFile
var
  ModsDisabled: Boolean;
  Index: Integer;
  FrameworkFile: AnsiString;
  Parser, FrameworkParser: TOSWParserEx;
  Node: TOSWParserStruct;
begin
  Parser := TOSWParserEx.Create;
  if ApplicationFileIOStored then
  begin
    ModsDisabled := ApplicationFileIO.FMods.FDisabled;
    ApplicationFileIO.FMods.FDisabled := True;
  end;
  if Parser.LoadFromFile(FileName) and (Parser.GetCount > 0) then
  begin
    FGlobalDefinitionsFileName := FileName;
    LoadGlobal(Parser, Clean, True, True, False, False);
    LoadGlobalFromMods(True, True, False);
    {$IFDEF FPC}{$IFNDEF LINUX}
    if IsLiveModReloadInProgress then
      PumpReloadMessages(FProject, 2, 15);
    {$ENDIF}{$ENDIF}
    for Index := 0 to FGlobalTypes.Count - 1 do
      TDSTypeBase(FGlobalTypes.List^[Index]).EditClose;
    LoadGlobal(Parser, False, False, False, True, False);
    LoadGlobalFromMods(False, False, True);
    {$IFDEF FPC}{$IFNDEF LINUX}
    if IsLiveModReloadInProgress then
      PumpReloadMessages(FProject, 2, 22);
    {$ENDIF}{$ENDIF}
    FrameworkParser := nil;
    Node := Parser.GetSection(2);
    if Node <> nil then
    begin
      FrameworkFile := Node.ReadAsString('framework', '');
      if FrameworkFile <> '' then
      begin
        FrameworkParser := TOSWParserEx.Create;
        if FrameworkParser.LoadFromFile(FrameworkFile) and (FrameworkParser.GetCount > 0) then
          Node := FrameworkParser.GetSection(0)
        else
          FreeAndNil(FrameworkParser);
      end;
    end;
    LoadFrameworkFromMods(FrameworkFile, Node);
    if ApplicationFileIOStored then
      ApplicationFileIO.FMods.FDisabled := ModsDisabled;
    LoadFramework(Node, Clean);
    if FrameworkParser <> nil then
      FrameworkParser.Free;
  end
  else if ApplicationFileIOStored then
    ApplicationFileIO.FMods.FDisabled := ModsDisabled;
  Parser.Free;
end;
{ @end $707DDC }

{ @routine $707FD4 TXDMScript_CleanGlobal }
procedure TXDMScript.CleanGlobal;
var
  Index: Integer;
  Variable: TDSVariable;
  ValueType: TDSTypeBase;
  Constant: TDSConstant;
begin
  {$IFDEF CPUX86_64}{$IFDEF FPC}
  InvalidateEnemySearchAccel;
  {$ENDIF}{$ENDIF}
  for Index := 0 to FGlobalVariables.Count - 1 do
  begin
    Variable := TDSVariable(FGlobalVariables.List^[Index]);
    RemoveVariable(Variable);
    if Variable.Address <> nil then
      FreeMem(Variable.Address);
    Variable.Destroy;
  end;
  FGlobalVariables.Clear;
  for Index := 0 to FGlobalTypes.Count - 1 do
  begin
    ValueType := TDSTypeBase(FGlobalTypes.List^[Index]);
    {$IFDEF CPUX86_64}{$IFDEF FPC}
    ScriptUnregisterObj(ValueType);
    {$ENDIF}{$ENDIF}
    RemoveType(ValueType);
    ValueType.Destroy;
  end;
  FGlobalTypes.Clear;
  for Index := 0 to FGlobalConstants.Count - 1 do
  begin
    Constant := TDSConstant(FGlobalConstants.List^[Index]);
    RemoveConstant(Constant);
    Constant.Destroy;
  end;
  FGlobalConstants.Clear;
end;
{ @end $707FD4 }

{ @routine $70816C TXDMScript_LoadFrameworkFromMods }
procedure TXDMScript.LoadFrameworkFromMods(const FileName: AnsiString; Node: TOSWParserStruct);
var
  FrameworkFile: AnsiString;
  Stream, FrameworkStream: TStream;
  ModIndex, Index: Integer;
  Parser, FrameworkParser: TOSWParserEx;
  Framework, NewEntry, Entry, Section: TOSWParserStruct;
  Files, ProtectedList, PrivateList, SerializedList, SerialProcs: TOSWParserStruct;

  // @nested $7080A8 IsValueExists
  function IsValueExists(Node: TOSWParserStruct; const Value: AnsiString): Boolean; overload; // @addr $7080A8 @identity ParserHasValue
  var
    Index: Integer;
  begin
    Result := False;
    if Node <> nil then
      for Index := 0 to Node.GetCount - 1 do
        if SameText(Value, Node.GetChildByIndex(Index).Value) then
        begin
          Result := True;
          Break;
        end;
  end;

  // @nested $7080FC IsValueExists
  function IsValueExists(Node: TOSWParserStruct; const Name, Value: AnsiString): Boolean; overload; // @addr $7080FC @identity ParserHasNamedValue
  var
    Index: Integer;
  begin
    Result := False;
    if Node <> nil then
      for Index := 0 to Node.GetCount - 1 do
        if SameText(Name, Node.GetChildByIndex(Index).Name) and SameText(Value, Node.GetChildByIndex(Index).Value) then
        begin
          Result := True;
          Break;
        end;
  end;

begin
  if ApplicationFileIOStored then
    if Node <> nil then
    begin
      Files := Node.GetChild('files');
      ProtectedList := Node.GetChild('protected');
      PrivateList := Node.GetChild('private');
      SerializedList := Node.GetChild('serialized');
      SerialProcs := Node.GetChild('serialproc');
      for ModIndex := 0 to ApplicationFileIO.FMods.GetCount - 1 do
        if not ApplicationFileIO.FMods.GetMod(ModIndex).FDisabled and
          (ApplicationFileIO.FMods.GetMod(ModIndex).FileExist(
            ApplicationFileIO.FMods.Normalize(FGlobalDefinitionsFileName)) or
          ((FileName <> '') and ApplicationFileIO.FMods.GetMod(ModIndex).FileExist(
            ApplicationFileIO.FMods.Normalize(FileName)))) then
          try
            Parser := nil;
            Stream := nil;
            FrameworkParser := nil;
            Framework := nil;
            Stream := ApplicationFileIO.FMods.GetMod(ModIndex).FileStream(
              ApplicationFileIO.FMods.Normalize(FGlobalDefinitionsFileName), fmShareDenyNone, True);
            if Stream <> nil then
            begin
              Parser := TOSWParserEx.Create;
              Parser.LoadFromStream(Stream);
              Framework := Parser.GetSection(2);
              if Framework <> nil then
              begin
                FrameworkFile := Framework.ReadAsString('framework', '');
                if FrameworkFile <> '' then
                  if ApplicationFileIO.FMods.GetMod(ModIndex).FileExist(
                    ApplicationFileIO.FMods.Normalize(FrameworkFile)) then
                  begin
                    FrameworkStream := ApplicationFileIO.FMods.GetMod(ModIndex).FileStream(
                      ApplicationFileIO.FMods.Normalize(FrameworkFile), fmShareDenyNone, True);
                    FrameworkParser := TOSWParserEx.Create;
                    FrameworkParser.LoadFromStream(FrameworkStream);
                    if FrameworkParser.GetCount > 0 then
                      Framework := FrameworkParser.GetSection(0)
                    else
                      FreeAndNil(FrameworkParser);
                    if FrameworkStream <> nil then
                      FreeAndNil(FrameworkStream);
                  end;
              end
              else if Parser <> nil then
                FreeAndNil(Parser);
              if Stream <> nil then
                FreeAndNil(Stream);
            end
            else if FileName <> '' then
            begin
              Stream := ApplicationFileIO.FMods.GetMod(ModIndex).FileStream(
                ApplicationFileIO.FMods.Normalize(FileName), fmShareDenyNone, True);
              Parser := TOSWParserEx.Create;
              Parser.LoadFromStream(Stream);
              if Parser.GetCount > 0 then
                Framework := Parser.GetSection(0)
              else
                FreeAndNil(Parser);
              if Stream <> nil then
                FreeAndNil(Stream);
            end;
            if Framework <> nil then
            begin
              Section := Framework.GetChild('files');
              if Section <> nil then
                for Index := 0 to Section.GetCount - 1 do
                  if not IsValueExists(Files, Section.GetChildByIndex(Index).Value) then
                  begin
                    if Files = nil then
                      Files := Node.AddChild('files');
                    Files.AddChild('*').Value := Section.GetChildByIndex(Index).Value;
                  end;
              Section := Framework.GetChild('protected');
              if Section <> nil then
                for Index := 0 to Section.GetCount - 1 do
                  if not IsValueExists(ProtectedList, Section.GetChildByIndex(Index).Value) then
                  begin
                    if ProtectedList = nil then
                      ProtectedList := Node.AddChild('protected');
                    ProtectedList.AddChild('*').Value := Section.GetChildByIndex(Index).Value;
                  end;
              Section := Framework.GetChild('private');
              if Section <> nil then
                for Index := 0 to Section.GetCount - 1 do
                  if not IsValueExists(PrivateList, Section.GetChildByIndex(Index).Value) then
                  begin
                    if PrivateList = nil then
                      PrivateList := Node.AddChild('private');
                    PrivateList.AddChild('*').Value := Section.GetChildByIndex(Index).Value;
                  end;
              Section := Framework.GetChild('serialized');
              if Section <> nil then
                for Index := 0 to Section.GetCount - 1 do
                  if not IsValueExists(SerializedList, Section.GetChildByIndex(Index).Value) then
                  begin
                    if SerializedList = nil then
                      SerializedList := Node.AddChild('serialized');
                    SerializedList.AddChild('*').Value := Section.GetChildByIndex(Index).Value;
                  end;
              Section := Framework.GetChild('serialproc');
              if Section <> nil then
                for Index := 0 to Section.GetCount - 1 do
                begin
                  Entry := Section.GetChildByIndex(Index);
                  if not IsValueExists(SerialProcs, 'type', Entry.ReadAsString('type', '')) then
                  begin
                    if SerialProcs = nil then
                      SerialProcs := Node.AddChild('serialproc');
                    NewEntry := SerialProcs.AddChild('*');
                    NewEntry.WriteAsString('type', Entry.ReadAsString('type', ''));
                    NewEntry.WriteAsString('serproc', Entry.ReadAsString('serproc', ''));
                    NewEntry.WriteAsString('unsproc', Entry.ReadAsString('unsproc', ''));
                    NewEntry.WriteAsString('sizproc', Entry.ReadAsString('sizproc', ''));
                    NewEntry.WriteAsString('postproc', Entry.ReadAsString('postproc', ''));
                    NewEntry.WriteAsString('seekproc', Entry.ReadAsString('seekproc', ''));
                    NewEntry.WriteAsString('over', Entry.ReadAsString('over', ''));
                  end;
                end;
            end;
          finally
            if Stream <> nil then
              FreeAndNil(Stream);
            if Parser <> nil then
              FreeAndNil(Parser);
            if FrameworkParser <> nil then
              FreeAndNil(FrameworkParser);
            {$IFDEF FPC}{$IFNDEF LINUX}
            if IsLiveModReloadInProgress then
              PumpReloadMessages(FProject, 2, 25);
            {$ENDIF}{$ENDIF}
          end;
    end;
end;
{ @end $70816C }

{ @routine $7089B8 TXDMScript_LoadFramework }
procedure TXDMScript.LoadFramework(Node: TOSWParserStruct; Rebuild: Boolean);
var
  Index: Integer;
  Info: TXSerialProcInfo;
  Entry, Section: TOSWParserStruct;
begin
  if Node <> nil then
  begin
    CleanFrameworkCode;
    FGlobalSource := Node.ReadAsStrings('code', FGlobalSource, True);
    Section := Node.GetChild('files');
    if Section <> nil then
      for Index := 0 to Section.GetCount - 1 do
      begin
        FFrameworkFiles.Add(Section.GetChildByIndex(Index).Value);
        FGlobalSource := FGlobalSource + #13#10 + '//#include<' +
          Section.GetChildByIndex(Index).Value + '>' + #13#10 +
          LoadStringFromFile(Section.GetChildByIndex(Index).Value);
        {$IFDEF FPC}{$IFNDEF LINUX}
        if IsLiveModReloadInProgress and (Section.GetCount > 0) then
          PumpReloadMessages(FProject, 2, 25 + ((Index + 1) * 30) div Section.GetCount);
        {$ENDIF}{$ENDIF}
      end;
    Section := Node.GetChild('protected');
    if Section <> nil then
      for Index := 0 to Section.GetCount - 1 do
        FProtectedObjects.Add(Section.GetChildByIndex(Index).Value);
    Section := Node.GetChild('private');
    if Section <> nil then
      for Index := 0 to Section.GetCount - 1 do
        FPrivateObjects.Add(Section.GetChildByIndex(Index).Value);
    Section := Node.GetChild('serialized');
    if Section <> nil then
      for Index := 0 to Section.GetCount - 1 do
        FSerializedObjects.Add(Section.GetChildByIndex(Index).Value);
    Section := Node.GetChild('serialproc');
    if Section <> nil then
    begin
      if FSerialProcList = nil then
        GetOrCreateSerialProcList;
      for Index := 0 to Section.GetCount - 1 do
      begin
        Entry := Section.GetChildByIndex(Index);
        Info := FSerialProcList.AddSerialProc;
        Info.TypeName := Entry.ReadAsString('type', '');
        Info.SerializeName := Entry.ReadAsString('serproc', '');
        Info.UnserializeName := Entry.ReadAsString('unsproc', '');
        Info.SerializeSizeName := Entry.ReadAsString('sizproc', '');
        Info.UnserializePostName := Entry.ReadAsString('postproc', '');
        Info.UnserializeSeekName := Entry.ReadAsString('seekproc', '');
        Info.ReplacesDefault := Entry.ReadAsBoolean('over', False);
      end;
    end;
    FBeforeSerializeName := Node.ReadAsString('serialbeforeproc', '');
    FAfterSerializeName := Node.ReadAsString('serialafterproc', '');
    FFinalSerializeName := Node.ReadAsString('serialfinalproc', '');
    FBeforeUnserializeName := Node.ReadAsString('unserialbeforeproc', '');
    FAfterUnserializeName := Node.ReadAsString('unserialafterproc', '');
    FFinalUnserializeName := Node.ReadAsString('unserialfinalproc', '');
    FFrameworkDebug := Node.ReadAsBoolean('optdebugenabled', FFrameworkDebug);
    FFrameworkRangeChecking := Node.ReadAsBoolean('optrangechecking', FFrameworkRangeChecking);
    CompileFramework(Rebuild, True, FFrameworkDebug, FFrameworkRangeChecking);
    OnCodeChanged(Self);
  end
  else
    CleanFramework(Rebuild);
end;
{ @end $7089B8 }

{ @routine $709000 TXDMScript_CompileFramework }
procedure TXDMScript.CompileFramework(Rebuild, Execute, Debug, RangeChecking: Boolean);
var
  Index: Integer;
  DepthOfViewFunction, SteamProgressFunction: AnsiString;
  VariableSymbol: TDSVariable;
  FunctionSymbol: TDSFunction;
  TypeSymbol: TDSTypeBase;
  ConstantSymbol: TDSConstant;
begin
  if FProject <> nil then
  begin
    if (FProject.RenderTree <> nil) and (FProject.RenderTree.FFogOfWar <> nil) then
      DepthOfViewFunction := FProject.RenderTree.FFogOfWar.FLineOfSight.GetDOVName
    else
      DepthOfViewFunction := '';
    if FProject.Races <> nil then
      FProject.Races.ResetFunctionAddress;
    if FProject.FPlayers <> nil then
    begin
      FProject.FPlayers.StoreReachedFuncNames;
      FProject.FPlayers.ResetCollideFuncAddress;
    end;
  end
  else
    DepthOfViewFunction := '';
  SteamProgressFunction := GetSteamCallbacksManagerProgFunc;
  CleanFrameworkProgram(Rebuild);
  if Length(Trim(FGlobalSource)) > 0 then
  begin
    {$IFDEF FPC}{$IFNDEF LINUX}
    if IsLiveModReloadInProgress then
      PumpReloadMessages(FProject, 2, 60, True);
    {$ENDIF}{$ENDIF}
    if not Rebuild then
      AllowTypeRedefinition := True;
    FFramework := CompileCode(FGlobalSource, CompileOptions(Debug, RangeChecking));
    AllowTypeRedefinition := False;
    {$IFDEF FPC}{$IFNDEF LINUX}
    if IsLiveModReloadInProgress then
      PumpReloadMessages(FProject, 2, 82, True);
    {$ENDIF}{$ENDIF}
    if Execute and Rebuild then
      TDSProgram(FFramework).Evaluate;
    {$IFDEF FPC}{$IFNDEF LINUX}
    if IsLiveModReloadInProgress then
      PumpReloadMessages(FProject, 2, 92, True);
    {$ENDIF}{$ENDIF}
  end;
  if FFramework <> nil then
  begin
    {$IFNDEF UTILITY}
    if HasErrors then
      for Index := 0 to Messages.Count - 1 do
        eLog('CompileFramework() - compile global script error: ' + Messages[Index]);
    {$ENDIF}
    for Index := 0 to TDSProgram(FFramework).GetConstantCount - 1 do
    begin
      ConstantSymbol := TDSProgram(FFramework).GetConstantByIndex(Index);
      if not (dsoTemporary in ConstantSymbol.Flags) and not IsGlobalProtected(ConstantSymbol.Name) then
        if Rebuild then
          AddConstant(ConstantSymbol)
        else if GetConstantIndex(ConstantSymbol) = -1 then
          AddConstant(ConstantSymbol);
    end;
    for Index := 0 to TDSProgram(FFramework).GetTypeCount - 1 do
    begin
      TypeSymbol := TDSProgram(FFramework).GetTypeByIndex(Index);
      if TypeSymbol.Signed and not IsGlobalProtected(TypeSymbol.Name) then
        if Rebuild then
          AddType(TypeSymbol)
        else if GetTypeIndex(TypeSymbol) = -1 then
          AddType(TypeSymbol);
    end;
    for Index := 0 to TDSProgram(FFramework).GetVariablesCount - 1 do
    begin
      VariableSymbol := TDSProgram(FFramework).GetVariableByIndex(Index);
      if not (dsoTemporary in VariableSymbol.Flags) and not IsGlobalProtected(VariableSymbol.Name) then
        if Rebuild then
          AddVariable(VariableSymbol)
        else if GetVariableIndex(VariableSymbol) = -1 then
          AddVariable(VariableSymbol);
    end;
    for Index := 0 to TDSProgram(FFramework).GetFuncCount - 1 do
    begin
      FunctionSymbol := TDSProgram(FFramework).GetFuncByIndex(Index);
      if not IsGlobalProtected(FunctionSymbol.Name) then
        if Rebuild then
          AddFunction(FunctionSymbol)
        else if GetFuncIndex(FunctionSymbol) = -1 then
          AddFunction(FunctionSymbol);
    end;
    for Index := 0 to GetVariablesCount - 1 do
    begin
      VariableSymbol := GetVariableByIndex(Index);
      if VariableSymbol.ValueType.TypeKind = dstcArray then
        AddGlobalSubtypes(VariableSymbol.ValueType);
    end;
    if not HasErrors then
    begin
      CleanFrameworkInvalidObjects;
      PrepareSerialProcList;
      if (FProject <> nil) and (FProject.GetAIRegionManager <> nil) then
        TXAIRegionManager(FProject.GetAIRegionManager).FRegions.ResetFunctionAddress;
      if (FProject <> nil) and (FProject.RenderTree <> nil) and
         (FProject.RenderTree.FFogOfWar <> nil) and (DepthOfViewFunction <> '') then
        FProject.RenderTree.FFogOfWar.FLineOfSight.SetDOVName(DepthOfViewFunction);
      if (FProject <> nil) and (FProject.FPlayers <> nil) then
        FProject.FPlayers.RestoreReachedFuncNames;
      if SteamProgressFunction <> '' then
        SetSteamCallbacksManagerProgFunc(SteamProgressFunction);
    end;
    {$IFDEF FPC}{$IFNDEF LINUX}
    if IsLiveModReloadInProgress then
      PumpReloadMessages(FProject, 2, 98);
    {$ENDIF}{$ENDIF}
  end;
end;
{ @end $709000 }

{ @routine $709460 TXDMScript_CleanFrameworkProgram }
procedure TXDMScript.CleanFrameworkProgram(DiscardGlobals: Boolean);
var
  Index: Integer;
  VariableSymbol: TDSVariable;
  TypeSymbol: TDSTypeBase;
  ConstantSymbol: TDSConstant;
  FunctionSymbol: TDSFunction;
begin
  if GetMachineLibrary <> nil then
    for Index := 0 to GetMachineLibrary.Count - 1 do
      GetMachineLibrary.Get(Index).Flush;
  if FGlobalScriptState <> nil then
    FGlobalScriptState.SetProg(nil);
  if FFramework <> nil then
  begin
    for Index := TDSProgram(FFramework).GetVariablesCount - 1 downto 0 do
    begin
      VariableSymbol := TDSProgram(FFramework).GetVariableByIndex(Index);
      if not (dsoTemporary in VariableSymbol.Flags) then
        if DiscardGlobals then
          RemoveVariable(VariableSymbol)
        else
        begin
          TDSProgram(FFramework).RemoveVariable(VariableSymbol);
          VariableSymbol.Parent := Self;
        end;
    end;
    for Index := TDSProgram(FFramework).GetTypeCount - 1 downto 0 do
    begin
      TypeSymbol := TDSProgram(FFramework).GetTypeByIndex(Index);
      if TypeSymbol <> nil then
        if TypeSymbol.Signed then
        begin
          if DiscardGlobals then
            RemoveType(TypeSymbol)
          else
          begin
            TDSProgram(FFramework).RemoveType(TypeSymbol);
            TypeSymbol.Parent := Self;
          end;
        end
        else if not DiscardGlobals and (TypeSymbol.TypeKind = dstcArray) and
                IsGlobalType(TypeSymbol) then
          RemGlobalSubTypes(TypeSymbol);
    end;
    for Index := TDSProgram(FFramework).GetConstantCount - 1 downto 0 do
    begin
      ConstantSymbol := TDSProgram(FFramework).GetConstantByIndex(Index);
      if not (dsoTemporary in ConstantSymbol.Flags) then
        if DiscardGlobals then
          RemoveConstant(ConstantSymbol)
        else
        begin
          TDSProgram(FFramework).RemoveConstant(ConstantSymbol);
          ConstantSymbol.Parent := Self;
        end;
    end;
    for Index := TDSProgram(FFramework).GetFuncCount - 1 downto 0 do
    begin
      FunctionSymbol := TDSProgram(FFramework).GetFuncByIndex(Index);
      RemoveFunction(FunctionSymbol);
    end;
  end;
  FreeAndNil(FFramework);
  FBeforeSerialize := nil;
  FAfterSerialize := nil;
  FFinalSerialize := nil;
  FBeforeUnserialize := nil;
  FAfterUnserialize := nil;
  FFinalUnserialize := nil;
end;
{ @end $709460 }

{ @routine $709638 TXDMScript_CleanFrameworkCode }
procedure TXDMScript.CleanFrameworkCode;
begin
  if FFrameworkFiles <> nil then
    FFrameworkFiles.Clear;
  if FProtectedObjects <> nil then
    FProtectedObjects.Clear;
  if FPrivateObjects <> nil then
    FPrivateObjects.Clear;
  if FSerializedObjects <> nil then
    FSerializedObjects.Clear;
  CleanSerialProcList;
  FBeforeSerializeName := '';
  FAfterSerializeName := '';
  FFinalSerializeName := '';
  FBeforeUnserializeName := '';
  FAfterUnserializeName := '';
  FFinalUnserializeName := '';
  FBeforeSerialize := nil;
  FAfterSerialize := nil;
  FFinalSerialize := nil;
  FBeforeUnserialize := nil;
  FAfterUnserialize := nil;
  FFinalUnserialize := nil;
  FGlobalSource := '';
  OnCodeChanged(Self);
end;
{ @end $709638 }

{ @routine $709710 TXDMScript_CleanFramework }
procedure TXDMScript.CleanFramework(DiscardGlobals: Boolean);
begin
  {$IFDEF CPUX86_64}{$IFDEF FPC}
  InvalidateEnemySearchAccel;
  {$ENDIF}{$ENDIF}
  CleanFrameworkProgram(DiscardGlobals);
  CleanFrameworkCode;
end;
{ @end $709710 }

{ @routine $709724 TXDMScript_SetFrameworkCode }
procedure TXDMScript.SetFrameworkCode(const Text: AnsiString);
var
  IncludeExpression: TRegExpr;
begin
  FGlobalSource := Text;
  if FFrameworkFiles <> nil then
  begin
    FFrameworkFiles.Clear;
    IncludeExpression := TRegExpr.Create;
    IncludeExpression.Expression := #13#10'//#include<(.*?)>'#13#10;
    if IncludeExpression.Exec(FGlobalSource) then
      repeat
        FFrameworkFiles.Add(IncludeExpression.Match[1]);
      until not IncludeExpression.ExecNext;
    IncludeExpression.Free;
  end;
  OnCodeChanged(Self);
end;
{ @end $709724 }

procedure TXDMScript.LoadFrameworkCode(FileName: AnsiString);
var
  Code: AnsiString;
begin
  if FileName = '' then FileName := FGlobalDefinitionsFileName;
  Code := LoadStringFromFile(FileName);
  SetFrameworkCode(Code);
end;

{ @routine $7098A8 TXDMScript_SaveFrameworkCode }
procedure TXDMScript.SaveFrameworkCode(FileName: AnsiString);
var
  Index: Integer;
  Parser, FrameworkParser: TOSWParserEx;
  Node, Files: TOSWParserStruct;
  Marker, IncludeFile, Value, FrameworkFile: AnsiString;
  Lines: TStringList;
  FirstLine, LineIndex: Integer;

  // @nested $709800 GetIncludeFile
  function GetIncludeFile(Line: AnsiString): AnsiString; // @addr $709800
  var
    Pattern: TRegExpr;
  begin
    Pattern := TRegExpr.Create;
    Pattern.Expression := '//#include<(.*?)>';
    if Pattern.Exec(Line) then
      Result := Pattern.Match[1]
    else
      Result := '';
    Pattern.Free;
  end;

begin
  if FileName = '' then
    FileName := FGlobalDefinitionsFileName;
  Parser := TOSWParserEx.Create;
  if Parser.LoadFromFile(FileName) and (Parser.GetCount > 2) then
  begin
    FrameworkParser := nil;
    Node := Parser.GetSection(2);
    if Node <> nil then
    begin
      FrameworkFile := Node.ReadAsString('framework', '');
      if FrameworkFile <> '' then
      begin
        FrameworkParser := TOSWParserEx.Create;
        if FrameworkParser.LoadFromFile(FrameworkFile) and (FrameworkParser.GetCount > 0) then
          Node := FrameworkParser.GetSection(0)
        else
          FreeAndNil(FrameworkParser);
      end;
    end;
    Files := Node.GetChild('files');
    Files.Clear;
    Lines := TStringList.Create;
    Lines.Text := FGlobalSource;
    IncludeFile := '';
    FirstLine := 0;
    for Index := 0 to Lines.Count - 1 do
    begin
      Marker := GetIncludeFile(Lines[Index]);
      if Marker <> '' then
      begin
        Value := '';
        for LineIndex := FirstLine to Index - 1 do
          if LineIndex < Index - 1 then
            Value := Value + Lines[LineIndex] + #13#10
          else
            Value := Value + Lines[LineIndex];
        if IncludeFile = '' then
          Node.WriteAsStrings('code', Value, True)
        else
        begin
          Files.AddChild('*').Value := IncludeFile;
          SaveStringToFile(IncludeFile, Value);
        end;
        IncludeFile := Marker;
        FirstLine := Index + 1;
      end;
    end;
    Value := '';
    for LineIndex := FirstLine to Lines.Count - 1 do
      if LineIndex < Lines.Count - 1 then
        Value := Value + Lines[LineIndex] + #13#10
      else
        Value := Value + Lines[LineIndex];
    if IncludeFile = '' then
      Node.WriteAsStrings('code', Value, True)
    else
    begin
      Files.AddChild('*').Value := IncludeFile;
      SaveStringToFile(IncludeFile, Value);
    end;
    Lines.Free;
    if FrameworkParser = nil then
      Parser.SaveToFile(FileName)
    else
    begin
      FrameworkParser.SaveToFile(FrameworkFile);
      FreeAndNil(FrameworkParser);
    end;
  end;
  Parser.Free;
end;
{ @end $7098A8 }

{ @routine $709C28 TXDMScript_CleanFrameworkInvalidObjects }
procedure TXDMScript.CleanFrameworkInvalidObjects;
var
  I: Integer;
  Name: AnsiString;
  Info: TXSerialProcInfo;
begin
  for I := FProtectedObjects.Count - 1 downto 0 do
  begin
    Name := FProtectedObjects[I];
    if (GetObjectByName(Name) = nil) and (FFramework.GetObjectByName(Name) = nil) then
    begin
      {$IFNDEF UTILITY}eLog('CleanFrameworkInvalidObjects() - unknown protected object: ' + Name){$ENDIF};
      FProtectedObjects.Delete(I);
    end;
  end;
  for I := FPrivateObjects.Count - 1 downto 0 do
  begin
    Name := FPrivateObjects[I];
    if (GetObjectByName(Name) = nil) and (FFramework.GetObjectByName(Name) = nil) then
    begin
      {$IFNDEF UTILITY}eLog('CleanFrameworkInvalidObjects() - unknown private object: ' + Name){$ENDIF};
      FPrivateObjects.Delete(I);
    end;
  end;
  for I := FSerializedObjects.Count - 1 downto 0 do
  begin
    Name := FSerializedObjects[I];
    if (GetObjectByName(Name) = nil) and (FFramework.GetObjectByName(Name) = nil) then
    begin
      {$IFNDEF UTILITY}eLog('CleanFrameworkInvalidObjects() - unknown serialized object: ' + Name){$ENDIF};
      FSerializedObjects.Delete(I);
    end;
  end;
  if FSerialProcList <> nil then
    for I := FSerialProcList.Count - 1 downto 0 do
    begin
      Info := FSerialProcList.GetSerialProc(I);
      if (GetTypeByName(Info.TypeName) = nil) and (FFramework.GetTypeByName(Info.TypeName) = nil) then
      begin
        {$IFNDEF UTILITY}eLog('CleanFrameworkInvalidObjects() - unknown serialized type: ' + Info.TypeName){$ENDIF};
        FSerialProcList.DeleteAndFree(I);
      end
      else
      begin
        {$IFNDEF UTILITY}
        if (Info.SerializeName <> '') and (GetFuncByName(Info.SerializeName) = nil) and
           (FFramework.GetFuncByName(Info.SerializeName) = nil) then
          eLog('CleanFrameworkInvalidObjects() - unknown serialize function: ' + Info.SerializeName);
        if (Info.UnserializeName <> '') and (GetFuncByName(Info.UnserializeName) = nil) and
           (FFramework.GetFuncByName(Info.UnserializeName) = nil) then
          eLog('CleanFrameworkInvalidObjects() - unknown unserialize function: ' + Info.UnserializeName);
        if (Info.SerializeSizeName <> '') and (GetFuncByName(Info.SerializeSizeName) = nil) and
           (FFramework.GetFuncByName(Info.SerializeSizeName) = nil) then
          eLog('CleanFrameworkInvalidObjects() - unknown serialize size function: ' + Info.SerializeSizeName);
        if (Info.UnserializePostName <> '') and (GetFuncByName(Info.UnserializePostName) = nil) and
           (FFramework.GetFuncByName(Info.UnserializePostName) = nil) then
          eLog('CleanFrameworkInvalidObjects() - unknown unserialize post function: ' + Info.UnserializePostName);
        if (Info.UnserializeSeekName <> '') and (GetFuncByName(Info.UnserializeSeekName) = nil) and
           (FFramework.GetFuncByName(Info.UnserializeSeekName) = nil) then
          eLog('CleanFrameworkInvalidObjects() - unknown unserialize seek function: ' + Info.UnserializeSeekName);
        {$ENDIF}
      end;
    end;
end;
{ @end $709C28 }

{ @routine $70A220 TXDMScript_IsGlobalType }
function TXDMScript.IsGlobalType(ValueType: TDSTypeBase): Boolean;
var
  Index: Integer;
begin
  Result := False;
  for Index := 0 to GetVariablesCount - 1 do
    if GetVariableByIndex(Index).ValueType = ValueType then
    begin
      Result := True;
      Exit;
    end;
end;
{ @end $70A220 }

{ @routine $70A260 TXDMScript_RemGlobalSubTypes }
procedure TXDMScript.RemGlobalSubTypes(ValueType: TDSTypeBase);
begin
  if ValueType.TypeKind = dstcArray then
  begin
    TDSProgram(FFramework).RemoveType(ValueType);
    ValueType.Parent := Self;
    RemGlobalSubTypes(TDSTypeArray(ValueType).ElementType);
  end;
end;
{ @end $70A260 }

{ @routine $70A28C TXDMScript_AddGlobalSubtypes }
procedure TXDMScript.AddGlobalSubtypes(ValueType: TDSTypeBase);
begin
  if (ValueType.TypeKind = dstcArray) and (GetTypeIndex(ValueType) = -1) then
  begin
    AddType(ValueType);
    AddGlobalSubtypes(TDSTypeArray(ValueType).ElementType);
  end;
end;
{ @end $70A28C }

{ @routine $70A2BC TXDMScript_VariableSaveToParser }
procedure TXDMScript.VariableSaveToParser(Node: TOSWParserStruct; const Key: AnsiString;
  ValueType: TDSTypeBase; Data: PtrInt; ExpandArrays, AddChild: Boolean);
var
  Entry: TOSWParserStruct;
  Index: Integer;
  Variable: TDSVariable;
begin
  if (Node <> nil) and (ValueType <> nil) then
    case ValueType.TypeKind of
      dstcPointer:
        begin
          if AddChild then Entry := Node.AddChild(Key) else Entry := Node;
          {$IFDEF CPUX86_64}
          Entry.Value := IntToStr(PPtrInt(Data)^);
          {$ELSE}
          Entry.SetAsInteger(PInteger(Data)^);
          {$ENDIF}
        end;
      dstcInteger:
        begin
          if AddChild then Entry := Node.AddChild(Key) else Entry := Node;
          if ValueType.GetSize = 1 then
            Entry.SetAsInteger(System.PByte(Data)^)
          else if ValueType.GetSize = 2 then
            Entry.SetAsInteger(PSmallInt(Data)^)
          {$IFDEF CPUX86_64}
          else if ValueType.GetSize = SizeOf(Int64) then
            Entry.Value := IntToStr(PInt64(Data)^)
          {$ENDIF}
          else
            Entry.SetAsInteger(PInteger(Data)^);
        end;
      dstcFloat:
        begin
          if AddChild then Entry := Node.AddChild(Key) else Entry := Node;
          Entry.SetAsSingle(PSingle(Data)^);
        end;
      dstcString:
        begin
          if AddChild then Entry := Node.AddChild(Key) else Entry := Node;
          Entry.Value := PAnsiString(Data)^;
        end;
      dstcBoolean:
        begin
          if AddChild then Entry := Node.AddChild(Key) else Entry := Node;
          Entry.SetAsBoolean(PBoolean(Data)^);
        end;
      dstcArray:
        begin
          if AddChild then Entry := Node.AddChild(Key) else Entry := Node;
          if ExpandArrays then
            for Index := 0 to TDSTypeArray(ValueType).UpperBound - TDSTypeArray(ValueType).LowerBound do
              VariableSaveToParser(Entry, '*', TDSTypeArray(ValueType).ElementType,
                TDSTypeArray(ValueType).ElementType.GetSize * Index + Data, ExpandArrays, True)
          else
            Entry.Value := ValueType.ToString;
        end;
      dstcClass:
        begin
          if AddChild then Entry := Node.AddChild(Key) else Entry := Node;
          for Index := 0 to TDSTypeCompileBase(ValueType).GetVariablesCount - 1 do
          begin
            Variable := TDSTypeCompileBase(ValueType).GetVariableByIndex(Index);
            VariableSaveToParser(Entry, Variable.Name, Variable.ValueType,
              Data + PtrInt(Variable.Address), ExpandArrays, True);
          end;
        end;
    end;
end;
{ @end $70A2BC }

{ @routine $70A50C TXDMScript_GlobalVariablesSaveToParser }
procedure TXDMScript.GlobalVariablesSaveToParser(Node: TOSWParserStruct; const Name: AnsiString;
  ExpandArrays, PublicOnly, AddChild: Boolean);
var
  Index: Integer;
  Variable: TDSVariable;
begin
  if Node <> nil then
    for Index := 0 to GetVariablesCount - 1 do
    begin
      Variable := GetVariableByIndex(Index);
      if (not PublicOnly or not IsGlobalPrivate(Variable.Name)) and
        ((Name = '') or SameText(Name, Variable.Name)) then
        VariableSaveToParser(Node, Variable.Name, Variable.ValueType, PtrInt(Variable.Address), ExpandArrays, AddChild);
    end;
end;
{ @end $70A50C }

{ @routine $70A59C TXDMScript_VariablesLoadFromParser }
procedure TXDMScript.VariablesLoadFromParser(Node: TOSWParserStruct; ValueType: TDSTypeBase; Data: PtrInt);
var
  Index: Integer;
  Entry: TOSWParserStruct;
  Variable: TDSVariable;
begin
  case ValueType.TypeKind of
    dstcPointer:
      {$IFDEF CPUX86_64}
      PPtrInt(Data)^ := StrToInt64Def(Node.Value, 0);
      {$ELSE}
      PInteger(Data)^ := Node.GetAsInteger;
      {$ENDIF}
    dstcInteger:
      if ValueType.GetSize = 1 then
        System.PByte(Data)^ := Byte(Node.GetAsInteger)
      else if ValueType.GetSize = 2 then
        PSmallInt(Data)^ := SmallInt(Node.GetAsInteger)
      {$IFDEF CPUX86_64}
      else if ValueType.GetSize = SizeOf(Int64) then
        PInt64(Data)^ := StrToInt64Def(Node.Value, 0)
      {$ENDIF}
      else
        PInteger(Data)^ := Node.GetAsInteger;
    dstcFloat: PSingle(Data)^ := Node.GetAsSingle;
    dstcString: PAnsiString(Data)^ := Node.Value;
    dstcBoolean: PBoolean(Data)^ := Node.GetAsBoolean;
    dstcArray:
      for Index := 0 to Node.GetCount - 1 do
      begin
        Entry := Node.GetChildByIndex(Index);
        if Index <= TDSTypeArray(ValueType).UpperBound - TDSTypeArray(ValueType).LowerBound then
          VariablesLoadFromParser(Entry, TDSTypeArray(ValueType).ElementType,
            TDSTypeArray(ValueType).ElementType.GetSize * Index + Data);
      end;
    dstcClass:
      for Index := 0 to Node.GetCount - 1 do
      begin
        Entry := Node.GetChildByIndex(Index);
        Variable := ValueType.GetVarByName(Entry.Name);
        if Variable <> nil then
          VariablesLoadFromParser(Entry, Variable.ValueType,
            Data + PtrInt(Variable.Address));
      end;
  end;
end;
{ @end $70A59C }

{ @routine $70A708 TXDMScript_GlobalVariablesLoadFromParser }
procedure TXDMScript.GlobalVariablesLoadFromParser(Node: TOSWParserStruct; const Name: AnsiString;
  PublicOnly, FindChild: Boolean);
var
  Index: Integer;
  Entry: TOSWParserStruct;
  Variable: TDSVariable;
begin
  if Node <> nil then
  begin
    if Name <> '' then
    begin
      if FindChild then Entry := Node.GetChild(Name) else Entry := Node;
      Variable := GetVarByName(Name);
      if (Entry = nil) or (Variable = nil) then Exit;
      if PublicOnly and IsGlobalPrivate(Name) then Exit;
      VariablesLoadFromParser(Entry, Variable.ValueType, PtrInt(Variable.Address));
    end
    else
      for Index := 0 to Node.GetCount - 1 do
      begin
        Entry := Node.GetChildByIndex(Index);
        if PublicOnly and IsGlobalPrivate(Entry.Name) then
          Continue;
        Variable := GetVarByName(Entry.Name);
        if Variable <> nil then
          VariablesLoadFromParser(Entry, Variable.ValueType, PtrInt(Variable.Address));
      end;
  end;
end;
{ @end $70A708 }

{ @routine $70A7F0 TXDMScript_GlobalVariablesLoadFromStack }
procedure TXDMScript.GlobalVariablesLoadFromStack(Stack: TXStateMachineStack; const ClassName,
  Name: AnsiString);
var
  Address: Pointer;
  ValueType: TDSTypeBase;
  First, Limit, Index: Integer;
  Variable: TDSVariable;
  Key, Value: AnsiString;
begin
  if Stack <> nil then
  begin
    ValueType := nil;
    Address := nil;
    if ClassName <> '' then
    begin
      Variable := GetVarByName(ClassName);
      if Variable <> nil then
      begin
        ValueType := Variable.ValueType;
        Address := Variable.Address;
      end;
    end;
    if Name = '' then
    begin
      First := 0;
      Limit := Stack.GetCount;
    end
    else
    begin
      First := Stack.IndexOfName(Name);
      Limit := First + 1;
    end;
    if First >= 0 then
      for Index := First to Limit - 1 do
      begin
        Key := Stack.GetNameByIndex(Index);
        Value := Stack.GetValueByIndex(Index);
        if ValueType <> nil then
          Variable := ValueType.GetVarByName(Key)
        else
          Variable := GetVarByName(Key);
        if Variable <> nil then
          case Variable.ValueType.TypeKind of
            dstcPointer:
              {$IFDEF CPUX86_64}
              PPtrInt(PtrUInt(Variable.Address) + PtrUInt(Address))^ :=
                StrToInt64Def(Value, PPtrInt(PtrUInt(Variable.Address) + PtrUInt(Address))^);
              {$ELSE}
              PInteger(PtrUInt(Variable.Address) + PtrUInt(Address))^ :=
                StrToIntDef(Value, PInteger(PtrUInt(Variable.Address) + PtrUInt(Address))^);
              {$ENDIF}
            dstcInteger: PInteger(PtrUInt(Variable.Address) + PtrUInt(Address))^ :=
              StrToIntDef(Value, PInteger(PtrUInt(Variable.Address) + PtrUInt(Address))^);
            dstcFloat: PSingle(PtrUInt(Variable.Address) + PtrUInt(Address))^ :=
              OSWUtils.StrToFloatDef(Value, PSingle(PtrUInt(Variable.Address) + PtrUInt(Address))^);
            dstcString: PAnsiString(PtrUInt(Variable.Address) + PtrUInt(Address))^ := Value;
            dstcBoolean: PBoolean(PtrUInt(Variable.Address) + PtrUInt(Address))^ :=
              StrToBoolDef(Value, PBoolean(PtrUInt(Variable.Address) + PtrUInt(Address))^);
          end;
      end;
  end;
end;
{ @end $70A7F0 }

{ @routine $70A970 TXDMScript_GlobalVariablesSaveToStack }
procedure TXDMScript.GlobalVariablesSaveToStack(Stack: TXStateMachineStack; const ClassName,
  Name: AnsiString);
var
  Address: Pointer;
  Index, Count: Integer;
  ValueType: TDSTypeCompileBase;
  Variable: TDSVariable;
begin
  if Stack <> nil then
  begin
    ValueType := nil;
    Address := nil;
    if ClassName <> '' then
    begin
      Variable := GetVarByName(ClassName);
      if Variable <> nil then
      begin
        ValueType := TDSTypeCompileBase(Variable.ValueType);
        Address := Variable.Address;
      end;
    end;
    if ValueType <> nil then
      Count := ValueType.GetVariablesCount
    else
      Count := GetVariablesCount;
    for Index := 0 to Count - 1 do
    begin
      if ValueType <> nil then
        Variable := ValueType.GetVariableByIndex(Index)
      else
        Variable := GetVariableByIndex(Index);
      if (Name = '') or SameText(Variable.Name, Name) then
        case Variable.ValueType.TypeKind of
          dstcPointer:
            {$IFDEF CPUX86_64}
            Stack.SetValueByName(Variable.Name,
              IntToStr(PPtrInt(PtrUInt(Variable.Address) + PtrUInt(Address))^));
            {$ELSE}
            Stack.SetValueByName(Variable.Name,
              IntToStr(PInteger(PtrUInt(Variable.Address) + PtrUInt(Address))^));
            {$ENDIF}
          dstcInteger: Stack.SetValueByName(Variable.Name,
            IntToStr(PInteger(PtrUInt(Variable.Address) + PtrUInt(Address))^));
          dstcFloat: Stack.SetValueByName(Variable.Name,
            FloatToStr(PSingle(PtrUInt(Variable.Address) + PtrUInt(Address))^));
          dstcString: Stack.SetValueByName(Variable.Name,
            PAnsiString(PtrUInt(Variable.Address) + PtrUInt(Address))^);
          dstcBoolean: Stack.SetValueByName(Variable.Name,
            BoolToStr(PBoolean(PtrUInt(Variable.Address) + PtrUInt(Address))^, False));
        end;
    end;
  end;
end;
{ @end $70A970 }

{ @routine $70AAF0 TXDMScript_GetAddressGlobalVariable }
function TXDMScript.GetAddressGlobalVariable(const keyclass, keyvar: AnsiString): PtrInt;
var
  ParentType: TDSTypeCompileBase;
  Base: Pointer;
  Field: TDSVariable;
  I, Count: Integer;
begin
  Result := 0;
  ParentType := nil;
  Base := nil;
  if keyclass <> '' then
  begin
    Field := GetVarByName(keyclass);
    if Field <> nil then
    begin
      ParentType := TDSTypeCompileBase(Field.ValueType);
      Base := Field.Address;
    end;
  end;
  if ParentType <> nil then Count := ParentType.GetVariablesCount else Count := GetVariablesCount;
  for I := 0 to Count - 1 do
  begin
    if ParentType <> nil then Field := ParentType.GetVariableByIndex(I) else Field := GetVariableByIndex(I);
    if (keyvar = '') or SameText(Field.Name, keyvar) then
    begin
      Result := PtrInt(Field.Address) + PtrInt(Base);
      Exit;
    end;
  end;
end;
{ @end $70AAF0 }

{ @routine $70AB9C TXDMScript_GetPointerGlobalVariable }
function TXDMScript.GetPointerGlobalVariable(const keyclass, keyvar: AnsiString): Pointer;
begin
  Result := Pointer(GetAddressGlobalVariable(keyclass, keyvar));
end;
{ @end $70AB9C }

{ @routine $70ABB4 TXDMScript_IsGlobalProtected }
function TXDMScript.IsGlobalProtected(const Name: AnsiString): Boolean;
begin
  Result := FProtectedObjects.IndexOf(Name) > -1;
end;
{ @end $70ABB4 }

{ @routine $70ABD0 TXDMScript_IsGlobalPrivate }
function TXDMScript.IsGlobalPrivate(const Name: AnsiString): Boolean;
begin
  Result := FPrivateObjects.IndexOf(Name) > -1;
end;
{ @end $70ABD0 }

function TXDMScript.IsGlobalSerialized(const Name: AnsiString): Boolean;
begin
  Result := FSerializedObjects.IndexOf(Name) > -1;
end;

{ @routine $70ABEC TXDMScript_GlobalConstantsSaveToParser }
procedure TXDMScript.GlobalConstantsSaveToParser(Node: TOSWParserStruct; const Name: AnsiString);
var
  Index: Integer;
  Constant: TDSConstant;
begin
  for Index := 0 to GetConstantCount - 1 do
  begin
    Constant := GetConstantByIndex(Index);
    if (Name = '') or SameText(Name, Constant.Name) then
      Node.WriteAsString(Constant.Name, Constant.TextValue);
  end;
end;
{ @end $70ABEC }

{ @routine $70AC48 TXDMScript_CompileProg }
function TXDMScript.CompileProg(const Code: AnsiString): TDSProgram;
begin
  Result := CompileCode(Code, [dsoOptimization]);
end;
{ @end $70AC48 }

{ @routine $70AC58 TXDMScript_EvaluateProg }
procedure TXDMScript.EvaluateProg(ProgramObject: TDSProgram; Target: TObject);
var
  Previous: TXStateMachine;
begin
  if ProgramObject <> nil then
  begin
    Previous := FCurrentStateMachine;
    FEvaluationStateMachine.FTagObjectByStateMachine := PtrInt(Target);
    FCurrentStateMachine := FEvaluationStateMachine;
    try
      try
        ProgramObject.Evaluate;
      except
        on E: Exception do
        begin
          {$IFNDEF UTILITY}eLog('TXDMScript.EvaluateProg exception: %s: %s', [E.ClassName, E.Message]);{$ENDIF}
          raise;
        end;
      end;
    finally
      FCurrentStateMachine := Previous;
    end;
  end;
end;
{ @end $70AC58 }

{ @routine $70AC7C TXDMScript_EvaluateCode }
procedure TXDMScript.EvaluateCode(const code: AnsiString);
var
  ProgramObject: TDSProgram;
begin
  ProgramObject := CompileCode(code, [dsoOptimization]);
  ProgramObject.Evaluate;
  ProgramObject.Free;
end;
{ @end $70AC7C }

{ @routine $70ACA0 TXDMScript_EvaluateFile }
function TXDMScript.EvaluateFile(const FileName: AnsiString): Boolean;
var
  Code: AnsiString;
begin
  Code := LoadStringFromFile(filename);
  if Code <> '' then
  begin
    EvaluateCode(Code);
    Result := True;
  end
  else Result := False;
end;
{ @end $70ACA0 }

{ @routine $70AD00 TXDMScript_EvaluateCodeThread }
function TXDMScript.EvaluateCodeThread(const code: AnsiString): Boolean;
var
  ProgramObject: TDSProgram;
  Thread: TScriptThread;
begin
  GetOrCreateLockThread;
  ProgramObject := CompileCode(code, [dsoOptimization]);
  if ProgramObject <> nil then
    Thread := TScriptThread.Create(ProgramObject)
  else
    Thread := nil;
  Result := Thread <> nil;
end;
{ @end $70AD00 }

{ @routine $70AD40 TXDMScript_EvaluateFileThread }
function TXDMScript.EvaluateFileThread(const filename: AnsiString): Boolean;
var
  Code: AnsiString;
begin
  Code := LoadStringFromFile(filename);
  if Code <> '' then
  begin
    Result := EvaluateCodeThread(Code);
  end
  else Result := False;
end;
{ @end $70AD40 }

{ @routine $70ADA0 TXDMScript_RefreshFileList }
function TXDMScript.RefreshFileList(const path: AnsiString): Integer;
begin
  Result := FileStreamDir(path, FFileList);
end;
{ @end $70ADA0 }

{ @routine $70ADAC TXDMScript_RefreshFileListToList }
function TXDMScript.RefreshFileList(const Mask: AnsiString; Files: TStringList): Integer; // @identity RefreshFileListToList
begin
  Result := FileStreamDir(Mask, Files);
end;
{ @end $70ADAC }

{ @routine $70ADB8 TXDMScript_CreateFunction }
function TXDMScript.CreateFunction(const Declaration: AnsiString; Callback: Pointer): TDSFunction;
begin
  Result := inherited CreateFunction(Declaration, Callback);
  {$IFNDEF UTILITY}
  if Result = nil then
    eLog('TXDMScript.CreateFunction(%s)', [Declaration]);
  {$ENDIF}
end;
{ @end $70ADB8 }

{ @routine $70AE50 TXDMScript_GetOrCreateSerialTypes }
function TXDMScript.GetOrCreateSerialTypes: TDSTypeClass;
begin
  if FTypeBaseByTypeName = nil then
    FTypeBaseByTypeName := TDSTypeClass.CreateInitialize('', [], nil, dstPackedSize1, nil);
  Result := FTypeBaseByTypeName;
end;
{ @end $70AE50 }

{ @routine $70AE88 TXDMScript_DestroySerialTypes }
procedure TXDMScript.DestroySerialTypes;
begin
  CleanSerialTypes;
  FreeAndNil(FTypeBaseByTypeName);
end;
{ @end $70AE88 }

{ @routine $70AEA0 TXDMScript_CleanSerialTypes }
procedure TXDMScript.CleanSerialTypes;
{$IFDEF CPUX86_64}{$IFDEF FPC}
var
  I: Integer;
  SerialType: TDSTypeBase;
{$ENDIF}{$ENDIF}
begin
  if FTypeBaseByTypeName <> nil then
  begin
    {$IFDEF CPUX86_64}{$IFDEF FPC}
    for I := FTypeBaseByTypeName.GetTypeCount - 1 downto 0 do
    begin
      SerialType := FTypeBaseByTypeName.GetTypeByIndex(I);
      if (SerialType <> nil) and (SerialType.Parent = FTypeBaseByTypeName) then
        ScriptUnregisterObj(SerialType);
    end;
    {$ENDIF}{$ENDIF}
    FTypeBaseByTypeName.CleanConstants;
    FTypeBaseByTypeName.CleanTypes;
    FTypeBaseByTypeName.CleanFunctions;
    FTypeBaseByTypeName.CleanSpecials;
  end;
end;
{ @end $70AEA0 }

{ @routine $70AED8 TXDMScript_IndexOfSameSerialTypes }
function TXDMScript.IndexOfSameSerialTypes(ValueType: TDSTypeBase): Integer;
var
  I: Integer;
  Candidate: TDSTypeBase;
begin
  Result := -1;
  for I := 0 to FTypeBaseByTypeName.GetTypeCount - 1 do
  begin
    Candidate := FTypeBaseByTypeName.GetTypeByIndex(I);
    if IsSameTypes(ValueType, Candidate, False) then
    begin
      Result := I;
      Break;
    end;
  end;
end;
{ @end $70AED8 }

{ @routine $70AF38 TXDMScript_IndexOfSerialTypes }
function TXDMScript.IndexOfSerialTypes(ValueType: TDSTypeBase): Integer;
begin
  if FTypeBaseByTypeName <> nil then
    Result := FTypeBaseByTypeName.GetTypeIndex(ValueType)
  else
    Result := -1;
end;
{ @end $70AF38 }

{ @routine $70AF50 TXDMScript_IndexOfSerialTypeByName }
function TXDMScript.IndexOfSerialTypes(const Name: AnsiString): Integer; // @identity IndexOfSerialTypeByName
begin
  if FTypeBaseByTypeName <> nil then
    Result := FTypeBaseByTypeName.GetTypeIndexByName(Name)
  else
    Result := -1;
end;
{ @end $70AF50 }

{ @routine $70AF68 TXDMScript_GetSerialTypesByName }
function TXDMScript.GetSerialTypesByName(const Name: AnsiString): TDSTypeBase;
var
  Index: Integer;
begin
  Index := IndexOfSerialTypes(Name);
  if (Index >= 0) and (Index < FTypeBaseByTypeName.GetTypeCount) then
    Result := FTypeBaseByTypeName.GetTypeByIndex(Index)
  else
    Result := nil;
end;
{ @end $70AF68 }

{ @routine $70AFA0 TXDMScript_GetSerialTypesByIndex }
function TXDMScript.GetSerialTypesByIndex(Index: Integer): TDSTypeBase;
begin
  if (FTypeBaseByTypeName <> nil) and (Index >= 0) and
    (Index < FTypeBaseByTypeName.GetTypeCount) then
    Result := FTypeBaseByTypeName.GetTypeByIndex(Index)
  else
    Result := nil;
end;
{ @end $70AFA0 }

{ @routine $70AFD8 TXDMScript_CountSerialTypes }
function TXDMScript.CountSerialTypes: Integer;
begin
  if FTypeBaseByTypeName <> nil then
    Result := FTypeBaseByTypeName.GetTypeCount
  else
    Result := 0;
end;
{ @end $70AFD8 }

{ @routine $70AFF0 TXDMScript_AddSerialTypes }
function TXDMScript.AddSerialTypes(ValueType: TDSTypeBase): Integer;
begin
  if FTypeBaseByTypeName = nil then
    GetOrCreateSerialTypes;
  FTypeBaseByTypeName.AddType(ValueType);
  Result := FTypeBaseByTypeName.GetTypeCount - 1;
end;
{ @end $70AFF0 }

{ @routine $70B024 TXDMScript_AddNewSerialTypesClass }
function TXDMScript.AddNewSerialTypesClass(const Name: AnsiString): TDSTypeClass;
begin
  if FTypeBaseByTypeName = nil then
    GetOrCreateSerialTypes;
  Result := TDSTypeClass(TDSTypeClass(FTypeBaseByTypeName).CreateClassType(Name, [dsoOptimization, dsoGlobal], dstPackedSize4, nil));
end;
{ @end $70B024 }

function TXDMScript.GetOrAddNewSerialTypesClass(const Name: AnsiString): TDSTypeClass;
begin
  Result := TDSTypeClass(GetSerialTypesByName(Name));
  if Result = nil then Result := AddNewSerialTypesClass(Name);
end;

function TXDMScript.AddNewSerialTypesArray(const Name: AnsiString; LowerBound, UpperBound: Integer; ElementType: TDSTypeBase): TDSTypeArray;
begin
  if FTypeBaseByTypeName = nil then GetOrCreateSerialTypes;
  Result := TDSTypeArray(FTypeBaseByTypeName.CreateArrayType(Name, [dsoOptimization, dsoGlobal],
    LowerBound, UpperBound, ElementType));
end;

function TXDMScript.GetOrAddNewSerialTypesArray(const Name: AnsiString; LowerBound, UpperBound: Integer; ElementType: TDSTypeBase): TDSTypeArray;
begin
  Result := TDSTypeArray(GetSerialTypesByName(Name));
  if Result = nil then Result := AddNewSerialTypesArray(Name, LowerBound, UpperBound, ElementType);
end;

{ @routine $70B058 TXDMScript_GetOrAddNewSerialTypesArray }
function TXDMScript.GetOrAddNewSerialTypesArray(const Name: AnsiString): TDSTypeBase;
var
  LowerBound, UpperBound: Integer;
  ArrayType, ValueType: TDSTypeBase;
  KeyName, Remaining, ArrayName: AnsiString;
begin
  if FTypeBaseByTypeName = nil then
    GetOrCreateSerialTypes;
  UpperBound := DoParseKeyIndices(Name, KeyName, Remaining, LowerBound);
  ValueType := BuiltInOrignByName(Remaining);
  if ValueType = nil then
    ValueType := FTypeBaseByTypeName.GetTypeByName(DSTypeArraySyntaxToName(Remaining));
  if (ValueType = nil) and (GetParseLengthOfArray(LowerBound, UpperBound) > 0) then
    ValueType := GetOrAddNewSerialTypesArray(Remaining);
  if (ValueType <> nil) and (GetParseLengthOfArray(LowerBound, UpperBound) > 0) then
  begin
    ArrayName := DSTypeArrayName(GetParseLowOfArray(LowerBound, UpperBound),
      GetParseHighOfArray(LowerBound, UpperBound), ValueType, '');
    ArrayType := FTypeBaseByTypeName.GetTypeByName(ArrayName);
    if ArrayType = nil then
    begin
      ArrayType := TDSTypeClass(FTypeBaseByTypeName).CreateArrayType(ArrayName, [],
        GetParseLowOfArray(LowerBound, UpperBound), GetParseHighOfArray(LowerBound, UpperBound), ValueType);
      {$IFNDEF UTILITY}
      if ArrayType = nil then
        eLog('GetOrAddNewSerialTypesBase() - failed to create array: ' + ArrayName);
      {$ENDIF}
    end;
    ValueType := ArrayType;
  end;
  Result := ValueType;
end;
{ @end $70B058 }

{ @routine $70B20C TXDMScript_GetItemTypeOfArray }
function TXDMScript.GetItemTypeOfArray(ArrayType: TDSTypeArray): TDSTypeBase;
begin
  if ArrayType.ElementType.TypeKind = dstcArray then
    Result := GetItemTypeOfArray(TDSTypeArray(ArrayType.ElementType))
  else
    Result := ArrayType.ElementType;
end;
{ @end $70B20C }

function TXDMScript.GetWireTypeSize32(ValueType: TDSTypeBase): Integer;
var
  I, AlignBytes: Integer;
  Field: TDSVariable;
begin
  if ValueType = nil then
  begin
    Result := 0;
    Exit;
  end;
  case ValueType.TypeKind of
    dstcString, dstcPointer:
      Result := 4;
    dstcArray:
      Result := (TDSTypeArray(ValueType).UpperBound - TDSTypeArray(ValueType).LowerBound + 1) *
        GetWireTypeSize32(TDSTypeArray(ValueType).ElementType);
    dstcClass:
      begin
        Result := 0;
        for I := 0 to TDSTypeCompileBase(ValueType).GetVariablesCount - 1 do
        begin
          Field := TDSTypeCompileBase(ValueType).GetVariableByIndex(I);
          if Field.Indirection > 0 then
            Result := Result + 4
          else
            Result := Result + GetWireTypeSize32(Field.ValueType);
        end;
        AlignBytes := DSTypePackedSizeToBytes(TDSTypeClass(ValueType).Alignment);
        if AlignBytes > 0 then
          Result := (Result + AlignBytes - 1) and (0 - AlignBytes);
      end;
  else
    Result := ValueType.GetSize;
  end;
end;

function TXDMScript.MatchesSerializedTypeSize(ValueType: TDSTypeBase; SavedTypeSize: Integer): Boolean;
begin
  Result := (ValueType <> nil) and
    ((GetWireTypeSize32(ValueType) = SavedTypeSize) or (ValueType.GetSize = SavedTypeSize));
end;

{ @routine $70B220 TXDMScript_GetStreamSizeTypeBase }
function TXDMScript.GetStreamSizeTypeBase(const typ: TDSTypeBase; const addr: Pointer; const nam: AnsiString; const sm: TXStateMachine; useproc: Boolean): Integer;
var
  Total: Integer;
  I: Integer;
  Field: TDSVariable;
  ExtraSize: Integer;
  Info: TXSerialProcInfo;
  Replaces: Boolean;
begin
  if typ = nil then
  begin
    Result := 0;
    Exit;
  end;
  Total := 0;
  case typ.TypeKind of
    dstcPointer: Total := 4;
    dstcInteger, dstcFloat, dstcBoolean: Total := typ.GetSize;
    dstcString:
      if addr <> nil then
        Total := SizeOf(Integer) + Length(PAnsiString(addr)^)
      else
        Total := SizeOf(Integer);
    dstcArray:
      case GetItemTypeOfArray(TDSTypeArray(typ)).TypeKind of
        dstcPointer: Total := GetWireTypeSize32(typ);
        dstcInteger, dstcFloat, dstcBoolean: Total := typ.GetSize;
        dstcString, dstcClass:
          for I := 0 to TDSTypeArray(typ).UpperBound - TDSTypeArray(typ).LowerBound do
            Total := Total + GetStreamSizeTypeBase(TDSTypeArray(typ).ElementType, Pointer(PtrUInt(TDSTypeArray(typ).ElementType.GetSize) * PtrUInt(I) + PtrUInt(addr)), nam, sm, True);
      end;
    dstcClass:
      begin
        if useproc then Info := GetSerialProcInfo(typ) else Info := nil;
        if Info <> nil then
        begin
          ExtraSize := Info.GetSerializeSize(addr, @nam, sm, typ);
          Replaces := Info.ReplacesDefault;
        end else
        begin
          ExtraSize := 0;
          Replaces := False;
        end;
        if not Replaces then
          for I := 0 to TDSTypeCompileBase(typ).GetVariablesCount - 1 do
          begin
            Field := TDSTypeCompileBase(typ).GetVariableByIndex(I);
            Total := Total + GetStreamSizeTypeBase(Field.ValueType, Pointer(PtrUInt(Field.Address) + PtrUInt(addr)), Field.Name, sm, True);
          end;
        Total := Total + ExtraSize;
      end;
  end;
  Result := Total;
end;
{ @end $70B220 }

{ @routine $70B3B4 TXDMScript_SaveStreamTypeBase }
procedure TXDMScript.SaveStreamTypeBase(const fs: TStream; const typ: TDSTypeBase; const addr: Pointer; const nam: AnsiString; const sm: TXStateMachine; useproc: Boolean);
var
  I: Integer;
  Field: TDSVariable;
  Replaces: Boolean;
  Info: TXSerialProcInfo;
begin
  if (fs = nil) or (typ = nil) then Exit;
  case typ.TypeKind of
    dstcPointer: FillStreamZeroBytes(fs, 4);
    dstcInteger, dstcFloat, dstcBoolean: fs.Write(addr^, typ.GetSize);
    dstcString: SaveStrStream(fs, PAnsiString(addr)^);
    dstcArray:
      case GetItemTypeOfArray(TDSTypeArray(typ)).TypeKind of
        dstcPointer: FillStreamZeroBytes(fs, GetWireTypeSize32(typ));
        dstcInteger, dstcFloat, dstcBoolean: fs.Write(addr^, typ.GetSize);
        dstcString, dstcClass:
          for I := 0 to TDSTypeArray(typ).UpperBound - TDSTypeArray(typ).LowerBound do
            SaveStreamTypeBase(fs, TDSTypeArray(typ).ElementType, Pointer(PtrUInt(TDSTypeArray(typ).ElementType.GetSize) * PtrUInt(I) + PtrUInt(addr)), nam, sm, True);
      end;
    dstcClass:
      begin
        GetSerialProcInfo(typ, useproc, Replaces, Info);
        if not Replaces then
          for I := 0 to TDSTypeCompileBase(typ).GetVariablesCount - 1 do
          begin
            Field := TDSTypeCompileBase(typ).GetVariableByIndex(I);
            SaveStreamTypeBase(fs, Field.ValueType, Pointer(PtrUInt(Field.Address) + PtrUInt(addr)), Field.Name, sm, True);
          end;
        if Info <> nil then
          Info.DoSerialize(fs, addr, @nam, sm, typ);
      end;
  end;
end;
{ @end $70B3B4 }

{ @routine $70B52C TXDMScript_SeekStreamTypeBase }
procedure TXDMScript.SeekStreamTypeBase(const fs: TStream; const typ: TDSTypeBase;
  const nam: AnsiString; const sm: TXStateMachine; useproc: Boolean);
begin
  if (fs = nil) or (typ = nil) then Exit;
  LoadStreamTypeBase(fs, typ, nil, nil, nam, sm, useproc, False);
end;
{ @end $70B52C }

{ @routine $70B54C TXDMScript_LoadStreamTypeBaseValue }
procedure TXDMScript.LoadStreamTypeBase(Stream: TStream; StoredType, CurrentType: TDSTypeBase;
  Data: Pointer; const Name: AnsiString; Machine: TXStateMachine; UseProc, SameType: Boolean); // @identity LoadStreamTypeBaseValue
var
  I: Integer;
  SameElementType: Boolean;
  SavedField, CurrentField: TDSVariable;
  ReplacesDefault: Boolean;
  Handler: TXSerialProcInfo;
  ItemType: TDSTypeBase;
begin
  if (Stream = nil) or ((StoredType = nil) and (CurrentType = nil)) then Exit;
  if (CurrentType = nil) or (Data = nil) then
  begin
    case StoredType.TypeKind of
      dstcPointer: Stream.Seek(Int64(4), soCurrent);
      dstcInteger, dstcFloat, dstcBoolean: Stream.Seek(Int64(StoredType.GetSize), soCurrent);
      dstcString: SeekStrStream(Stream);
      dstcClass:
        begin
          GetSerialProcInfo(StoredType.Name, UseProc, ReplacesDefault, Handler);
          if not ReplacesDefault then
            for I := 0 to TDSTypeCompileBase(StoredType).GetVariablesCount - 1 do
            begin
              SavedField := TDSTypeCompileBase(StoredType).GetVariableByIndex(I);
              LoadStreamTypeBase(Stream, SavedField.ValueType, nil, nil, SavedField.Name, Machine, True, False);
            end;
          if Handler <> nil then Handler.DoSeek(Stream, @Name, Machine, StoredType);
        end;
      dstcArray:
        begin
          ItemType := GetItemTypeOfArray(TDSTypeArray(StoredType));
          case ItemType.TypeKind of
            dstcPointer: Stream.Seek(Int64(GetWireTypeSize32(StoredType)), soCurrent);
            dstcInteger, dstcFloat, dstcBoolean: Stream.Seek(Int64(StoredType.GetSize), soCurrent);
            dstcString, dstcClass:
              for I := 0 to TDSTypeArray(StoredType).UpperBound - TDSTypeArray(StoredType).LowerBound do
                LoadStreamTypeBase(Stream, TDSTypeArray(StoredType).ElementType, nil, nil, Name, Machine, True, False);
          end;
        end;
    end;
  end
  else if (StoredType = nil) or IsSameTypes(StoredType, CurrentType, SameType) then
  begin
    case CurrentType.TypeKind of
      dstcPointer: Stream.Seek(Int64(4), soCurrent);
      dstcInteger, dstcFloat, dstcBoolean: Stream.Read(Data^, CurrentType.GetSize);
      dstcString: PAnsiString(Data)^ := LoadStrStream(Stream);
      dstcClass:
        begin
          GetSerialProcInfo(CurrentType.Name, UseProc, ReplacesDefault, Handler);
          if not ReplacesDefault then
            for I := 0 to TDSTypeCompileBase(CurrentType).GetVariablesCount - 1 do
            begin
              CurrentField := TDSTypeCompileBase(CurrentType).GetVariableByIndex(I);
              LoadStreamTypeBase(Stream, nil, CurrentField.ValueType, Pointer(PtrUInt(CurrentField.Address) + PtrUInt(Data)),
                CurrentField.Name, Machine, True, True);
            end;
          if Handler <> nil then
            Handler.DoUnserialize(Stream, Data, @Name, Machine, CurrentType, StoredType, @ExactSerializedType);
        end;
      dstcArray:
        begin
          ItemType := GetItemTypeOfArray(TDSTypeArray(CurrentType));
          case ItemType.TypeKind of
            dstcPointer: Stream.Seek(Int64(GetWireTypeSize32(CurrentType)), soCurrent);
            dstcInteger, dstcFloat, dstcBoolean: Stream.Read(Data^, CurrentType.GetSize);
            dstcString, dstcClass:
              for I := 0 to TDSTypeArray(CurrentType).UpperBound - TDSTypeArray(CurrentType).LowerBound do
                LoadStreamTypeBase(Stream, nil, TDSTypeArray(CurrentType).ElementType,
                  Pointer(PtrUInt(TDSTypeArray(CurrentType).ElementType.GetSize) * PtrUInt(I) + PtrUInt(Data)), Name, Machine, True, True);
          end;
        end;
    end;
  end
  else if StoredType.TypeKind = CurrentType.TypeKind then
  begin
    if StoredType.TypeKind = dstcClass then
    begin
      GetSerialProcInfo(StoredType.Name, UseProc, ReplacesDefault, Handler);
      if not ReplacesDefault then
        for I := 0 to TDSTypeCompileBase(StoredType).GetVariablesCount - 1 do
        begin
          SavedField := TDSTypeCompileBase(StoredType).GetVariableByIndex(I);
          CurrentField := CurrentType.GetVarByName(SavedField.Name);
          if CurrentField <> nil then
            LoadStreamTypeBase(Stream, SavedField.ValueType, CurrentField.ValueType,
              Pointer(PtrUInt(Data) + PtrUInt(CurrentField.Address)), CurrentField.Name, Machine, True, False)
          else
            LoadStreamTypeBase(Stream, SavedField.ValueType, nil, nil, SavedField.Name, Machine, True, False);
        end;
      if Handler <> nil then
        Handler.DoUnserialize(Stream, Data, @Name, Machine, CurrentType, StoredType, @ConvertedSerializedType);
    end
    else if StoredType.TypeKind = dstcArray then
    begin
      if TDSTypeArray(StoredType).ElementType.TypeKind = TDSTypeArray(CurrentType).ElementType.TypeKind then
      begin
        SameElementType := IsSameTypes(TDSTypeArray(StoredType).ElementType,
          TDSTypeArray(CurrentType).ElementType, False);
        for I := 0 to TDSTypeArray(StoredType).UpperBound - TDSTypeArray(StoredType).LowerBound do
          if (TDSTypeArray(CurrentType).LowerBound <= I) and (TDSTypeArray(CurrentType).UpperBound >= I) then
            LoadStreamTypeBase(Stream, TDSTypeArray(StoredType).ElementType, TDSTypeArray(CurrentType).ElementType,
              Pointer(PtrUInt(TDSTypeArray(CurrentType).ElementType.GetSize) * PtrUInt(I) + PtrUInt(Data)), Name, Machine, True, SameElementType)
          else
            LoadStreamTypeBase(Stream, TDSTypeArray(StoredType).ElementType, nil, nil, Name, Machine, True, False);
      end
      else
        for I := 0 to TDSTypeArray(StoredType).UpperBound - TDSTypeArray(StoredType).LowerBound do
          LoadStreamTypeBase(Stream, TDSTypeArray(StoredType).ElementType, nil, nil, Name, Machine, True, False)
    end
    else
      LoadStreamTypeBase(Stream, StoredType, nil, nil, Name, Machine, UseProc, False);
  end
  else
    LoadStreamTypeBase(Stream, StoredType, nil, nil, Name, Machine, UseProc, False);
end;
{ @end $70B54C }

{ @routine $70BB04 TXDMScript_LoadStreamTypeBase }
procedure TXDMScript.LoadStreamTypeBase(const fs: TStream; const typ: TDSTypeBase; const addr: Pointer; const nam: AnsiString; const sm: TXStateMachine; useproc: Boolean);
var
  I: Integer;
  Field: TDSVariable;
  Replaces: Boolean;
  Info: TXSerialProcInfo;
begin
  if (fs = nil) or (typ = nil) then Exit;
  case typ.TypeKind of
    dstcPointer: fs.Seek(Int64(4), soCurrent);
    dstcInteger, dstcFloat, dstcBoolean: fs.Read(addr^, typ.GetSize);
    dstcString: PAnsiString(addr)^ := LoadStrStream(fs);
    dstcArray:
      case GetItemTypeOfArray(TDSTypeArray(typ)).TypeKind of
        dstcPointer: fs.Seek(Int64(GetWireTypeSize32(typ)), soCurrent);
        dstcInteger, dstcFloat, dstcBoolean: fs.Read(addr^, typ.GetSize);
        dstcString, dstcClass:
          for I := 0 to TDSTypeArray(typ).UpperBound - TDSTypeArray(typ).LowerBound do
            LoadStreamTypeBase(fs, TDSTypeArray(typ).ElementType, Pointer(PtrUInt(TDSTypeArray(typ).ElementType.GetSize) * PtrUInt(I) + PtrUInt(addr)), nam, sm, True);
      end;
    dstcClass:
      begin
        GetSerialProcInfo(typ.Name, useproc, Replaces, Info);
        if not Replaces then
          for I := 0 to TDSTypeCompileBase(typ).GetVariablesCount - 1 do
          begin
            Field := TDSTypeCompileBase(typ).GetVariableByIndex(I);
            LoadStreamTypeBase(fs, Field.ValueType, Pointer(PtrUInt(Field.Address) + PtrUInt(addr)), Field.Name, sm, True);
          end;
        if Info <> nil then
          Info.DoUnserialize(fs, addr, @nam, sm, typ, nil, @ExactSerializedType);
      end;
  end;
end;
{ @end $70BB04 }

{ @routine $70BD14 TXDMScript_GetSerialProcInfo }
function TXDMScript.GetSerialProcInfo(ValueType: TDSTypeBase): TXSerialProcInfo;
begin
  if FSerialProcList <> nil then Result := FSerialProcList.GetSerialProc(ValueType)
  else Result := nil;
end;
{ @end $70BD14 }

{ @routine $70BD2C TXDMScript_FindSerialProcByName }
function TXDMScript.GetSerialProcInfo(const AName: AnsiString): TXSerialProcInfo; // @identity FindSerialProcByName
begin
  if FSerialProcList <> nil then Result := FSerialProcList.GetSerialProc(AName)
  else Result := nil;
end;
{ @end $70BD2C }

{ @routine $70BD44 TXDMScript_GetSerialProcByType }
function TXDMScript.GetSerialProcInfo(ValueType: TDSTypeBase; UseProc: Boolean; var ReplacesDefault: Boolean; var Info: TXSerialProcInfo): Boolean; // @identity GetSerialProcByType
begin
  if UseProc then Info := GetSerialProcInfo(ValueType) else Info := nil;
  if Info <> nil then ReplacesDefault := Info.ReplacesDefault else ReplacesDefault := False;
  Result := Info <> nil;
end;
{ @end $70BD44 }

{ @routine $70BD8C TXDMScript_GetSerialProcByName }
function TXDMScript.GetSerialProcInfo(const AName: AnsiString; UseProc: Boolean; var ReplacesDefault: Boolean; var Info: TXSerialProcInfo): Boolean; // @identity GetSerialProcByName
begin
  if UseProc then Info := GetSerialProcInfo(AName) else Info := nil;
  if Info <> nil then ReplacesDefault := Info.ReplacesDefault else ReplacesDefault := False;
  Result := Info <> nil;
end;
{ @end $70BD8C }

{ @routine $70BDD4 TXDMScript_DataTypeToSerialTypes }
function TXDMScript.DataTypeToSerialTypes(ValueType: TDSTypeBase): Integer;
var
  I: Integer;
begin
  if (ValueType.TypeKind <> dstcClass) and (ValueType.TypeKind <> dstcArray) then
  begin
    Result := -1;
    Exit;
  end;
  if ValueType.TypeKind = dstcClass then
    Result := IndexOfSerialTypes(ValueType)
  else
    Result := IndexOfSameSerialTypes(ValueType);
  if Result = -1 then
  begin
    GetOrCreateSerialTypes;
    if ValueType.TypeKind = dstcClass then
      for I := 0 to TDSTypeCompileBase(ValueType).GetVariablesCount - 1 do
        DataTypeToSerialTypes(TDSTypeCompileBase(ValueType).GetVariableByIndex(I).ValueType)
    else if ValueType.TypeKind = dstcArray then
      DataTypeToSerialTypes(TDSTypeArray(ValueType).ElementType);
    Result := AddSerialTypes(ValueType);
  end;
end;
{ @end $70BDD4 }

{ @routine $70BE60 TXDMScript_ArgumentsToSerialTypes }
function TXDMScript.ArgumentsToSerialTypes(Machine: TXStateMachine): Integer;
var
  I: Integer;
  Info: TXArgInfo;
  ValueType: TDSTypeBase;
begin
  Result := 0;
  if Machine.FArgs <> nil then
    for I := 0 to Machine.FArgs.GetInfoCount - 1 do
    begin
      Info := Machine.FArgs.GetInfoByInd(I);
      if Info.Active then
      begin
        ValueType := Machine.FArgs.GetInfoDataTypeByInd(I);
        if ValueType <> nil then
        begin
          Info.TypeIndex := DataTypeToSerialTypes(ValueType);
          if (Info.TypeIndex = -1) and IsBuiltinOrignType(ValueType) then Info.TypeIndex := -2;
        end;
        Result := Result + 1;
      end;
    end;
end;
{ @end $70BE60 }

{ @routine $70BEF0 TXDMScript_MachineLibraryToSerialTypes }
function TXDMScript.MachineLibraryToSerialTypes(const clean: Boolean): Integer;
var
  I: Integer;
begin
  Result := 0;
  if clean then
    CleanSerialTypes;
  if GetMachineLibrary <> nil then
    for I := 0 to GetMachineLibrary.Count - 1 do
      Result := Result + ArgumentsToSerialTypes(GetMachineLibrary.Get(I));
end;
{ @end $70BEF0 }

{ @routine $70BF48 TXDMScript_SerializedToSerialTypes }
procedure TXDMScript.SerializedToSerialTypes(const clean: Boolean);
var
  Name: AnsiString;
  I: Integer;
  Variable: TDSVariable;
begin
  if clean then
    CleanSerialTypes;
  if FSerializedObjects <> nil then
    for I := 0 to FSerializedObjects.Count - 1 do
    begin
      Name := FSerializedObjects[I];
      Variable := GetVarByName(Name);
      if Variable <> nil then
        DataTypeToSerialTypes(Variable.ValueType);
    end;
end;
{ @end $70BF48 }

{ @routine $70BFE8 TXDMScript_LoadSerialTypeClassFromStruct }
procedure TXDMScript.LoadSerialTypeClassFromStruct(ClassType: TDSTypeClass; Node: TOSWParserStruct);
var
  ValueType: TDSTypeBase;
  Member: TDSVariable;
  Defined: Boolean;
  Index: Integer;
begin
  Defined := Node.GetCount > 0;
  for Index := 0 to Node.GetCount - 1 do
  begin
    ValueType := BuiltInOrignByName(Node.GetChildByIndex(Index).Value);
    if ValueType = nil then
      ValueType := FTypeBaseByTypeName.GetTypeByName(DSTypeArraySyntaxToName(Node.GetChildByIndex(Index).Value));
    if ValueType <> nil then
    begin
      if not (dsoSizeClose in ValueType.Flags) then
        Defined := False;
      if ClassType.GetVarByName(Node.GetChildByIndex(Index).Name) = nil then
      begin
        Member := ClassType.CreateVariable(Node.GetChildByIndex(Index).Name, [dsoOptimization, dsoVisPublic], ValueType, 0, Point(0, 0));
        if Member = nil then
        begin
          {$IFNDEF UTILITY}eLog('LoadSerialTypeClassFromStruct() - failed to create member of class: ' +
            Node.Name + '::' + Node.GetChildByIndex(Index).Name + '=' + Node.GetChildByIndex(Index).Value){$ENDIF};
          Defined := False;
        end;
      end
      else
      begin
        {$IFNDEF UTILITY}eLog('LoadSerialTypeClassFromStruct() - already existed member of class: ' +
          Node.Name + '::' + Node.GetChildByIndex(Index).Name + '=' + Node.GetChildByIndex(Index).Value){$ENDIF};
        Defined := False;
      end;
    end
    else
    begin
      {$IFNDEF UTILITY}eLog('LoadSerialTypeClassFromStruct() - failed to create member of class: ' +
        Node.Name + '::' + Node.GetChildByIndex(Index).Name + '=' + Node.GetChildByIndex(Index).Value){$ENDIF};
      Defined := False;
    end;
  end;
  if Defined then
    ClassType.EditClose;
end;
{ @end $70BFE8 }

{ @routine $70C2B4 TXDMScript_SaveSerialTypeClassToStruct }
procedure TXDMScript.SaveSerialTypeClassToStruct(ValueType: TDSTypeClass; Node: TOSWParserStruct);
var
  I: Integer;
begin
  for I := 0 to ValueType.GetVariablesCount - 1 do
    if ValueType.GetVariableByIndex(I).ValueType.TypeKind = dstcArray then
      Node.WriteAsString(ValueType.GetVariableByIndex(I).Name, DSTypeArraySyntax(TDSTypeArray(ValueType.GetVariableByIndex(I).ValueType)))
    else
      Node.WriteAsString(ValueType.GetVariableByIndex(I).Name, ValueType.GetVariableByIndex(I).ValueType.Name);
end;
{ @end $70C2B4 }

{ @routine $70C374 TXDMScript_LoadSerialTypeArrayFromStruct }
function TXDMScript.LoadSerialTypeArrayFromStruct(Node: TOSWParserStruct): TDSTypeArray;
begin
  Result := TDSTypeArray(GetOrAddNewSerialTypesArray(Node.Value));
  {$IFNDEF UTILITY}
  if Result = nil then
    eLog('LoadSerialTypeArrayFromStruct() - failed to create array: ' + Node.Name + '=' + Node.Value);
  {$ENDIF}
end;
{ @end $70C374 }

{ @routine $70C444 TXDMScript_SaveSerialTypeArrayToStruct }
procedure TXDMScript.SaveSerialTypeArrayToStruct(ValueType: TDSTypeArray; Node: TOSWParserStruct);
begin
  Node.Name := DSTypeArrayName(ValueType);
  Node.Value := DSTypeArraySyntax(ValueType);
end;
{ @end $70C444 }

{ @routine $70C4B4 TXDMScript_LoadSerialFromParser }
procedure TXDMScript.LoadSerialFromParser(Root: TOSWParserStruct; Clean: Boolean);
var
  Index: Integer;
  Node: TOSWParserStruct;
  ClassType: TDSTypeClass;
  ArrayType: TDSTypeArray;
begin
  if FTypeBaseByTypeName = nil then
    GetOrCreateSerialTypes;
  if clean then
    CleanSerialTypes;
  for Index := 0 to Root.GetCount - 1 do
  begin
    Node := Root.GetChildByIndex(Index);
    if Node.GetCount > 0 then
    begin
      ClassType := TDSTypeClass(GetSerialTypesByName(Node.Name));
      if ClassType = nil then
        ClassType := AddNewSerialTypesClass(Node.Name);
      if ClassType <> nil then
        LoadSerialTypeClassFromStruct(ClassType, Node)
      else
        {$IFNDEF UTILITY}eLog('LoadSerialFromParser() - failed to create class: ' + Node.Name){$ENDIF};
    end
    else if IsParseArray(Node.Value) then
    begin
      ArrayType := LoadSerialTypeArrayFromStruct(Node);
      if ArrayType = nil then
        {$IFNDEF UTILITY}eLog('LoadSerialFromParser() - failed to create array: ' + Node.Name){$ENDIF};
    end
    else
      {$IFNDEF UTILITY}eLog('LoadSerialFromParser() - invalid format of array: ' + Node.Name){$ENDIF};
  end;
  EditCloseSerialTypes;
end;
{ @end $70C4B4 }

{ @routine $70C6B4 TXDMScript_SaveSerialToParser }
procedure TXDMScript.SaveSerialToParser(Root: TOSWParserStruct; Clean: Boolean);
var
  I: Integer;
  ValueType: TDSTypeBase;
  Node: TOSWParserStruct;
begin
  if clean then Root.Clear;
  if FTypeBaseByTypeName <> nil then
    for I := 0 to FTypeBaseByTypeName.GetTypeCount - 1 do
    begin
      ValueType := GetSerialTypesByIndex(I);
      if ValueType.TypeKind = dstcClass then
      begin
        Node := Root.AddChild(ValueType.Name);
        SaveSerialTypeClassToStruct(TDSTypeClass(ValueType), Node);
      end
      else if ValueType.TypeKind = dstcArray then
      begin
        Node := Root.AddChild(DSTypeArrayName(TDSTypeArray(ValueType)));
        SaveSerialTypeArrayToStruct(TDSTypeArray(ValueType), Node);
      end;
    end;
end;
{ @end $70C6B4 }

{ @routine $70C77C TXDMScript_LoadSerialFromBinStream }
procedure TXDMScript.LoadSerialFromBinStream(Stream: TStream; Clean: Boolean);
var
  I: Integer;
  Parser: TOSWParserEx;
  Node: TOSWParserStruct;
begin
  if FTypeBaseByTypeName = nil then
    GetOrCreateSerialTypes;
  if Clean then
    CleanSerialTypes;
  Parser := TOSWParserEx.Create;
  Parser.LoadFromBinStream(Stream);
  for I := 0 to Parser.GetCount - 1 do
  begin
    Node := Parser.GetSection(I);
    LoadSerialFromParser(Node, False);
  end;
  Parser.Free;
end;
{ @end $70C77C }

{ @routine $70C7F0 TXDMScript_SaveSerialToBinStream }
procedure TXDMScript.SaveSerialToBinStream(Stream: TStream);
var
  Parser: TOSWParserEx;
  Node: TOSWParserStruct;
begin
  Parser := TOSWParserEx.Create;
  Node := Parser.AddSection(nil, '', '', '');
  SaveSerialToParser(Node, False);
  Parser.SaveToBinStream(Stream);
  Parser.Free;
end;
{ @end $70C7F0 }

{ @routine $70C834 TXDMScript_CountGlobalSerialized }
function TXDMScript.CountGlobalSerialized: Integer;
var
  I: Integer;
begin
  if FSerializedObjects = nil then
    Result := 0
  else
  begin
    Result := 0;
    for I := 0 to FSerializedObjects.Count - 1 do
      if GetVarByName(FSerializedObjects[I]) <> nil then
        Result := Result + 1;
  end;
end;
{ @end $70C834 }

{ @routine $70C8D0 TXDMScript_LoadSerializedFromBinStream }
procedure TXDMScript.LoadSerializedFromBinStream(Stream: TStream);
var
  CurrentType: TDSTypeBase;
  Name, TypeName: AnsiString;
  Count, Index, TypeSize, DataSize: Integer;
  I: Integer;
  Symbol: TDSVariable;
  StoredType: TDSTypeBase;
  Data: Pointer;
begin
  Stream.Read(Count, SizeOf(Count));
  for I := 0 to Count - 1 do
  begin
    Name := LoadStrStream(Stream);
    TypeName := LoadStrStream(Stream);
    Stream.Read(Index, SizeOf(Index));
    Stream.Read(TypeSize, SizeOf(TypeSize));
    Stream.Read(DataSize, SizeOf(DataSize));
    Symbol := GetVarByName(Name);
    if Symbol <> nil then
    begin
      if Index = -2 then
        StoredType := BuiltInOrignByName(TypeName)
      else if (Index >= 0) and (Index < CountSerialTypes) and
        (Symbol.ValueType.TypeKind = GetSerialTypesByIndex(Index).TypeKind) then
        StoredType := GetSerialTypesByIndex(Index)
      else if FTypeBaseByTypeName <> nil then
        StoredType := FTypeBaseByTypeName.GetTypeByName(TypeName)
      else
        StoredType := nil;
      if not MatchesSerializedTypeSize(StoredType, TypeSize) then
      begin
        Stream.Seek(DataSize, soCurrent);
        {$IFNDEF UTILITY}eLog('LoadSerializedFromBinStream() - serialized type not found: ' + Name + '=' + TypeName){$ENDIF};
      end
      else
      begin
        CurrentType := Symbol.ValueType;
        Data := Symbol.Address;
        if IsSameTypes(StoredType, CurrentType, False) then
          LoadStreamTypeBase(Stream, nil, CurrentType, Data, Name, nil, True, True)
        else if StoredType.TypeKind = CurrentType.TypeKind then
          LoadStreamTypeBase(Stream, StoredType, CurrentType, Data, Name, nil, True, False)
        else
        begin
          Stream.Seek(DataSize, soCurrent);
          {$IFNDEF UTILITY}eLog('LoadSerializedFromBinStream() - invalid serialized type: ' + Name + '=' + TypeName){$ENDIF};
        end;
      end;
    end
    else
    begin
      Stream.Seek(DataSize, soCurrent);
      {$IFNDEF UTILITY}eLog('LoadSerializedFromBinStream() - unknown serialized variable: ' + Name + '=' + TypeName){$ENDIF};
    end;
  end;
end;
{ @end $70C8D0 }

{ @routine $70CC0C TXDMScript_SaveSerializedToBinStream }
procedure TXDMScript.SaveSerializedToBinStream(Stream: TStream);
var
  Name: AnsiString;
  I, Count, Index, TypeSize, DataSize: Integer;
  Symbol: TDSVariable;
begin
  if FSerializedObjects = nil then Count := 0
  else
  begin
    Count := 0;
    for I := 0 to FSerializedObjects.Count - 1 do
      if GetVarByName(FSerializedObjects[I]) <> nil then Inc(Count);
  end;
  Stream.Write(Count, SizeOf(Count));
  if Count > 0 then
    for I := 0 to FSerializedObjects.Count - 1 do
    begin
      Name := FSerializedObjects[I];
      Symbol := GetVarByName(Name);
      if Symbol <> nil then
      begin
        Index := DataTypeToSerialTypes(Symbol.ValueType);
        if (Index = -1) and IsBuiltinOrignType(Symbol.ValueType) then Index := -2;
        TypeSize := GetWireTypeSize32(Symbol.ValueType);
        DataSize := GetStreamSizeTypeBase(Symbol.ValueType, Symbol.Address, Symbol.Name, nil, True);
        SaveStrStream(Stream, Symbol.Name);
        SaveStrStream(Stream, Symbol.ValueType.Name);
        Stream.Write(Index, SizeOf(Index));
        Stream.Write(TypeSize, SizeOf(TypeSize));
        Stream.Write(DataSize, SizeOf(DataSize));
        SaveStreamTypeBase(Stream, Symbol.ValueType, Symbol.Address, Symbol.Name, nil, True);
      end;
    end;
end;
{ @end $70CC0C }

{$IFDEF CPUX86_64}{$IFDEF FPC}
procedure CallSerialStreamProcWin64(Handler: TDSFunction; Stream: TStream);
var
  Arguments: array of Pointer;
  StreamWasRegistered: Boolean;
  StreamHandle: TScriptHandle;
begin
  if (Handler = nil) or (Handler.Address = nil) then Exit;
  StreamWasRegistered := (Stream = nil) or
    (GlobalScriptHandleTable.FindHandle(Pointer(Stream)) <> SCRIPT_HANDLE_NIL);
  if Stream <> nil then
    StreamHandle := ScriptObjToHandle(Stream)
  else
    StreamHandle := SCRIPT_HANDLE_NIL;
  try
    SetLength(Arguments, 1);
    Arguments[0] := Pointer(PtrInt(StreamHandle));
    CallScriptProc(PtrInt(Handler.Address), Arguments);
  finally
    if not StreamWasRegistered then
      ScriptUnregisterObj(Stream);
  end;
end;

function SerialArgToScriptSlotWin64(Handler: TDSFunction; ArgIndex: Integer; Obj: TObject): Pointer;
var
  Arg: TDSVariable;
begin
  if Obj = nil then
  begin
    Result := nil;
    Exit;
  end;
  if (Handler <> nil) and (ArgIndex >= 0) and (ArgIndex < Handler.GetArgsCount) then
  begin
    Arg := Handler.GetArgByIndex(ArgIndex);
    if (Arg <> nil) and (Arg.ValueType <> nil) and
       (Arg.ValueType.TypeKind = dstcInteger) and (not (dsoReference in Arg.Flags)) then
    begin
      Result := Pointer(PtrInt(ScriptObjToHandle(Obj)));
      Exit;
    end;
  end;
  Result := Pointer(Obj);
end;
{$ENDIF}{$ENDIF}

{ @routine $70CDF0 TXDMScript_CallProcBeforeSerial }
procedure TXDMScript.CallProcBeforeSerial(Stream: TStream);
{$IFDEF CPUX86_64}{$IFDEF FPC}
begin
  CallSerialStreamProcWin64(FBeforeSerialize, Stream);
end;
{$ELSE}
var
  Arguments: array of Pointer;
begin
  if (FBeforeSerialize <> nil) and (FBeforeSerialize.Address <> nil) then
  begin
    SetLength(Arguments, 1);
    Arguments[0] := Stream;
    CallScriptProc(PtrInt(FBeforeSerialize.Address), Arguments);
  end;
end;
{$ENDIF}{$ELSE}
var
  Arguments: array of Pointer;
begin
  if (FBeforeSerialize <> nil) and (FBeforeSerialize.Address <> nil) then
  begin
    SetLength(Arguments, 1);
    Arguments[0] := Stream;
    CallScriptProc(PtrInt(FBeforeSerialize.Address), Arguments);
  end;
end;
{$ENDIF}
{ @end $70CDF0 }

{ @routine $70CEA0 TXDMScript_CallProcAfterSerial }
procedure TXDMScript.CallProcAfterSerial(Stream: TStream);
{$IFDEF CPUX86_64}{$IFDEF FPC}
begin
  CallSerialStreamProcWin64(FAfterSerialize, Stream);
end;
{$ELSE}
var
  Arguments: array of Pointer;
begin
  if (FAfterSerialize <> nil) and (FAfterSerialize.Address <> nil) then
  begin
    SetLength(Arguments, 1);
    Arguments[0] := Stream;
    CallScriptProc(PtrInt(FAfterSerialize.Address), Arguments);
  end;
end;
{$ENDIF}{$ELSE}
var
  Arguments: array of Pointer;
begin
  if (FAfterSerialize <> nil) and (FAfterSerialize.Address <> nil) then
  begin
    SetLength(Arguments, 1);
    Arguments[0] := Stream;
    CallScriptProc(PtrInt(FAfterSerialize.Address), Arguments);
  end;
end;
{$ENDIF}
{ @end $70CEA0 }

{ @routine $70CF50 TXDMScript_CallProcFinalSerial }
procedure TXDMScript.CallProcFinalSerial(Stream: TStream);
{$IFDEF CPUX86_64}{$IFDEF FPC}
begin
  CallSerialStreamProcWin64(FFinalSerialize, Stream);
end;
{$ELSE}
var
  Arguments: array of Pointer;
begin
  if (FFinalSerialize <> nil) and (FFinalSerialize.Address <> nil) then
  begin
    SetLength(Arguments, 1);
    Arguments[0] := Stream;
    CallScriptProc(PtrInt(FFinalSerialize.Address), Arguments);
  end;
end;
{$ENDIF}{$ELSE}
var
  Arguments: array of Pointer;
begin
  if (FFinalSerialize <> nil) and (FFinalSerialize.Address <> nil) then
  begin
    SetLength(Arguments, 1);
    Arguments[0] := Stream;
    CallScriptProc(PtrInt(FFinalSerialize.Address), Arguments);
  end;
end;
{$ENDIF}
{ @end $70CF50 }

{ @routine $70D000 TXDMScript_CallProcBeforeUnserial }
procedure TXDMScript.CallProcBeforeUnserial(Stream: TStream);
{$IFDEF CPUX86_64}{$IFDEF FPC}
begin
  CallSerialStreamProcWin64(FBeforeUnserialize, Stream);
end;
{$ELSE}
var
  Arguments: array of Pointer;
begin
  if (FBeforeUnserialize <> nil) and (FBeforeUnserialize.Address <> nil) then
  begin
    SetLength(Arguments, 1);
    Arguments[0] := Stream;
    CallScriptProc(PtrInt(FBeforeUnserialize.Address), Arguments);
  end;
end;
{$ENDIF}{$ELSE}
var
  Arguments: array of Pointer;
begin
  if (FBeforeUnserialize <> nil) and (FBeforeUnserialize.Address <> nil) then
  begin
    SetLength(Arguments, 1);
    Arguments[0] := Stream;
    CallScriptProc(PtrInt(FBeforeUnserialize.Address), Arguments);
  end;
end;
{$ENDIF}
{ @end $70D000 }

{ @routine $70D0B0 TXDMScript_CallProcAfterUnserial }
procedure TXDMScript.CallProcAfterUnserial(Stream: TStream);
{$IFDEF CPUX86_64}{$IFDEF FPC}
begin
  CallSerialStreamProcWin64(FAfterUnserialize, Stream);
end;
{$ELSE}
var
  Arguments: array of Pointer;
begin
  if (FAfterUnserialize <> nil) and (FAfterUnserialize.Address <> nil) then
  begin
    SetLength(Arguments, 1);
    Arguments[0] := Stream;
    CallScriptProc(PtrInt(FAfterUnserialize.Address), Arguments);
  end;
end;
{$ENDIF}{$ELSE}
var
  Arguments: array of Pointer;
begin
  if (FAfterUnserialize <> nil) and (FAfterUnserialize.Address <> nil) then
  begin
    SetLength(Arguments, 1);
    Arguments[0] := Stream;
    CallScriptProc(PtrInt(FAfterUnserialize.Address), Arguments);
  end;
end;
{$ENDIF}
{ @end $70D0B0 }

{ @routine $70D160 TXDMScript_CallProcFinalUnserial }
procedure TXDMScript.CallProcFinalUnserial(Stream: TStream);
{$IFDEF CPUX86_64}{$IFDEF FPC}
begin
  if FSerialProcList <> nil then
    FSerialProcList.DoPostList;
  CallSerialStreamProcWin64(FFinalUnserialize, Stream);
end;
{$ELSE}
var
  Arguments: array of Pointer;
begin
  if FSerialProcList <> nil then
    FSerialProcList.DoPostList;
  if (FFinalUnserialize <> nil) and (FFinalUnserialize.Address <> nil) then
  begin
    SetLength(Arguments, 1);
    Arguments[0] := Stream;
    CallScriptProc(PtrInt(FFinalUnserialize.Address), Arguments);
  end;
end;
{$ENDIF}{$ELSE}
var
  Arguments: array of Pointer;
begin
  if FSerialProcList <> nil then
    FSerialProcList.DoPostList;
  if (FFinalUnserialize <> nil) and (FFinalUnserialize.Address <> nil) then
  begin
    SetLength(Arguments, 1);
    Arguments[0] := Stream;
    CallScriptProc(PtrInt(FFinalUnserialize.Address), Arguments);
  end;
end;
{$ENDIF}
{ @end $70D160 }

{ @routine $70D1F8 TXDMScript_LoadFromBinStream }
procedure TXDMScript.LoadFromBinStream(Stream: TStream);
{$IFDEF CPUX86_64}{$IFDEF FPC}
var
  StreamWasRegistered: Boolean;
{$ENDIF}{$ENDIF}
begin
  if FTypeBaseByTypeName = nil then
    GetOrCreateSerialTypes;
  CleanSerialTypes;
  {$IFDEF CPUX86_64}{$IFDEF FPC}
  StreamWasRegistered := (Stream = nil) or
    (GlobalScriptHandleTable.FindHandle(Pointer(Stream)) <> SCRIPT_HANDLE_NIL);
  if Stream <> nil then
    ScriptObjToHandle(Stream);
  try
  {$ENDIF}{$ENDIF}
  Stream.Read(FSerialTypeCount, SizeOf(FSerialTypeCount));
  Stream.Read(FSerialMachineObjectCount, SizeOf(FSerialMachineObjectCount));
  Stream.Read(FSerialVariableCount, SizeOf(FSerialVariableCount));
  CallProcBeforeUnserial(Stream);
  if FSerialTypeCount > 0 then
    LoadSerialFromBinStream(Stream, False);
  if FSerialMachineObjectCount > 0 then
    GetMachineLibrary.LoadSerialsFromStream(Stream, True);
  if FSerialVariableCount > 0 then
    LoadSerializedFromBinStream(Stream);
  CallProcAfterUnserial(Stream);
  {$IFDEF CPUX86_64}{$IFDEF FPC}
  finally
    if not StreamWasRegistered then
      ScriptUnregisterObj(Stream);
  end;
  {$ENDIF}{$ENDIF}
end;
{ @end $70D1F8 }

{ @routine $70D2A4 TXDMScript_SaveToBinStream }
procedure TXDMScript.SaveToBinStream(Stream: TStream);
{$IFDEF CPUX86_64}{$IFDEF FPC}
var
  StreamWasRegistered: Boolean;
{$ENDIF}{$ENDIF}
begin
  if FTypeBaseByTypeName = nil then
    GetOrCreateSerialTypes;
  CleanSerialTypes;
  {$IFDEF CPUX86_64}{$IFDEF FPC}
  StreamWasRegistered := (Stream = nil) or
    (GlobalScriptHandleTable.FindHandle(Pointer(Stream)) <> SCRIPT_HANDLE_NIL);
  if Stream <> nil then
    ScriptObjToHandle(Stream);
  try
  {$ENDIF}{$ENDIF}
  SerializedToSerialTypes(False);
  FSerialMachineObjectCount := MachineLibraryToSerialTypes(False);
  FSerialTypeCount := FTypeBaseByTypeName.GetTypeCount;
  FSerialVariableCount := CountGlobalSerialized;
  Stream.Write(FSerialTypeCount, SizeOf(FSerialTypeCount));
  Stream.Write(FSerialMachineObjectCount, SizeOf(FSerialMachineObjectCount));
  Stream.Write(FSerialVariableCount, SizeOf(FSerialVariableCount));
  CallProcBeforeSerial(Stream);
  if FSerialTypeCount > 0 then
    SaveSerialToBinStream(Stream);
  if FSerialMachineObjectCount > 0 then
    GetMachineLibrary.SaveSerialsToStream(Stream, True);
  if FSerialVariableCount > 0 then
    SaveSerializedToBinStream(Stream);
  CallProcAfterSerial(Stream);
  {$IFDEF CPUX86_64}{$IFDEF FPC}
  finally
    if not StreamWasRegistered then
      ScriptUnregisterObj(Stream);
  end;
  {$ENDIF}{$ENDIF}
end;
{ @end $70D2A4 }

{ @routine $70D384 TXDMScript_EditCloseSerialTypes }
procedure TXDMScript.EditCloseSerialTypes;
var
  ValueType: TDSTypeBase;
  Index: Integer;
begin
  if FTypeBaseByTypeName <> nil then
    for Index := FTypeBaseByTypeName.GetTypeCount - 1 downto 0 do
    begin
      ValueType := GetSerialTypesByIndex(Index);
      if not (dsoSizeClose in ValueType.Flags) then
        ValueType.EditClose;
    end;
end;
{ @end $70D384 }

{ @routine $70D3C4 TXDMScript_IsSameTypes }
function TXDMScript.IsSameTypes(const typ1, typ2: TDSTypeBase; const compared: Boolean): Boolean;
var
  I: Integer;
begin
  if typ1 = typ2 then Result := True
  else if (typ1 = nil) or (typ2 = nil) then Result := False
  else if typ1.GetSize <> typ2.GetSize then Result := False
  else if typ1.TypeKind <> typ2.TypeKind then Result := False
  else if typ1.TypeKind = dstcClass then
  begin
    if TDSTypeCompileBase(typ1).GetVariablesCount <> TDSTypeCompileBase(typ2).GetVariablesCount then Result := False
    else
    begin
      Result := True;
      if not compared then
        for I := 0 to TDSTypeCompileBase(typ1).GetVariablesCount - 1 do
          if not IsSameTypes(TDSTypeCompileBase(typ1).GetVariableByIndex(I).ValueType,
            TDSTypeCompileBase(typ2).GetVariableByIndex(I).ValueType, compared) then
          begin
            Result := False;
            Break;
          end;
    end;
  end
  else if typ1.TypeKind = dstcArray then
    if not IsSameTypes(TDSTypeArray(typ1).ElementType, TDSTypeArray(typ2).ElementType, compared) then
      Result := False
    else Result := True
  else Result := True;
end;
{ @end $70D3C4 }

{ @routine $70D4D4 TXDMScript_AssignData }
procedure TXDMScript.AssignData(const typsrc, typdst: TDSTypeBase; const addrsrc, addrdst: Pointer; const compared: Boolean);
var
  SourceVariable, DestVariable: TDSVariable;
  Index, LastIndex: Integer;
begin
  if (typsrc = nil) or (typdst = nil) or (addrsrc = nil) or (addrdst = nil) then Exit;
  if IsSameTypes(typsrc, typdst, compared) then
  begin
    if typdst.TypeKind = dstcString then
      PAnsiString(addrdst)^ := PAnsiString(addrsrc)^
    else if typdst.TypeKind = dstcClass then
    begin
      for Index := 0 to TDSTypeCompileBase(typdst).GetVariablesCount - 1 do
      begin
        DestVariable := TDSTypeCompileBase(typdst).GetVariableByIndex(Index);
        SourceVariable := TDSTypeCompileBase(typsrc).GetVariableByIndex(Index);
        AssignData(SourceVariable.ValueType, DestVariable.ValueType,
          Pointer(PtrUInt(SourceVariable.Address) + PtrUInt(addrsrc)),
          Pointer(PtrUInt(DestVariable.Address) + PtrUInt(addrdst)), True);
      end;
    end
    else if typdst.TypeKind = dstcArray then
    begin
      for Index := 0 to TDSTypeArray(typdst).UpperBound - TDSTypeArray(typdst).LowerBound do
        AssignData(TDSTypeArray(typsrc).ElementType, TDSTypeArray(typdst).ElementType,
          Pointer(PtrUInt(TDSTypeArray(typsrc).ElementType.GetSize) * PtrUInt(Index) + PtrUInt(addrsrc)),
          Pointer(PtrUInt(TDSTypeArray(typdst).ElementType.GetSize) * PtrUInt(Index) + PtrUInt(addrdst)), True);
    end
    else
      Move(addrsrc^, addrdst^, typdst.GetSize);
  end
  else
  begin
    if typsrc.TypeKind <> typdst.TypeKind then Exit;
    if typdst.TypeKind = dstcClass then
    begin
      for Index := 0 to TDSTypeCompileBase(typdst).GetVariablesCount - 1 do
      begin
        DestVariable := TDSTypeCompileBase(typdst).GetVariableByIndex(Index);
        SourceVariable := TDSTypeCompileBase(typsrc).GetVarByName(DestVariable.Name);
        if SourceVariable <> nil then
          AssignData(SourceVariable.ValueType, DestVariable.ValueType,
            Pointer(PtrUInt(SourceVariable.Address) + PtrUInt(addrsrc)),
            Pointer(PtrUInt(DestVariable.Address) + PtrUInt(addrdst)), False);
      end;
    end
    else if typdst.TypeKind = dstcArray then
    begin
      if TDSTypeArray(typsrc).ElementType.TypeKind = TDSTypeArray(typdst).ElementType.TypeKind then
      begin
        LastIndex := MinInteger(Integer(TDSTypeArray(typdst).UpperBound - TDSTypeArray(typdst).LowerBound),
          Integer(TDSTypeArray(typsrc).UpperBound - TDSTypeArray(typsrc).LowerBound));
        for Index := 0 to LastIndex do
          AssignData(TDSTypeArray(typsrc).ElementType, TDSTypeArray(typdst).ElementType,
            Pointer(PtrUInt(TDSTypeArray(typsrc).ElementType.GetSize) * PtrUInt(Index) + PtrUInt(addrsrc)),
            Pointer(PtrUInt(TDSTypeArray(typdst).ElementType.GetSize) * PtrUInt(Index) + PtrUInt(addrdst)), False);
      end;
    end;
  end;
end;
{ @end $70D4D4 }

{ @routine $70D704 TXDMScript_ConstructorData }
procedure TXDMScript.ConstructorData(ValueType: TDSTypeBase; Data: Pointer);
var
  I: Integer;
  Field: TDSVariable;
  BaseType: TDSTypeBase;
  Handler: TDSFunction;
  Arguments: array of Pointer;
begin
  if (Data = nil) or (ValueType = nil) then Exit;
  Handler := ValueType.GetDefConstructor;
  if (Handler <> nil) or IsClassType(ValueType) then
  begin
    if (Handler <> nil) and (Handler.Address <> nil) then
    begin
      SetLength(Arguments, 1);
      Arguments[0] := Data;
      CallScriptMethod(PtrInt(Handler.Address), Arguments);
    end;
    if IsClassType(ValueType) then
      for I := 0 to TDSTypeClass(ValueType).GetVariablesCount - 1 do
      begin
        Field := TDSTypeClass(ValueType).GetVariableByIndex(I);
        BaseType := Field.ValueType;
        if IsClassType(BaseType) or IsArrayType(BaseType) or (BaseType.GetDefConstructor <> nil) then
          ConstructorData(BaseType, Pointer(PtrUInt(Field.Address) + PtrUInt(Data)));
      end;
  end
  else if IsArrayType(ValueType) then
  begin
    BaseType := ValueType;
    while IsArrayType(BaseType) do BaseType := TDSTypeArray(BaseType).ElementType;
    if (BaseType.GetDefConstructor <> nil) or IsClassType(BaseType) then
      for I := 0 to ValueType.GetSize div BaseType.GetSize - 1 do
        ConstructorData(BaseType, Pointer(PtrUInt(BaseType.GetSize) * PtrUInt(I) + PtrUInt(Data)));
  end;
end;
{ @end $70D704 }

{ @routine $70D8D4 TXDMScript_DestructorData }
procedure TXDMScript.DestructorData(ValueType: TDSTypeBase; Data: Pointer);
var
  I: Integer;
  Field: TDSVariable;
  BaseType: TDSTypeBase;
  Handler: TDSFunction;
  Arguments: array of Pointer;
begin
  if (Data = nil) or (ValueType = nil) then Exit;
  Handler := ValueType.GetDefDestructor;
  if (Handler <> nil) or IsClassType(ValueType) then
  begin
    if (Handler <> nil) and (Handler.Address <> nil) then
    begin
      SetLength(Arguments, 1);
      Arguments[0] := Data;
      CallScriptMethod(PtrInt(Handler.Address), Arguments);
    end;
    if IsClassType(ValueType) then
      for I := 0 to TDSTypeClass(ValueType).GetVariablesCount - 1 do
      begin
        Field := TDSTypeClass(ValueType).GetVariableByIndex(I);
        BaseType := Field.ValueType;
        if IsClassType(BaseType) or IsArrayType(BaseType) or (BaseType.GetDefDestructor <> nil) then
          DestructorData(BaseType, Pointer(PtrUInt(Field.Address) + PtrUInt(Data)));
      end;
  end
  else if IsArrayType(ValueType) then
  begin
    BaseType := ValueType;
    while IsArrayType(BaseType) do BaseType := TDSTypeArray(BaseType).ElementType;
    if (BaseType.GetDefDestructor <> nil) or IsClassType(BaseType) then
      for I := 0 to ValueType.GetSize div BaseType.GetSize - 1 do
        DestructorData(BaseType, Pointer(PtrUInt(BaseType.GetSize) * PtrUInt(I) + PtrUInt(Data)));
  end;
end;
{ @end $70D8D4 }

{ @routine $70DA80 TXDMScript_CreateData }
procedure TXDMScript.CreateData(ValueType: TDSTypeBase; var Data: Pointer; ZeroFill, Construct: Boolean);
begin
  if ValueType = nil then Exit;
  GetMem(Data, ValueType.GetSize);
  if ZeroFill then
    FillChar(Data^, ValueType.GetSize, 0);
  if Construct then
    ConstructorData(ValueType, Data);
end;
{ @end $70DA80 }

{ @routine $70DAD0 TXDMScript_DestroyData }
procedure TXDMScript.DestroyData(ValueType: TDSTypeBase; var Data: Pointer; Destruct: Boolean);
begin
  if Destruct then DestructorData(ValueType, Data);
  if Data <> nil then FreeMem(Data);
  Data := nil;
end;
{ @end $70DAD0 }

{ @routine $70DAF8 TXDMScript_GetOrCreateSerialProcList }
function TXDMScript.GetOrCreateSerialProcList: TXSerialProcList;
begin
  if FSerialProcList = nil then FSerialProcList := TXSerialProcList.Create;
  Result := FSerialProcList;
end;
{ @end $70DAF8 }

{ @routine $70DB20 TXDMScript_DestroySerialProcList }
procedure TXDMScript.DestroySerialProcList;
begin
  CleanSerialProcList;
  FreeAndNil(FSerialProcList);
end;
{ @end $70DB20 }

{ @routine $70DB38 TXDMScript_CleanSerialProcList }
procedure TXDMScript.CleanSerialProcList;
begin
  if FSerialProcList <> nil then FSerialProcList.Clean;
end;
{ @end $70DB38 }

{ @routine $70DB4C TXDMScript_PrepareSerialProcList }
procedure TXDMScript.PrepareSerialProcList;
var
  I: Integer;
  Info: TXSerialProcInfo;
begin
  if FSerialProcList <> nil then
    for I := 0 to FSerialProcList.Count - 1 do
    begin
      Info := FSerialProcList.GetSerialProc(I);
      Info.ResolvedType := GetTypeByName(Info.TypeName);
      if (Info.ResolvedType = nil) and (FFramework <> nil) then
        Info.ResolvedType := FFramework.GetTypeByName(Info.TypeName);
      if Info.ResolvedType = nil then
        {$IFNDEF UTILITY}eLog('PrepareSerialProcList() - unknown serialized type: ' + Info.TypeName){$ENDIF}
      else
      begin
        if Info.SerializeName <> '' then
        begin
          Info.Serialize := GetFuncByName(Info.SerializeName);
          if (Info.Serialize = nil) and (FFramework <> nil) then
            Info.Serialize := FFramework.GetFuncByName(Info.SerializeName);
          {$IFNDEF UTILITY}
          if Info.Serialize = nil then
            eLog('PrepareSerialProcList() - unknown serialize function: ' + Info.SerializeName)
          else if Info.Serialize.GetArgsCount > 5 then
            eLog('PrepareSerialProcList() - incorrect serialize arguments: ' + Info.SerializeName);
          {$ENDIF}
        end
        else
          Info.Serialize := nil;
        if Info.UnserializeName <> '' then
        begin
          Info.Unserialize := GetFuncByName(Info.UnserializeName);
          if (Info.Unserialize = nil) and (FFramework <> nil) then
            Info.Unserialize := FFramework.GetFuncByName(Info.UnserializeName);
          {$IFNDEF UTILITY}
          if Info.Unserialize = nil then
            eLog('PrepareSerialProcList() - unknown unserialize function: ' + Info.UnserializeName)
          else if Info.Unserialize.GetArgsCount > 7 then
            eLog('PrepareSerialProcList() - incorrect unserialize arguments: ' + Info.UnserializeName);
          {$ENDIF}
        end
        else
          Info.Unserialize := nil;
        if Info.SerializeSizeName <> '' then
        begin
          Info.SerializeSize := GetFuncByName(Info.SerializeSizeName);
          if (Info.SerializeSize = nil) and (FFramework <> nil) then
            Info.SerializeSize := FFramework.GetFuncByName(Info.SerializeSizeName);
          {$IFNDEF UTILITY}
          if Info.SerializeSize = nil then
            eLog('PrepareSerialProcList() - unknown serialize size function: ' + Info.SerializeSizeName)
          else if Info.SerializeSize.GetArgsCount > 5 then
            eLog('PrepareSerialProcList() - incorrect serialize size arguments: ' + Info.SerializeSizeName);
          {$ENDIF}
        end
        else
          Info.SerializeSize := nil;
        if Info.UnserializePostName <> '' then
        begin
          Info.UnserializePost := GetFuncByName(Info.UnserializePostName);
          if (Info.UnserializePost = nil) and (FFramework <> nil) then
            Info.UnserializePost := FFramework.GetFuncByName(Info.UnserializePostName);
          {$IFNDEF UTILITY}
          if Info.UnserializePost = nil then
            eLog('PrepareSerialProcList() - unknown unserialize post function: ' + Info.UnserializePostName)
          else if Info.UnserializePost.GetArgsCount > 3 then
            eLog('PrepareSerialProcList() - incorrect unserialize post arguments: ' + Info.UnserializePostName);
          {$ENDIF}
        end
        else
          Info.UnserializePost := nil;
        if Info.UnserializeSeekName <> '' then
        begin
          Info.UnserializeSeek := GetFuncByName(Info.UnserializeSeekName);
          if (Info.UnserializeSeek = nil) and (FFramework <> nil) then
            Info.UnserializeSeek := FFramework.GetFuncByName(Info.UnserializeSeekName);
          {$IFNDEF UTILITY}
          if Info.UnserializeSeek = nil then
            eLog('PrepareSerialProcList() - unknown unserialize seek function: ' + Info.UnserializeSeekName)
          else if (Info.UnserializeSeek.GetArgsCount > 4) or (Info.UnserializeSeek.GetArgByIndex(0).ValueType.TypeKind <> dstcInteger) then
            eLog('PrepareSerialProcList() - incorrect unserialize seek arguments: ' + Info.UnserializeSeekName);
          {$ENDIF}
        end
        else
          Info.UnserializeSeek := nil;
      end;
    end;
  if FBeforeSerializeName = '' then
    FBeforeSerialize := nil
  else
  begin
    FBeforeSerialize := GetFuncByName(FBeforeSerializeName);
    if (FBeforeSerialize = nil) and (FFramework <> nil) then
      FBeforeSerialize := FFramework.GetFuncByName(FBeforeSerializeName);
    {$IFNDEF UTILITY}
    if FBeforeSerialize = nil then
      eLog('PrepareSerialProcList() - unknown before serialize function: ' + FBeforeSerializeName)
    else if (FBeforeSerialize.GetArgsCount <> 1) or (FBeforeSerialize.GetArgByIndex(0).ValueType.TypeKind <> dstcInteger) then
      eLog('PrepareSerialProcList() - incorrect before serialize arguments: ' + FBeforeSerializeName);
    {$ENDIF}
  end;
  if FAfterSerializeName = '' then
    FAfterSerialize := nil
  else
  begin
    FAfterSerialize := GetFuncByName(FAfterSerializeName);
    if (FAfterSerialize = nil) and (FFramework <> nil) then
      FAfterSerialize := FFramework.GetFuncByName(FAfterSerializeName);
    {$IFNDEF UTILITY}
    if FAfterSerialize = nil then
      eLog('PrepareSerialProcList() - unknown after serialize function: ' + FAfterSerializeName)
    else if (FAfterSerialize.GetArgsCount <> 1) or (FAfterSerialize.GetArgByIndex(0).ValueType.TypeKind <> dstcInteger) then
      eLog('PrepareSerialProcList() - incorrect after serialize arguments: ' + FAfterSerializeName);
    {$ENDIF}
  end;
  if FFinalSerializeName = '' then
    FFinalSerialize := nil
  else
  begin
    FFinalSerialize := GetFuncByName(FFinalSerializeName);
    if (FFinalSerialize = nil) and (FFramework <> nil) then
      FFinalSerialize := FFramework.GetFuncByName(FFinalSerializeName);
    {$IFNDEF UTILITY}
    if FFinalSerialize = nil then
      eLog('PrepareSerialProcList() - unknown final serialize function: ' + FFinalSerializeName)
    else if (FFinalSerialize.GetArgsCount <> 1) or (FFinalSerialize.GetArgByIndex(0).ValueType.TypeKind <> dstcInteger) then
      eLog('PrepareSerialProcList() - incorrect final serialize arguments: ' + FFinalSerializeName);
    {$ENDIF}
  end;
  if FBeforeUnserializeName = '' then
    FBeforeUnserialize := nil
  else
  begin
    FBeforeUnserialize := GetFuncByName(FBeforeUnserializeName);
    if (FBeforeUnserialize = nil) and (FFramework <> nil) then
      FBeforeUnserialize := FFramework.GetFuncByName(FBeforeUnserializeName);
    {$IFNDEF UTILITY}
    if FBeforeUnserialize = nil then
      eLog('PrepareSerialProcList() - unknown before unserialize function: ' + FBeforeUnserializeName)
    else if (FBeforeUnserialize.GetArgsCount <> 1) or (FBeforeUnserialize.GetArgByIndex(0).ValueType.TypeKind <> dstcInteger) then
      eLog('PrepareSerialProcList() - incorrect before unserialize arguments: ' + FBeforeUnserializeName);
    {$ENDIF}
  end;
  if FAfterUnserializeName = '' then
    FAfterUnserialize := nil
  else
  begin
    FAfterUnserialize := GetFuncByName(FAfterUnserializeName);
    if (FAfterUnserialize = nil) and (FFramework <> nil) then
      FAfterUnserialize := FFramework.GetFuncByName(FAfterUnserializeName);
    {$IFNDEF UTILITY}
    if FAfterUnserialize = nil then
      eLog('PrepareSerialProcList() - unknown after unserialize function: ' + FAfterUnserializeName)
    else if (FAfterUnserialize.GetArgsCount <> 1) or (FAfterUnserialize.GetArgByIndex(0).ValueType.TypeKind <> dstcInteger) then
      eLog('PrepareSerialProcList() - incorrect after unserialize arguments: ' + FAfterUnserializeName);
    {$ENDIF}
  end;
  if FFinalUnserializeName = '' then
    FFinalUnserialize := nil
  else
  begin
    FFinalUnserialize := GetFuncByName(FFinalUnserializeName);
    if (FFinalUnserialize = nil) and (FFramework <> nil) then
      FFinalUnserialize := FFramework.GetFuncByName(FFinalUnserializeName);
    {$IFNDEF UTILITY}
    if FFinalUnserialize = nil then
      eLog('PrepareSerialProcList() - unknown final unserialize function: ' + FFinalUnserializeName)
    else if (FFinalUnserialize.GetArgsCount <> 1) or (FFinalUnserialize.GetArgByIndex(0).ValueType.TypeKind <> dstcInteger) then
      eLog('PrepareSerialProcList() - incorrect final unserialize arguments: ' + FFinalUnserializeName);
    {$ENDIF}
  end;
end;
{ @end $70DB4C }

{ @routine $70E9FC TXDMScript_GetFunction }
function TXDMScript.GetFunction(const Name: AnsiString): TDSFunction;
begin
  Result := GetFuncByName(Name);
  if (Result = nil) and (FFramework <> nil) then
    Result := FFramework.GetFuncByName(Name);
end;
{ @end $70E9FC }

{ @routine $70EA28 TXDMScript_OnCodeChanged }
procedure TXDMScript.OnCodeChanged(Sender: TObject);
begin
  FGlobalDefinitionsChanged := True;
end;
{ @end $70EA28 }

{ @routine $70EA30 TXSerialProcInfo_CallProc }
procedure TXSerialProcInfo.CallProc(Handler: TDSFunction; Arg0, Arg1, Arg2, Arg3, Arg4, Arg5, Arg6: Pointer);
var
  Entry: Pointer;
begin
  if (Handler <> nil) and (Handler.Address <> nil) and (Handler.GetArgsCount < 8) then
  begin
    Entry := Handler.Address;
    {$IFDEF CPUX86_64}
    {$IFDEF FPC}
    if IsBytecodeEntryPoint(Entry) then
    begin
      case Handler.GetArgsCount of
        0: if not ExecuteBytecodeEntryPoint(Entry, [], Handler.Name) then
             {$IFNDEF UTILITY}eLog('TXSerialProcInfo.CallProc(%s): bytecode VM error', [Handler.Name]){$ENDIF};
        1: if not ExecuteBytecodeEntryPoint(Entry, [Arg0], Handler.Name) then
             {$IFNDEF UTILITY}eLog('TXSerialProcInfo.CallProc(%s): bytecode VM error', [Handler.Name]){$ENDIF};
        2: if not ExecuteBytecodeEntryPoint(Entry, [Arg0, Arg1], Handler.Name) then
             {$IFNDEF UTILITY}eLog('TXSerialProcInfo.CallProc(%s): bytecode VM error', [Handler.Name]){$ENDIF};
        3: if not ExecuteBytecodeEntryPoint(Entry, [Arg0, Arg1, Arg2], Handler.Name) then
             {$IFNDEF UTILITY}eLog('TXSerialProcInfo.CallProc(%s): bytecode VM error', [Handler.Name]){$ENDIF};
        4: if not ExecuteBytecodeEntryPoint(Entry, [Arg0, Arg1, Arg2, Arg3], Handler.Name) then
             {$IFNDEF UTILITY}eLog('TXSerialProcInfo.CallProc(%s): bytecode VM error', [Handler.Name]){$ENDIF};
        5: if not ExecuteBytecodeEntryPoint(Entry, [Arg0, Arg1, Arg2, Arg3, Arg4], Handler.Name) then
             {$IFNDEF UTILITY}eLog('TXSerialProcInfo.CallProc(%s): bytecode VM error', [Handler.Name]){$ENDIF};
        6: if not ExecuteBytecodeEntryPoint(Entry, [Arg0, Arg1, Arg2, Arg3, Arg4, Arg5], Handler.Name) then
             {$IFNDEF UTILITY}eLog('TXSerialProcInfo.CallProc(%s): bytecode VM error', [Handler.Name]){$ENDIF};
        7: if not ExecuteBytecodeEntryPoint(Entry, [Arg0, Arg1, Arg2, Arg3, Arg4, Arg5, Arg6], Handler.Name) then
             {$IFNDEF UTILITY}eLog('TXSerialProcInfo.CallProc(%s): bytecode VM error', [Handler.Name]){$ENDIF};
      end;
    end
    else
    begin
      LogScriptVMDiagnostic(
        'Blocked non-bytecode TXSerialProcInfo.CallProc("' + Handler.Name +
        '") at 0x' + IntToHex(PtrUInt(Entry), 16)
      );
      {$IFNDEF UTILITY}eLog('Blocked non-bytecode TXSerialProcInfo.CallProc(%s) at 0x%x', [Handler.Name, PtrUInt(Entry)]){$ENDIF};
    end;
    {$ELSE}
    case Handler.GetArgsCount of
      0: InvokeScriptStdCallWin64(Entry, [nil]);
      1: InvokeScriptStdCallWin64(Entry, [nil, Arg0]);
      2: InvokeScriptStdCallWin64(Entry, [nil, Arg0, Arg1]);
      3: InvokeScriptStdCallWin64(Entry, [nil, Arg0, Arg1, Arg2]);
      4: InvokeScriptStdCallWin64(Entry, [nil, Arg0, Arg1, Arg2, Arg3]);
      5: InvokeScriptStdCallWin64(Entry, [nil, Arg0, Arg1, Arg2, Arg3, Arg4]);
      6: InvokeScriptStdCallWin64(Entry, [nil, Arg0, Arg1, Arg2, Arg3, Arg4, Arg5]);
      7: InvokeScriptStdCallWin64(Entry, [nil, Arg0, Arg1, Arg2, Arg3, Arg4, Arg5, Arg6]);
    end;
    {$ENDIF}
    {$ELSE}
    if Handler.GetArgsCount > 6 then
      asm
        push Arg6
      end;
    if Handler.GetArgsCount > 5 then
      asm
        push Arg5
      end;
    if Handler.GetArgsCount > 4 then
      asm
        push Arg4
      end;
    if Handler.GetArgsCount > 3 then
      asm
        push Arg3
      end;
    if Handler.GetArgsCount > 2 then
      asm
        push Arg2
      end;
    if Handler.GetArgsCount > 1 then
      asm
        push Arg1
      end;
    if Handler.GetArgsCount > 0 then
      asm
        push Arg0
      end;
    asm
      push 0
      call Entry
    end;
    {$ENDIF}
  end;
end;
{ @end $70EA30 }

{ @routine $70EAD0 TXSerialProcInfo_Create }
constructor TXSerialProcInfo.Create;
begin
  FPendingPostUnserialize := TPersistentObjectList.Create;
  FPendingPostUnserialize.ReleaseStorageOnClear := False;
end;
{ @end $70EAD0 }

{ @routine $70EB14 TXSerialProcInfo_Destroy }
destructor TXSerialProcInfo.Destroy;
begin
  FPendingPostUnserialize.CleanFree;
  inherited Destroy;
end;
{ @end $70EB14 }

{ @routine $70EB44 TXSerialProcInfo_DoSerialize }
procedure TXSerialProcInfo.DoSerialize(Stream, Data, Name, Machine, ValueType: Pointer);
{$IFDEF CPUX86_64}{$IFDEF FPC}
var
  StreamWasRegistered: Boolean;
  StreamArg, MachineArg, TypeArg: Pointer;
{$ENDIF}{$ENDIF}
begin
  if (Serialize <> nil) and (Serialize.Address <> nil) and (Serialize.GetArgsCount < 6) then
  begin
    {$IFDEF CPUX86_64}{$IFDEF FPC}
    StreamWasRegistered := (Stream = nil) or
      (GlobalScriptHandleTable.FindHandle(Stream) <> SCRIPT_HANDLE_NIL);
    StreamArg := SerialArgToScriptSlotWin64(Serialize, 0, TStream(Stream));
    MachineArg := SerialArgToScriptSlotWin64(Serialize, 3, TXStateMachine(Machine));
    TypeArg := SerialArgToScriptSlotWin64(Serialize, 4, TDSTypeBase(ValueType));
    try
      CallProc(Serialize, StreamArg, Data, Name, MachineArg, TypeArg, nil, nil);
    finally
      if not StreamWasRegistered then
        ScriptUnregisterObj(TStream(Stream));
    end;
    {$ELSE}
    CallProc(Serialize, Stream, Data, Name, Machine, ValueType, nil, nil);
    {$ENDIF}{$ELSE}
    CallProc(Serialize, Stream, Data, Name, Machine, ValueType, nil, nil);
    {$ENDIF}
  end;
end;
{ @end $70EB44 }

{ @routine $70EB94 TXSerialProcInfo_DoUnserialize }
procedure TXSerialProcInfo.DoUnserialize(Stream, Data, Name, Machine, ValueType, SavedType, ExactType: Pointer);
{$IFDEF CPUX86_64}{$IFDEF FPC}
var
  StreamWasRegistered: Boolean;
  StreamArg, MachineArg, TypeArg, SavedTypeArg: Pointer;
{$ENDIF}{$ENDIF}
begin
  if (Unserialize <> nil) and (Unserialize.Address <> nil) and (Unserialize.GetArgsCount < 8) then
  begin
    {$IFDEF CPUX86_64}{$IFDEF FPC}
    StreamWasRegistered := (Stream = nil) or
      (GlobalScriptHandleTable.FindHandle(Stream) <> SCRIPT_HANDLE_NIL);
    StreamArg := SerialArgToScriptSlotWin64(Unserialize, 0, TStream(Stream));
    MachineArg := SerialArgToScriptSlotWin64(Unserialize, 3, TXStateMachine(Machine));
    TypeArg := SerialArgToScriptSlotWin64(Unserialize, 4, TDSTypeBase(ValueType));
    SavedTypeArg := SerialArgToScriptSlotWin64(Unserialize, 5, TDSTypeBase(SavedType));
    try
      CallProc(Unserialize, StreamArg, Data, Name, MachineArg, TypeArg, SavedTypeArg, ExactType);
    finally
      if not StreamWasRegistered then
        ScriptUnregisterObj(TStream(Stream));
    end;
    {$ELSE}
    CallProc(Unserialize, Stream, Data, Name, Machine, ValueType, SavedType, ExactType);
    {$ENDIF}{$ELSE}
    CallProc(Unserialize, Stream, Data, Name, Machine, ValueType, SavedType, ExactType);
    {$ENDIF}
  end;
  if (UnserializePost <> nil) and (UnserializePost.Address <> nil) and (UnserializePost.GetArgsCount < 4) then
    AddPost(Data, PAnsiString(Name)^, TXStateMachine(Machine));
end;
{ @end $70EB94 }

{ @routine $70EC10 TXSerialProcInfo_GetSerializeSize }
function TXSerialProcInfo.GetSerializeSize(Data, Name, Machine, ValueType: Pointer): Integer;
var
  DataSize: Integer;
  {$IFDEF CPUX86_64}{$IFDEF FPC}
  MachineArg, TypeArg: Pointer;
  {$ENDIF}{$ENDIF}
begin
  if (SerializeSize <> nil) and (SerializeSize.Address <> nil) and (SerializeSize.GetArgsCount < 6) then
  begin
    DataSize := 0;
    {$IFDEF CPUX86_64}{$IFDEF FPC}
    MachineArg := SerialArgToScriptSlotWin64(SerializeSize, 3, TXStateMachine(Machine));
    TypeArg := SerialArgToScriptSlotWin64(SerializeSize, 4, TDSTypeBase(ValueType));
    CallProc(SerializeSize, @DataSize, Data, Name, MachineArg, TypeArg, nil, nil);
    {$ELSE}
    CallProc(SerializeSize, @DataSize, Data, Name, Machine, ValueType, nil, nil);
    {$ENDIF}{$ELSE}
    CallProc(SerializeSize, @DataSize, Data, Name, Machine, ValueType, nil, nil);
    {$ENDIF}
    Result := DataSize;
  end
  else Result := 0;
end;
{ @end $70EC10 }

{ @routine $70EC68 TXSerialProcInfo_DoSeek }
procedure TXSerialProcInfo.DoSeek(Stream, Name, Machine, ValueType: Pointer);
{$IFDEF CPUX86_64}{$IFDEF FPC}
var
  StreamWasRegistered: Boolean;
  StreamArg, MachineArg, TypeArg: Pointer;
{$ENDIF}{$ENDIF}
begin
  if (UnserializeSeek <> nil) and (UnserializeSeek.Address <> nil) and (UnserializeSeek.GetArgsCount < 5) then
  begin
    {$IFDEF CPUX86_64}{$IFDEF FPC}
    StreamWasRegistered := (Stream = nil) or
      (GlobalScriptHandleTable.FindHandle(Stream) <> SCRIPT_HANDLE_NIL);
    StreamArg := SerialArgToScriptSlotWin64(UnserializeSeek, 0, TStream(Stream));
    MachineArg := SerialArgToScriptSlotWin64(UnserializeSeek, 2, TXStateMachine(Machine));
    TypeArg := SerialArgToScriptSlotWin64(UnserializeSeek, 3, TDSTypeBase(ValueType));
    try
      CallProc(UnserializeSeek, StreamArg, Name, MachineArg, TypeArg, nil, nil, nil);
    finally
      if not StreamWasRegistered then
        ScriptUnregisterObj(TStream(Stream));
    end;
    {$ELSE}
    CallProc(UnserializeSeek, Stream, Name, Machine, ValueType, nil, nil, nil);
    {$ENDIF}{$ELSE}
    CallProc(UnserializeSeek, Stream, Name, Machine, ValueType, nil, nil, nil);
    {$ENDIF}
  end;
end;
{ @end $70EC68 }

{ @routine $70ECB8 TXSerialProcInfo_CallPost }
procedure TXSerialProcInfo.CallPost(Index: Integer);
var
  Data, Name: Pointer;
  Item: TXSerialPostInfo;
  Machine: TXStateMachine;
  {$IFDEF CPUX86_64}{$IFDEF FPC}
  MachineArg: Pointer;
  {$ENDIF}{$ENDIF}
begin
  if (Index >= 0) and (Index < FPendingPostUnserialize.Count) and
     (UnserializePost <> nil) and (UnserializePost.Address <> nil) and
     (UnserializePost.GetArgsCount < 4) then
  begin
    Item := TXSerialPostInfo(FPendingPostUnserialize.List^[Index]);
    Data := Item.Data;
    Name := @Item.Name;
    Machine := Item.Machine;
    {$IFDEF CPUX86_64}{$IFDEF FPC}
    MachineArg := SerialArgToScriptSlotWin64(UnserializePost, 2, Machine);
    CallProc(UnserializePost, Data, Name, MachineArg, nil, nil, nil, nil);
    {$ELSE}
    CallProc(UnserializePost, Data, Name, Machine, nil, nil, nil, nil);
    {$ENDIF}{$ELSE}
    CallProc(UnserializePost, Data, Name, Machine, nil, nil, nil, nil);
    {$ENDIF}
  end;
end;
{ @end $70ECB8 }

{ @routine $70ED14 TXSerialProcInfo_DoPostList }
procedure TXSerialProcInfo.DoPostList;
var
  I: Integer;
begin
  for I := 0 to FPendingPostUnserialize.Count - 1 do
    CallPost(I);
  ClearPostList;
end;
{ @end $70ED14 }

{ @routine $70ED40 TXSerialProcInfo_ClearPostList }
procedure TXSerialProcInfo.ClearPostList;
begin
  FPendingPostUnserialize.Clean;
end;
{ @end $70ED40 }

{ @routine $70ED4C TXSerialProcInfo_AddPost }
procedure TXSerialProcInfo.AddPost(Data: Pointer; const Name: AnsiString; Machine: TXStateMachine);
var
  Item: TXSerialPostInfo;
begin
  Item := TXSerialPostInfo.Create;
  Item.Data := Data;
  Item.Name := Name;
  Item.Machine := Machine;
  FPendingPostUnserialize.Add(Item);
end;
{ @end $70ED4C }

{ @routine $70ED90 TXSerialProcList_Create }
constructor TXSerialProcList.Create;
begin
  inherited Create;
  ReleaseStorageOnClear := False;
end;
{ @end $70ED90 }

{ @routine $70EDCC TXSerialProcList_Destroy }
destructor TXSerialProcList.Destroy;
begin
  Clean;
  inherited Destroy;
end;
{ @end $70EDCC }

{ @routine $70EDF8 TXSerialProcList_AddSerialProc }
function TXSerialProcList.AddSerialProc: TXSerialProcInfo;
begin
  Result := TXSerialProcInfo.Create;
  Add(Result);
end;
{ @end $70EDF8 }

{ @routine $70EE18 TXSerialProcList_GetSerialProc }
function TXSerialProcList.GetSerialProc(Index: Integer): TXSerialProcInfo;
begin
  if (Index >= 0) and (Index < Count) then
    Result := TXSerialProcInfo(List^[Index])
  else
    Result := nil;
end;
{ @end $70EE18 }

{ @routine $70EE2C TXSerialProcList_GetSerialProcByName }
function TXSerialProcList.GetSerialProc(const AName: AnsiString): TXSerialProcInfo; // @identity GetSerialProcByName
var
  Index: Integer;
begin
  Index := IndexOfSerialProc(AName);
  if Index = -1 then Result := nil
  else Result := TXSerialProcInfo(List^[Index]);
end;
{ @end $70EE2C }

{ @routine $70EE48 TXSerialProcList_GetSerialProcByType }
function TXSerialProcList.GetSerialProc(ValueType: TDSTypeBase): TXSerialProcInfo; // @identity GetSerialProcByType
var
  Index: Integer;
begin
  Index := IndexOfSerialProc(ValueType);
  if Index = -1 then Result := nil
  else Result := TXSerialProcInfo(List^[Index]);
end;
{ @end $70EE48 }

{ @routine $70EE64 TXSerialProcList_IndexOfSerialProc }
function TXSerialProcList.IndexOfSerialProc(const AName: AnsiString): Integer;
var
  I: Integer;
begin
  Result := -1;
  for I := 0 to Count - 1 do
    if SameText(AName, TXSerialProcInfo(List^[I]).TypeName) then
    begin
      Result := I;
      Break;
    end;
end;
{ @end $70EE64 }

{ @routine $70EEA8 TXSerialProcList_IndexOfSerialProcByType }
function TXSerialProcList.IndexOfSerialProc(ValueType: TDSTypeBase): Integer; // @identity IndexOfSerialProcByType
var
  I: Integer;
begin
  Result := -1;
  for I := 0 to Count - 1 do
    if (TXSerialProcInfo(List^[I]).ResolvedType = ValueType) then
    begin
      Result := I;
      Break;
    end;
end;
{ @end $70EEA8 }

{ @routine $70EED4 TXSerialProcList_DoPostList }
procedure TXSerialProcList.DoPostList;
var
  I: Integer;
begin
  for I := 0 to Count - 1 do
    GetSerialProc(I).DoPostList;
end;
{ @end $70EED4 }

// @unit-initialization $70EF3C
// @unit-finalization $70EEFC
initialization
finalization
  ReleaseDMScript;

end.
