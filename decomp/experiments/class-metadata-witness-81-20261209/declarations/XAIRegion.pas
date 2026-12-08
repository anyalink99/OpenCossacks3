unit XAIRegion;

{ Classes of the native unit XAIRegion declared by the eighty-first class witness route
  (class-metadata-witness-81, FREE20, wave 14).
  The AI regions of the game (scan areas of the map with their state machine scripts).
  Only the layout and the published properties are described: the methods stay native
  (dep_<VA> boundaries of the installed accessors). }

interface

uses Classes, OSWPersistentClasses, OSWVectorLists, OSWMisc, OSWCadencer, XDateTimeManager, XSpacePartition, XPlayer, XStateMachine;

type

  { Eighty-first route (FREE20): the scan mode of an AI region, values and EnumUnitName XAIRegion from the native
    TypeInfo 0x766458 }
  TXAIRegionScanMode = (airsmGameObjects, airsmGroups);

  { Eighty-first route (FREE20): an AI region (a scan rectangle of the map with its state machine and scan options). }
  TXAIRegion = class(TCollectionItem)
  private
    FName: String;                               { 0C }
    FEnabled: Boolean;                           { 10 }
    FMinX: Single;                               { 14 }
    FMinY: Single;                               { 18 }
    FMaxX: Single;                               { 1C }
    FMaxY: Single;                               { 20 }
    FMinXIndex: Integer;                         { 24 }
    FMinYIndex: Integer;                         { 28 }
    FMaxXIndex: Integer;                         { 2C }
    FMaxYIndex: Integer;                         { 30 }
    FObjectList1: TPersistentObjectList;         { 34; identifier not evidenced; role from code }
    FObjectList2: TPersistentObjectList;         { 38; identifier not evidenced; role from code }
    FIntegerList: TIntegerList;                  { 3C; identifier not evidenced; role from code }
    FStateMachine: TXStateMachine;               { 40 }
    FScanObjects: Boolean;                       { 44 }
    FInterval: Integer;                          { 48 }
    FDeltaTime: Single;                          { 4C }
    FScanPlayer: TXPlayer;                       { 50 }
    FScanPlayerName: String;                     { 54 }
    FOnInclude: String;                          { 58 }
    FOnDeclude: String;                          { 5C }
    FOnNotify: String;                           { 60 }
    FUnknown64: Integer;                         { 64; zeroed by the constructor and the unit routine 0x7672F0, copied by Assign; role not evidenced }
    FUnknown68: Integer;                         { 68; zeroed by the constructor and the unit routine 0x7672F0, copied by Assign; role not evidenced }
    FExecuteAsFunc: Boolean;                     { 6C }
    FScanMode: TXAIRegionScanMode;               { 6D }
    FUseCollision: Boolean;                      { 6E }
    FUseScanPlayer: Boolean;                     { 6F }
    FUseInitialized: Boolean;                    { 70 }
    FUsePlayableObj: Boolean;                    { 71 }
    FUseVisible: Boolean;                        { 72 }
    procedure dep_00767E64(Value: Single);
    procedure dep_00767E84(Value: Single);
    procedure dep_00767E24(Value: Single);
    procedure dep_00767E44(Value: Single);
    function dep_00766D6C: String;
    procedure dep_00766D80(Value: String);
    procedure dep_00766D18(Value: TXStateMachine);
    function dep_00766D24: TXSpacePartition;
    function dep_00766D38: TXPlayers;
    function dep_00766D4C: TXDateTimeManager;
    procedure dep_00766DC8(Value: TXPlayer);
    procedure dep_00766DF4(Value: String);
    procedure dep_00767DBC(Value: String);
    procedure dep_00767DF0(Value: String);
  published
    property Name: String read FName write FName;
    property Enabled: Boolean read FEnabled write FEnabled;
    property MinX: Single read FMinX write dep_00767E64;
    property MinY: Single read FMinY write dep_00767E84;
    property MaxX: Single read FMaxX write dep_00767E24;
    property MaxY: Single read FMaxY write dep_00767E44;
    property MinXIndex: Integer read FMinXIndex;
    property MinYIndex: Integer read FMinYIndex;
    property MaxXIndex: Integer read FMaxXIndex;
    property MaxYIndex: Integer read FMaxYIndex;
    property ScanObjects: Boolean read FScanObjects write FScanObjects;
    property OnProgress: String read dep_00766D6C write dep_00766D80;
    property StateMachine: TXStateMachine read FStateMachine write dep_00766D18;
    property Interval: Integer read FInterval write FInterval;
    property DeltaTime: Single read FDeltaTime write FDeltaTime;
    property SpacePartition: TXSpacePartition read dep_00766D24;
    property Players: TXPlayers read dep_00766D38;
    property DateTimeManager: TXDateTimeManager read dep_00766D4C;
    property ScanPlayer: TXPlayer read FScanPlayer write dep_00766DC8;
    property ScanPlayerName: String read FScanPlayerName write dep_00766DF4;
    property ScanMode: TXAIRegionScanMode read FScanMode write FScanMode;
    property OnInclude: String read FOnInclude write dep_00767DBC;
    property OnDeclude: String read FOnDeclude write dep_00767DF0;
    property OnNotify: String read FOnNotify write FOnNotify;
    property ExecuteAsFunc: Boolean read FExecuteAsFunc write FExecuteAsFunc;
    property UseCollision: Boolean read FUseCollision write FUseCollision;
    property UseScanPlayer: Boolean read FUseScanPlayer write FUseScanPlayer;
    property UseInitialized: Boolean read FUseInitialized write FUseInitialized;
    property UsePlayableObj: Boolean read FUsePlayableObj write FUsePlayableObj;
    property UseVisible: Boolean read FUseVisible write FUseVisible;
  end;

  { W67-2 type stub (RTTI unit name XAIRegion): PropType of TXAIRegionManager.AIRegions (the collection of the
    regions) }
  TXAIRegions = class(TCollection);

  { Eighty-first route (FREE20): the AI region manager component (published fields only). }
  TXAIRegionManager = class(TOSWUpdateAbleComponent)
  private
    FEnabled: Boolean;                           { 30 }
    FAIRegions: TXAIRegions;                     { 34 }
    FCadencer: TOSWCadencer;                     { 38 }
    FPlayers: TXPlayers;                         { 3C }
    FSpacePartition: TXSpacePartition;           { 40 }
    FCurrentAIRegion: TXAIRegion;                { 44 }
    FCurrentIncludeEv: Boolean;                  { 48 }
    procedure dep_007692DC(Value: TXSpacePartition);
    procedure dep_0076902C(Value: TOSWCadencer);
  published
    property Players: TXPlayers read FPlayers write FPlayers;
    property SpacePartition: TXSpacePartition read FSpacePartition write dep_007692DC;
    property Cadencer: TOSWCadencer read FCadencer write dep_0076902C;
    property Enabled: Boolean read FEnabled write FEnabled;
    property AIRegions: TXAIRegions read FAIRegions;
    property CurrentAIRegion: TXAIRegion read FCurrentAIRegion;
    property CurrentIncludeEv: Boolean read FCurrentIncludeEv;
  end;

implementation

procedure TXAIRegionManager.dep_007692DC(Value: TXSpacePartition); begin end;
procedure TXAIRegionManager.dep_0076902C(Value: TOSWCadencer); begin end;

procedure TXAIRegion.dep_00767E64(Value: Single); begin end;
procedure TXAIRegion.dep_00767E84(Value: Single); begin end;
procedure TXAIRegion.dep_00767E24(Value: Single); begin end;
procedure TXAIRegion.dep_00767E44(Value: Single); begin end;
function TXAIRegion.dep_00766D6C: String; begin end;
procedure TXAIRegion.dep_00766D80(Value: String); begin end;
procedure TXAIRegion.dep_00766D18(Value: TXStateMachine); begin end;
function TXAIRegion.dep_00766D24: TXSpacePartition; begin end;
function TXAIRegion.dep_00766D38: TXPlayers; begin end;
function TXAIRegion.dep_00766D4C: TXDateTimeManager; begin end;
procedure TXAIRegion.dep_00766DC8(Value: TXPlayer); begin end;
procedure TXAIRegion.dep_00766DF4(Value: String); begin end;
procedure TXAIRegion.dep_00767DBC(Value: String); begin end;
procedure TXAIRegion.dep_00767DF0(Value: String); begin end;

end.
