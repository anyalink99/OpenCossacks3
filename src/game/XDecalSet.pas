unit XDecalSet;

interface

uses Classes, SysUtils, OSWGeometry, OSWVectorLists, OSWPersistentClasses, OSWSerializer, debug, XPatternFreqs, XDecal;

type
  TXTransitionDecalSet = class;

  TXDecalInfo = class(TObject) // @size $40
  public
    FName: AnsiString; // @offset $04
    FDecal: TXDecal; // @offset $08
    FStartShift: Single; // @offset $0C
    FEndShift: Single; // @offset $10
    FStartDepth: Single; // @offset $14
    FEndDepth: Single; // @offset $18
    FStartTurnShift: Single; // @offset $1C
    FEndTurnShift: Single; // @offset $20
    FStartTurnDepth: Single; // @offset $24
    FEndTurnDepth: Single; // @offset $28
    FStartAngle: Single; // @offset $2C
    FEndAngle: Single; // @offset $30
    FMaxRandomAngle: Single; // @offset $34
    FSwitch: Boolean; // @offset $38
    FFrequency: Single; // @offset $3C
    function GetSwitchedStartShift(Reverse: Boolean): Single; // @addr $8067E0
    function GetSwitchedEndShift(Reverse: Boolean): Single; // @addr $8067FC
    function GetSwitchedStartDepth(Reverse: Boolean): Single; // @addr $806818
    function GetSwitchedEndDepth(Reverse: Boolean): Single; // @addr $806830
    function GetSwitchedStartTurnShift(Reverse: Boolean): Single; // @addr $806848
    function GetSwitchedEndTurnShift(Reverse: Boolean): Single; // @addr $806864
    function GetSwitchedStartTurnDepth(Reverse: Boolean): Single; // @addr $806880
    function GetSwitchedEndTurnDepth(Reverse: Boolean): Single; // @addr $806898
    function GetSwitchedStartAngle(Reverse: Boolean): Single; // @addr $8068B0
    function GetSwitchedEndAngle(Reverse: Boolean): Single; // @addr $8068C8
    constructor Create; virtual; // @addr $8062B0 @slot $00
    destructor Destroy; reintroduce; virtual; // @addr $806330 @slot $04
    procedure LoadFromStruct(Node: TOSWParserStruct); virtual; // @addr $80635C @slot $08
    procedure SaveToStruct(Node: TOSWParserStruct); virtual; // @addr $8065D8 @slot $0C
  published
    property Name: AnsiString read FName write FName;
    property Decal: TXDecal read FDecal write FDecal;
    property StartShift: Single read FStartShift write FStartShift;
    property EndShift: Single read FEndShift write FEndShift;
    property StartDepth: Single read FStartDepth write FStartDepth;
    property EndDepth: Single read FEndDepth write FEndDepth;
    property StartTurnShift: Single read FStartTurnShift write FStartTurnShift;
    property EndTurnShift: Single read FEndTurnShift write FEndTurnShift;
    property StartTurnDepth: Single read FStartTurnDepth write FStartTurnDepth;
    property EndTurnDepth: Single read FEndTurnDepth write FEndTurnDepth;
    property StartAngle: Single read FStartAngle write FStartAngle;
    property EndAngle: Single read FEndAngle write FEndAngle;
    property MaxRandomAngle: Single read FMaxRandomAngle write FMaxRandomAngle;
    property Switch: Boolean read FSwitch write FSwitch;
    property Frequency: Single read FFrequency write FFrequency;
  end;

  TXDecalInfoList = class(TPersistentObjectList) // @size $1C
  public
    function GetRandomDecalInfo: TXDecalInfo; // @unbound
    function GetDecalInfoByDecalName(Value: AnsiString): TXDecalInfo; // @unbound
    procedure SaveToStruct(Node: TOSWParserStruct); // @unbound
    function GetDecalInfo(Index: Integer): TXDecalInfo; // @addr $806914
    function AddDecalInfo: TXDecalInfo; // @addr $806938
    destructor Destroy; override;// @addr $8068E0
    procedure LoadFromStruct(Node: TOSWParserStruct); // @addr $806958
  end;

  TXDecalSet = class(TObject) // @size $34
  public
    FName: AnsiString; // @offset $04
    FCriticalDist: Single; // @offset $08
    FTurnStep: Single; // @offset $0C
    FMaxTurnStep: Single; // @offset $10
    FScale: Single; // @offset $14
    FCircularAngle: Single; // @offset $18
    FBreakLineDist: Single; // @offset $1C
    FBreakLineShift: Single; // @offset $20
    FStraightDist: Single; // @offset $24
    FMaxConnectAngle: Single; // @offset $28
    FDecalInfos: TXDecalInfoList; // @offset $2C
    FEndDecalInfo: TXDecalInfo; // @offset $30
    destructor Destroy; reintroduce; // @unbound
    procedure SaveToStruct(Node: TOSWParserStruct); // @unbound
    procedure LoadFromStruct(Node: TOSWParserStruct); // @addr $806A38
    constructor Create; // @addr $8069A8
  published
    property Name: AnsiString read FName write FName;
    property CriticalDist: Single read FCriticalDist write FCriticalDist;
    property TurnStep: Single read FTurnStep write FTurnStep;
    property MaxTurnStep: Single read FMaxTurnStep write FMaxTurnStep;
    property Scale: Single read FScale write FScale;
    property CircularAngle: Single read FCircularAngle write FCircularAngle;
    property BreakLineDist: Single read FBreakLineDist write FBreakLineDist;
    property BreakLineShift: Single read FBreakLineShift write FBreakLineShift;
    property StraightDist: Single read FStraightDist write FStraightDist;
    property MaxConnectAngle: Single read FMaxConnectAngle write FMaxConnectAngle;
    property DecalInfos: TXDecalInfoList read FDecalInfos write FDecalInfos;
    property EndDecalInfo: TXDecalInfo read FEndDecalInfo write FEndDecalInfo;
  end;

  TXDecalSetList = class(TPersistentObjectList) // @size $30
  public
    Owner: TObject; // @offset $1C
    FPrevDecalInfo: TXDecalInfo; // @offset $20
    Reverse: Boolean; // @offset $24
    RandomSeed: Int64; // @offset $28
    procedure BuildBreakLinePoints(DecalSet: TXDecalSet; var Points: TAffineVectorList); // @unbound
    function Random(Count: Integer): Integer; overload; // @unbound @identity RandomIndex
    function Random: Single; overload; // @unbound
    procedure SaveToStream(Stream: TStream); // @unbound
    procedure SaveToFile(const FileName: AnsiString); // @unbound
    function GetDecalSet(Index: Integer): TXDecalSet; // @addr $806CFC
    function AddDecalSet: TXDecalSet; // @addr $806D20
    destructor Destroy; override;// @addr $806CC8
    function GetDecalSetByName(Value: AnsiString): TXDecalSet; // @addr $806D40
    procedure LoadFromStream(Stream: TStream); // @addr $806E20
    procedure AfterLoad; // @addr $807060
    procedure LoadFromFile(const FileName: AnsiString); // @addr $806DC0
    procedure FindDecalsByNames; // @addr $806EE4
    constructor Create; override; // @addr $806C74 @slot $0C
  published
    property Project: TObject read Owner write Owner;
    property PrevDecalInfo: TXDecalInfo read FPrevDecalInfo write FPrevDecalInfo;
    property NeedRotate: Boolean read Reverse write Reverse;
    property RandKey: Int64 read RandomSeed write RandomSeed;
  end;

  TXRiverDecalInfo = class(TXDecalInfo) // @size $40
  public
    constructor Create; override; // @addr $807068 @slot $00
    destructor Destroy; override; // @addr $8070A0 @slot $04
    procedure LoadFromStruct(Node: TOSWParserStruct); override; // @addr $8070C8 @slot $08
    procedure SaveToStruct(Node: TOSWParserStruct); override; // @addr $8070D0 @slot $0C
  end;

  TXRiverDecalInfoList = class(TXDecalInfoList) // @size $1C
  public
    function GetRandomRiverDecalInfo: TXRiverDecalInfo; // @unbound
    function GetMostFrequentDecalInfo: TXRiverDecalInfo; // @unbound
    procedure SaveToStruct(Node: TOSWParserStruct); // @unbound
    function GetRiverDecalInfo(Index: Integer): TXRiverDecalInfo; // @addr $80713C
    function AddRiverDecalInfo: TXRiverDecalInfo; // @addr $807160
    destructor Destroy; override;// @addr $807110
    procedure LoadFromStruct(Node: TOSWParserStruct); // @addr $807180
    constructor Create; override; // @addr $8070D8 @slot $0C
  end;

  TXRiverDecalSubset = class(TObject) // @size $3C
  public
    FName: AnsiString; // @offset $04
    FCriticalDist: Single; // @offset $08
    FTurnStep: Single; // @offset $0C
    FMaxTurnStep: Single; // @offset $10
    FScale: Single; // @offset $14
    FCircularAngle: Single; // @offset $18
    FMergePointsDistance: Single; // @offset $1C
    FRiverColor: Integer; // @offset $20
    DecalInfos: TXRiverDecalInfoList; // @offset $24
    FStartRiverColor: Integer; // @offset $28
    FStartDecalList: TXRiverDecalInfoList; // @offset $2C
    FDeltaRiverColor: Integer; // @offset $30
    FDeltaDecalList: TXRiverDecalInfoList; // @offset $34
    Bridges: TXBridgePatternFreqs; // @offset $38
    destructor Destroy; reintroduce; // @unbound
    procedure SaveToStruct(Node: TOSWParserStruct); // @unbound
    procedure LoadFromStruct(Node: TOSWParserStruct); // @addr $807280
    constructor Create; // @addr $8071D0
  published
    property Name: AnsiString read FName write FName;
    property CriticalDist: Single read FCriticalDist write FCriticalDist;
    property TurnStep: Single read FTurnStep write FTurnStep;
    property MaxTurnStep: Single read FMaxTurnStep write FMaxTurnStep;
    property Scale: Single read FScale write FScale;
    property CircularAngle: Single read FCircularAngle write FCircularAngle;
    property MergePointsDistance: Single read FMergePointsDistance write FMergePointsDistance;
    property RiverColor: Integer read FRiverColor write FRiverColor;
    property RiverDecalInfos: TXRiverDecalInfoList read DecalInfos write DecalInfos;
    property StartRiverColor: Integer read FStartRiverColor write FStartRiverColor;
    property StartDecalList: TXRiverDecalInfoList read FStartDecalList write FStartDecalList;
    property DeltaRiverColor: Integer read FDeltaRiverColor write FDeltaRiverColor;
    property DeltaDecalList: TXRiverDecalInfoList read FDeltaDecalList write FDeltaDecalList;
    property BridgeList: TXBridgePatternFreqs read Bridges write Bridges;
  end;

  TXRiverDecalSet = class(TPersistentObjectList) // @size $24
  public
    FName: AnsiString; // @offset $1C
    Transitions: TXTransitionDecalSet; // @offset $20
    function GetSubsetIndexByRiverColor(Color: Integer): Integer; // @unbound
    procedure SaveToStruct(Node: TOSWParserStruct); // @unbound
    function GetRiverDecalSubsetByRiverColor(Color: Integer): TXRiverDecalSubset; // @unbound
    function GetRiverDecalSubset(Index: Integer): TXRiverDecalSubset; // @addr $807730
    function AddRiverDecalSubset: TXRiverDecalSubset; // @addr $807754
    destructor Destroy; override;// @addr $8076FC
    procedure LoadFromStruct(Node: TOSWParserStruct); // @addr $807774
    constructor Create; override; // @addr $8076B0 @slot $0C
  published
    property Name: AnsiString read FName write FName;
    property TransitionDecals: TXTransitionDecalSet read Transitions write Transitions;
  end;

  TXRiverDecalSetList = class(TPersistentObjectList) // @size $20
  public
    Owner: TObject; // @offset $1C
    function IsStartRiverDecalInfo(Info: TXRiverDecalInfo): Boolean; // @unbound
    function GetRiverDecalInfoByName(Value: AnsiString): TXRiverDecalInfo; // @unbound
    procedure SaveToStream(Stream: TStream); // @unbound
    procedure SaveToFile(const FileName: AnsiString); // @unbound
    function GetRiverDecalSetByName(Value: AnsiString): TXRiverDecalSet; // @unbound
    procedure LoadFromStruct(Node: TOSWParserStruct); // @unbound
    procedure SaveToStruct(Node: TOSWParserStruct); // @unbound
    function GetRiverDecalSet(Index: Integer): TXRiverDecalSet; // @addr $80793C
    function AddRiverDecalSet: TXRiverDecalSet; // @addr $807960
    destructor Destroy; override;// @addr $807910
    procedure LoadFromStream(Stream: TStream); // @addr $8079E0
    procedure AfterLoad; // @addr $807AA8
    procedure LoadFromFile(const FileName: AnsiString); // @addr $807980
    constructor Create; override; // @addr $8078D4 @slot $0C
  published
    property Project: TObject read Owner write Owner;
  end;

  TXTransitionDecalInfo = class(TXRiverDecalInfo) // @size $4C
  public
    FScale: Single; // @offset $40
    FStartRiverColor: Integer; // @offset $44
    FEndRiverColor: Integer; // @offset $48
    procedure SaveToStruct(Node: TOSWParserStruct); reintroduce; // @unbound
    procedure LoadFromStruct(Node: TOSWParserStruct); reintroduce; // @addr $807DE4
    constructor Create; override; // @addr $807D74 @slot $00
    destructor Destroy; override; // @addr $807DBC @slot $04
  published
    property Scale: Single read FScale write FScale;
    property StartRiverColor: Integer read FStartRiverColor write FStartRiverColor;
    property EndRiverColor: Integer read FEndRiverColor write FEndRiverColor;
  end;

  TXTransitionDecalSet = class(TPersistentObjectList) // @size $1C
  public
    procedure LoadFromStruct(Node: TOSWParserStruct); // @unbound
    procedure SaveToStruct(Node: TOSWParserStruct); // @unbound
    function GetTransitionDecalInfo(Index: Integer): TXTransitionDecalInfo; // @addr $808114
    function AddTransitionDecalInfo: TXTransitionDecalInfo; // @addr $808138
    destructor Destroy; override;// @addr $8080E8
  end;

type
  TXRiverDecalManager = class(TObject) // @size $0C
  public
    FProject: TObject; // @offset $04
    FRiverDecalSetList: TXRiverDecalSetList; // @offset $08
    procedure AfterLoad; // @unbound
    procedure SaveToStream(Stream: TStream); // @unbound
    procedure LoadFromStream(Stream: TStream); // @unbound
    procedure SaveToFile(const FileName: AnsiString); // @unbound
    procedure LoadFromFile(const FileName: AnsiString); // @unbound
    procedure SetProject(Value: TObject); // @unbound
    destructor Destroy; reintroduce; // @unbound
    constructor Create; // @unbound
  published
    property Project: TObject read FProject write SetProject;
    property RiverDecalSetList: TXRiverDecalSetList read FRiverDecalSetList write FRiverDecalSetList;
  end;

  TXDecalSetManager = class(TObject) // @size $40
  public
    FProject: TObject; // @offset $04
    FPreviousDecalInfo: TXDecalInfo; // @offset $08
    FReverse: Boolean; // @offset $0C
    FDecalList: TPersistentObjectList; // @offset $10
    FDecalInfoList: TPersistentObjectList; // @offset $14
    FRiverDecalInfoList: TPersistentObjectList; // @offset $18
    FSwitchedList: TIntegerList; // @offset $1C
    FDecalSetList: TXDecalSetList; // @offset $20
    FRiverDecalSetList: TXRiverDecalSetList; // @offset $24
    GlobalMapGenerator: TObject; // @offset $28
    FVariantLocked: Boolean; // @offset $2C
    FBridgeInfo: TObject; // @offset $30
    FRandomSeed: Int64; // @offset $38
    procedure BuildRiverConnections(Name: AnsiString; Points: TAffineVectorList; EndDecal: TXDecal;
      EndInfo: TXRiverDecalInfo; FirstIsStart, FirstIsDelta, LastIsStart, LastIsDelta, Switched, ModifyPatternMap: Boolean); // @unbound
    function GetRandomRiverDecalInfo(Decals: TXRiverDecalInfoList): TXRiverDecalInfo; // @unbound
    function GetRandomDecalInfo(DecalSet: TXDecalSet; Exponent: Single): TXDecalInfo; overload; // @unbound @identity GetRandomDecalInfoWeighted
    constructor Create; // @addr $808158
    procedure SetProject(Value: TObject); // @addr $808264
    function BuildConnectionsAndBridges(Name: AnsiString; Points: TAffineVectorList; EndDecal: TXDecal;
      EndInfo: TXDecalInfo; InitialDirection: TAffineVector; Reverse, ModifyPatternMap: Boolean;
      StraightRoadDistance: Single; AllowBridge: Boolean): Boolean; // @unbound
    procedure BuildConnections(Name: AnsiString; Points: TAffineVectorList; EndDecal: TXDecal;
      EndInfo: TXDecalInfo; Reverse, ModifyPatternMap: Boolean); // @addr $808580
    destructor Destroy; override; // @addr $80820C
    function Random: Single; overload; // @addr $809634
    function Random(Count: Integer): Integer; overload; // @addr $8096DC @identity RandomIndex
    function GetRandomDecalInfo(DecalSet: TXDecalSet): TXDecalInfo; overload; // @addr $80827C
    procedure BuildBreakLinePoints(DecalSet: TXDecalSet; var Points: TAffineVectorList); // @addr $808370
  published
    property Project: TObject read FProject write SetProject;
    property PrevDecalInfo: TXDecalInfo read FPreviousDecalInfo write FPreviousDecalInfo;
    property NeedRotate: Boolean read FReverse write FReverse;
    property DecalList: TPersistentObjectList read FDecalList write FDecalList;
    property DecalInfoList: TPersistentObjectList read FDecalInfoList write FDecalInfoList;
    property RiverDecalInfoList: TPersistentObjectList read FRiverDecalInfoList write FRiverDecalInfoList;
    property SwitchedList: TIntegerList read FSwitchedList write FSwitchedList;
    property DecalSetList: TXDecalSetList read FDecalSetList write FDecalSetList;
    property RiverDecalSetList: TXRiverDecalSetList read FRiverDecalSetList write FRiverDecalSetList;
    property GlobalMapGen: TObject read GlobalMapGenerator write GlobalMapGenerator;
    property BridgeAdded: Boolean read FVariantLocked write FVariantLocked;
    property BridgeInfo: TObject read FBridgeInfo write FBridgeInfo;
    property RandKey: Int64 read FRandomSeed write FRandomSeed;
  end;

implementation

uses XProject, XGlobalMap, XMath, OSWApplicationFileIO;

function SafeArcSinRatio(Numerator, Denominator: Single): Single;
var
  Ratio: Single;
begin
  if Abs(Denominator) <= XMath.Epsilon then
  begin
    if Numerator >= 0 then Result := Pi * 0.5
    else Result := -Pi * 0.5;
    Exit;
  end;
  Ratio := Numerator / Denominator;
  if Ratio >= 1.0 then Result := Pi * 0.5
  else if Ratio <= -1.0 then Result := -Pi * 0.5
  else Result := ArcSin(Ratio);
end;

{ @routine $8062B0 TXDecalInfo_Create }
constructor TXDecalInfo.Create;
begin
  inherited Create;
  Name := '';
  Decal := nil;
  StartShift := 0;
  EndShift := 0;
  StartDepth := 0;
  EndDepth := 0;
  StartTurnShift := 0;
  EndTurnShift := 0;
  StartTurnDepth := 0;
  EndTurnDepth := 0;
  StartAngle := 0;
  EndAngle := 0;
  MaxRandomAngle := 0;
  Switch := False;
end;
{ @end $8062B0 }

{ @routine $806330 TXDecalInfo_Destroy }
destructor TXDecalInfo.Destroy;
begin
  Decal := nil;
  inherited Destroy;
end;
{ @end $806330 }

{ @routine $80635C TXDecalInfo_LoadFromStruct }
procedure TXDecalInfo.LoadFromStruct(Node: TOSWParserStruct);
begin
  if Assigned(Node) then
  begin
    Name := Node.ReadAsString('Name', Name);
    StartShift := Node.ReadAsSingle('StartShift', StartShift);
    EndShift := Node.ReadAsSingle('EndShift', EndShift);
    StartDepth := Node.ReadAsSingle('StartDepth', StartDepth);
    EndDepth := Node.ReadAsSingle('EndDepth', EndDepth);
    StartTurnShift := Node.ReadAsSingle('StartTurnShift', StartTurnShift);
    EndTurnShift := Node.ReadAsSingle('EndTurnShift', EndTurnShift);
    StartTurnDepth := Node.ReadAsSingle('StartTurnDepth', StartTurnDepth);
    EndTurnDepth := Node.ReadAsSingle('EndTurnDepth', EndTurnDepth);
    StartAngle := Node.ReadAsSingle('StartAngle', StartAngle);
    EndAngle := Node.ReadAsSingle('EndAngle', EndAngle);
    MaxRandomAngle := Node.ReadAsSingle('MaxRandomAngle', MaxRandomAngle);
    Switch := Node.ReadAsBoolean('Switch', Switch);
    Frequency := Node.ReadAsSingle('Frequency', Frequency);
  end;
end;
{ @end $80635C }

{ @routine $8065D8 TXDecalInfo_SaveToStruct }
procedure TXDecalInfo.SaveToStruct(Node: TOSWParserStruct);
begin
  if not Assigned(Node) then Exit;
  Node.WriteAsString('Name', Name);
  Node.WriteAsSingle('StartShift', StartShift);
  Node.WriteAsSingle('EndShift', EndShift);
  Node.WriteAsSingle('StartDepth', StartDepth);
  Node.WriteAsSingle('EndDepth', EndDepth);
  Node.WriteAsSingle('StartTurnShift', StartTurnShift);
  Node.WriteAsSingle('EndTurnShift', EndTurnShift);
  Node.WriteAsSingle('StartTurnDepth', StartTurnDepth);
  Node.WriteAsSingle('EndTurnDepth', EndTurnDepth);
  Node.WriteAsSingle('StartAngle', StartAngle);
  Node.WriteAsSingle('EndAngle', EndAngle);
  Node.WriteAsSingle('MaxRandomAngle', MaxRandomAngle);
  Node.WriteAsBoolean('Switch', Switch);
  Node.WriteAsSingle('Frequency', Frequency);
end;
{ @end $8065D8 }

{ @routine $8067E0 TXDecalInfo_GetSwitchedStartShift }
function TXDecalInfo.GetSwitchedStartShift(Reverse: Boolean): Single;
begin
  if not Reverse then Result := StartShift
  else Result := -EndShift;
end;
{ @end $8067E0 }

{ @routine $8067FC TXDecalInfo_GetSwitchedEndShift }
function TXDecalInfo.GetSwitchedEndShift(Reverse: Boolean): Single;
begin
  if not Reverse then Result := EndShift
  else Result := -StartShift;
end;
{ @end $8067FC }

{ @routine $806818 TXDecalInfo_GetSwitchedStartDepth }
function TXDecalInfo.GetSwitchedStartDepth(Reverse: Boolean): Single;
begin
  if not Reverse then Result := StartDepth
  else Result := EndDepth;
end;
{ @end $806818 }

{ @routine $806830 TXDecalInfo_GetSwitchedEndDepth }
function TXDecalInfo.GetSwitchedEndDepth(Reverse: Boolean): Single;
begin
  if not Reverse then Result := EndDepth
  else Result := StartDepth;
end;
{ @end $806830 }

{ @routine $806848 TXDecalInfo_GetSwitchedStartTurnShift }
function TXDecalInfo.GetSwitchedStartTurnShift(Reverse: Boolean): Single;
begin
  if not Reverse then Result := StartTurnShift
  else Result := -EndTurnShift;
end;
{ @end $806848 }

{ @routine $806864 TXDecalInfo_GetSwitchedEndTurnShift }
function TXDecalInfo.GetSwitchedEndTurnShift(Reverse: Boolean): Single;
begin
  if not Reverse then Result := EndTurnShift
  else Result := -StartTurnShift;
end;
{ @end $806864 }

{ @routine $806880 TXDecalInfo_GetSwitchedStartTurnDepth }
function TXDecalInfo.GetSwitchedStartTurnDepth(Reverse: Boolean): Single;
begin
  if not Reverse then Result := StartTurnDepth
  else Result := EndTurnDepth;
end;
{ @end $806880 }

{ @routine $806898 TXDecalInfo_GetSwitchedEndTurnDepth }
function TXDecalInfo.GetSwitchedEndTurnDepth(Reverse: Boolean): Single;
begin
  if not Reverse then Result := EndTurnDepth
  else Result := StartTurnDepth;
end;
{ @end $806898 }

{ @routine $8068B0 TXDecalInfo_GetSwitchedStartAngle }
function TXDecalInfo.GetSwitchedStartAngle(Reverse: Boolean): Single;
begin
  if not Reverse then Result := StartAngle
  else Result := EndAngle;
end;
{ @end $8068B0 }

{ @routine $8068C8 TXDecalInfo_GetSwitchedEndAngle }
function TXDecalInfo.GetSwitchedEndAngle(Reverse: Boolean): Single;
begin
  if not Reverse then Result := EndAngle
  else Result := StartAngle;
end;
{ @end $8068C8 }

{ @routine $8068E0 TXDecalInfoList_Destroy }
destructor TXDecalInfoList.Destroy;
begin
  Clean;
  Clear;
  inherited Destroy;
end;
{ @end $8068E0 }

{ @routine $806914 TXDecalInfoList_GetDecalInfo }
function TXDecalInfoList.GetDecalInfo(Index: Integer): TXDecalInfo;
begin
  if (Index > -1) and (Index < Count) then Result := TXDecalInfo(Items[Index])
  else Result := nil;
end;
{ @end $806914 }

{ @routine $806938 TXDecalInfoList_AddDecalInfo }
function TXDecalInfoList.AddDecalInfo: TXDecalInfo;
begin
  Result := TXDecalInfo.Create;
  Add(Result);
end;
{ @end $806938 }

function TXDecalInfoList.GetDecalInfoByDecalName(Value: AnsiString): TXDecalInfo;
var
  I: Integer;
begin
  for I := 0 to Count - 1 do
    if SameText(GetDecalInfo(I).Decal.Name, Value) then
    begin
      Result := GetDecalInfo(I);
      Exit;
    end;
  Result := nil;
end;

function TXDecalInfoList.GetRandomDecalInfo: TXDecalInfo;
var
  I: Integer;
  Pick, Weight: Single;
begin
  Weight := 0;
  Result := nil;
  for I := 0 to Count - 1 do
    Weight := Weight + GetDecalInfo(I).Frequency;
  if Weight = 0 then Result := GetDecalInfo(Random(Count))
  else
  begin
    Pick := Random * Weight;
    Weight := 0;
    for I := 0 to Count - 1 do
    begin
      Weight := Weight + GetDecalInfo(I).Frequency;
      if Weight >= Pick then
      begin
        Result := GetDecalInfo(I);
        Break;
      end;
    end;
  end;
  if (Result = nil) or (Result.Decal = nil) then
  begin
    Result := nil;
    for I := 0 to Count - 1 do
      if GetDecalInfo(I).Decal <> nil then
      begin
        Result := GetDecalInfo(I);
        Break;
      end;
  end;
end;

{ @routine $806958 TXDecalInfoList_LoadFromStruct }
procedure TXDecalInfoList.LoadFromStruct(Node: TOSWParserStruct);
var
  Item: TXDecalInfo;
  I: Integer;
begin
  if Node = nil then Exit;
  Clean;
  for I := 0 to Node.GetCount - 1 do
  begin
    Item := AddDecalInfo;
    Item.LoadFromStruct(Node.GetChildByIndex(I));
  end;
end;
{ @end $806958 }

procedure TXDecalInfoList.SaveToStruct(Node: TOSWParserStruct);
var
  I: Integer;
  Child: TOSWParserStruct;
begin
  if Node <> nil then
    for I := 0 to Count - 1 do
    begin
      Child := Node.AddChild('*');
      GetDecalInfo(I).SaveToStruct(Child);
    end;
end;

{ @routine $8069A8 TXDecalSet_Create }
constructor TXDecalSet.Create;
begin
  inherited Create;
  Name := '';
  CriticalDist := 0;
  TurnStep := 0;
  MaxTurnStep := 0;
  Scale := 1;
  CircularAngle := 180;
  BreakLineDist := 3.4e38;
  BreakLineShift := 0;
  StraightDist := 0;
  MaxConnectAngle := 0;
  DecalInfos := TXDecalInfoList.Create;
  EndDecalInfo := TXDecalInfo.Create;
end;
{ @end $8069A8 }

destructor TXDecalSet.Destroy;
begin
  DecalInfos.Destroy;
  EndDecalInfo.Destroy;
  inherited Destroy;
end;

{ @routine $806A38 TXDecalSet_LoadFromStruct }
procedure TXDecalSet.LoadFromStruct(Node: TOSWParserStruct);
begin
  if Assigned(Node) then
  begin
    Name := Node.ReadAsString('Name', Name);
    CriticalDist := Node.ReadAsSingle('CriticalDist', CriticalDist);
    TurnStep := Node.ReadAsSingle('TurnStep', TurnStep);
    MaxTurnStep := Node.ReadAsSingle('MaxTurnStep', MaxTurnStep);
    Scale := Node.ReadAsSingle('Scale', Scale);
    CircularAngle := Node.ReadAsSingle('CircularAngle', CircularAngle);
    BreakLineDist := Node.ReadAsSingle('BreakLineDist', BreakLineDist);
    BreakLineShift := Node.ReadAsSingle('BreakLineShift', BreakLineShift);
    StraightDist := Node.ReadAsSingle('StraightDist', StraightDist);
    MaxConnectAngle := Node.ReadAsSingle('MaxConnectAngle', MaxConnectAngle);
    DecalInfos.LoadFromStruct(Node.GetChild('DecalInfos'));
    EndDecalInfo.LoadFromStruct(Node.GetChild('EndDecalInfo'));
  end;
end;
{ @end $806A38 }

procedure TXDecalSet.SaveToStruct(Node: TOSWParserStruct);
begin
  if Node = nil then Exit;
  Node.WriteAsString('Name', Name);
  Node.WriteAsSingle('CriticalDist', CriticalDist);
  Node.WriteAsSingle('TurnStep', TurnStep);
  Node.WriteAsSingle('MaxTurnStep', MaxTurnStep);
  Node.WriteAsSingle('Scale', Scale);
  Node.WriteAsSingle('CircularAngle', CircularAngle);
  Node.WriteAsSingle('BreakLineDist', BreakLineDist);
  Node.WriteAsSingle('BreakLineShift', BreakLineShift);
  Node.WriteAsSingle('StraightDist', StraightDist);
  Node.WriteAsSingle('MaxConnectAngle', MaxConnectAngle);
  DecalInfos.SaveToStruct(Node.AddChild('DecalInfos'));
  EndDecalInfo.SaveToStruct(Node.AddChild('EndDecalInfo'));
end;

{ @routine $806C74 TXDecalSetList_Create }
constructor TXDecalSetList.Create;
begin
  inherited Create;
  Owner := nil;
  FPrevDecalInfo := nil;
  Reverse := False;
  RandomSeed := System.Random(High(Integer));
end;
{ @end $806C74 }

{ @routine $806CC8 TXDecalSetList_Destroy }
destructor TXDecalSetList.Destroy;
begin
  Clean;
  Clear;
  inherited Destroy;
end;
{ @end $806CC8 }

{ @routine $806CFC TXDecalSetList_GetDecalSet }
function TXDecalSetList.GetDecalSet(Index: Integer): TXDecalSet;
begin
  if (Index > -1) and (Index < Count) then Result := TXDecalSet(Items[Index])
  else Result := nil;
end;
{ @end $806CFC }

{ @routine $806D20 TXDecalSetList_AddDecalSet }
function TXDecalSetList.AddDecalSet: TXDecalSet;
begin
  Result := TXDecalSet.Create;
  Add(Result);
end;
{ @end $806D20 }

{ @routine $806D40 TXDecalSetList_GetDecalSetByName }
function TXDecalSetList.GetDecalSetByName(Value: AnsiString): TXDecalSet;
var I: Integer;
begin
  for I := 0 to Count - 1 do
    if SameText(GetDecalSet(I).Name, Value) then
    begin
      Result := GetDecalSet(I);
      Exit;
    end;
  Result := nil;
end;
{ @end $806D40 }

{ @routine $806DC0 TXDecalSetList_LoadFromFile }
procedure TXDecalSetList.LoadFromFile(const FileName: AnsiString);
var Stream: TStream;
begin
  if FileStreamExists(FileName) then
  begin
    Stream := nil;
    try
      Stream := CreateFileStream(FileName, fmOpenRead or fmShareDenyWrite, False);
      LoadFromStream(Stream);
    finally
      Stream.Free;
    end;
  end;
end;
{ @end $806DC0 }

{ @routine $806E20 TXDecalSetList_LoadFromStream }
procedure TXDecalSetList.LoadFromStream(Stream: TStream);
var
  Item: TXDecalSet;
  Parser: TOSWParserEx;
  Node: TOSWParserStruct;
  I: Integer;
begin
  if Stream = nil then Exit;
  Parser := TOSWParserEx.Create;
  Parser.LoadFromStream(Stream);
  Node := Parser.GetSection(0);
  if Node = nil then
  begin
    Parser.Free;
    Exit;
  end;
  Clean;
  Node := Node.GetChild('DecalSetList');
  if Node <> nil then
    for I := 0 to Node.GetCount - 1 do
    begin
      Item := AddDecalSet;
      Item.LoadFromStruct(Node.GetChildByIndex(I));
    end;
  Parser.Free;
  AfterLoad;
end;
{ @end $806E20 }

procedure TXDecalSetList.SaveToFile(const FileName: AnsiString);
var
  Stream: TStream;
begin
  Stream := CreateFileStream(FileName, fmCreate, False);
  try
    SaveToStream(Stream);
  finally
    Stream.Free;
  end;
end;

procedure TXDecalSetList.SaveToStream(Stream: TStream);
var
  Parser: TOSWParserEx;
  Node: TOSWParserStruct;
  I: Integer;
  Child: TOSWParserStruct;
begin
  if Stream = nil then Exit;
  Parser := TOSWParserEx.Create;
  Node := Parser.AddSection(nil, '', '', '').AddChild('DecalSetList');
  for I := 0 to Count - 1 do
  begin
    Child := Node.AddChild('*');
    GetDecalSet(I).SaveToStruct(Child);
  end;
  { The shipped writer frees this tree without writing it to Stream. }
  Parser.Free;
end;

{ @routine $806EE4 TXDecalSetList_FindDecalsByNames }
procedure TXDecalSetList.FindDecalsByNames;
var I, J: Integer;
begin
  for I := 0 to Count - 1 do
    for J := 0 to GetDecalSet(I).DecalInfos.Count - 1 do
      with GetDecalSet(I) do
      begin
        DecalInfos.GetDecalInfo(J).Decal := TXProject(Owner).Resources.Decals.GetDecal(DecalInfos.GetDecalInfo(J).Name);
        if DecalInfos.GetDecalInfo(J).Decal = nil then
          Log('Decal ' + DecalInfos.GetDecalInfo(J).Name + ' doesn''t exist!');
        EndDecalInfo.Decal := TXProject(Owner).Resources.Decals.GetDecal(EndDecalInfo.Name);
        if EndDecalInfo.Decal = nil then
          Log('Decal ' + EndDecalInfo.Name + ' doesn''t exist!');
      end;
end;
{ @end $806EE4 }

procedure TXDecalSetList.BuildBreakLinePoints(DecalSet: TXDecalSet; var Points: TAffineVectorList);
var
  Point, Previous, Across, Along, Start, Finish: TAffineVector;
  I, J, Count: Integer;
  Distance, Step, Offset, FromEnd, FromStart, Jitter: Single;
begin
  if DecalSet <> nil then
    if Points.Count >= 2 then
      for I := Points.Count - 1 downto 1 do
      begin
        Start := Points[I - 1];
        Finish := Points[I];
        Along := VectorNormalize(VectorSubtract(Start, Finish));
        Across := VectorRotateAroundY(Along, Pi / 2);
        Distance := OSWGeometry.VectorDistance(Start, Finish);
        Count := OSWGeometry.Floor(Distance / (DecalSet.Scale * DecalSet.BreakLineDist));
        Step := Distance / (Count + 1);
        Previous := Finish;
        for J := 0 to Count - 1 do
        begin
          Point := VectorAdd(Previous, VectorScale(Along, Step));
          FromEnd := (J + 1) * Step;
          FromStart := Distance - FromEnd;
          if (FromEnd > DecalSet.StraightDist) and (FromStart > DecalSet.StraightDist) then
            Jitter := DecalSet.BreakLineShift
          else
            Jitter := MinFloat(FromEnd, FromStart) / DecalSet.StraightDist * DecalSet.BreakLineShift;
          Offset := (Random - 0.5) * (Jitter * DecalSet.Scale);
          Previous := Point;
          Point := VectorAdd(Point, VectorScale(Across, Offset));
          Points.Insert(I, Point);
        end;
      end;
end;

{ @routine $807060 TXDecalSetList_AfterLoad }
procedure TXDecalSetList.AfterLoad;
begin
  FindDecalsByNames;
end;
{ @end $807060 }

function TXDecalSetList.Random: Single;
begin
  if Owner <> nil then
  begin
    TXProject(Owner).GlobalMapGen.Seed := (64525 * TXProject(Owner).GlobalMapGen.Seed + 1013904223) mod 4294967296;
    Result := TXProject(Owner).GlobalMapGen.Seed / 4294967296;
  end
  else
  begin
    RandomSeed := (64525 * RandomSeed + 1013904223) mod 4294967296;
    Result := RandomSeed / 4294967296;
  end;
end;

function TXDecalSetList.Random(Count: Integer): Integer; // @identity RandomIndex
begin
  Result := OSWGeometry.Trunc(Random * Count);
end;

{ @routine $807068 TXRiverDecalInfo_Create }
constructor TXRiverDecalInfo.Create;
begin
  inherited Create;
end;
{ @end $807068 }

{ @routine $8070A0 TXRiverDecalInfo_Destroy }
destructor TXRiverDecalInfo.Destroy;
begin
  inherited Destroy;
end;
{ @end $8070A0 }

{ @routine $8070C8 TXRiverDecalInfo_LoadFromStruct }
procedure TXRiverDecalInfo.LoadFromStruct(Node: TOSWParserStruct);
begin
  inherited LoadFromStruct(Node);
end;
{ @end $8070C8 }

{ @routine $8070D0 TXRiverDecalInfo_SaveToStruct }
procedure TXRiverDecalInfo.SaveToStruct(Node: TOSWParserStruct);
begin
  inherited SaveToStruct(Node);
end;
{ @end $8070D0 }

{ @routine $8070D8 TXRiverDecalInfoList_Create }
constructor TXRiverDecalInfoList.Create;
begin
  inherited Create;
end;
{ @end $8070D8 }

{ @routine $807110 TXRiverDecalInfoList_Destroy }
destructor TXRiverDecalInfoList.Destroy;
begin
  Clean;
  inherited Destroy;
end;
{ @end $807110 }

{ @routine $80713C TXRiverDecalInfoList_GetRiverDecalInfo }
function TXRiverDecalInfoList.GetRiverDecalInfo(Index: Integer): TXRiverDecalInfo;
begin
  if (Index > -1) and (Index < Count) then Result := TXRiverDecalInfo(inherited GetDecalInfo(Index))
  else Result := nil;
end;
{ @end $80713C }

{ @routine $807160 TXRiverDecalInfoList_AddRiverDecalInfo }
function TXRiverDecalInfoList.AddRiverDecalInfo: TXRiverDecalInfo;
begin
  Result := TXRiverDecalInfo.Create;
  Add(Result);
end;
{ @end $807160 }

function TXRiverDecalInfoList.GetRandomRiverDecalInfo: TXRiverDecalInfo;
var
  I: Integer;
  Pick, Weight: Single;
begin
  Weight := 0;
  Result := nil;
  for I := 0 to Count - 1 do
    Weight := Weight + GetRiverDecalInfo(I).Frequency;
  if Weight = 0 then Result := GetRiverDecalInfo(Random(Count))
  else
  begin
    Pick := Random * Weight;
    Weight := 0;
    for I := 0 to Count - 1 do
    begin
      Weight := Weight + GetRiverDecalInfo(I).Frequency;
      if Weight >= Pick then
      begin
        Result := GetRiverDecalInfo(I);
        Break;
      end;
    end;
  end;
  if (Result = nil) or (Result.Decal = nil) then
  begin
    Result := nil;
    for I := 0 to Count - 1 do
      if GetRiverDecalInfo(I).Decal <> nil then
      begin
        Result := GetRiverDecalInfo(I);
        Break;
      end;
  end;
end;

function TXRiverDecalInfoList.GetMostFrequentDecalInfo: TXRiverDecalInfo;
var
  Frequency: Single;
  I: Integer;
begin
  Frequency := -3.4e38;
  Result := nil;
  for I := 0 to Count - 1 do
    if GetRiverDecalInfo(I).Frequency > Frequency then
    begin
      Frequency := GetRiverDecalInfo(I).Frequency;
      Result := GetRiverDecalInfo(I);
    end;
end;

{ @routine $807180 TXRiverDecalInfoList_LoadFromStruct }
procedure TXRiverDecalInfoList.LoadFromStruct(Node: TOSWParserStruct);
var
  Item: TXRiverDecalInfo;
  I: Integer;
begin
  if Node = nil then Exit;
  Clean;
  for I := 0 to Node.GetCount - 1 do
  begin
    Item := AddRiverDecalInfo;
    Item.LoadFromStruct(Node.GetChildByIndex(I));
  end;
end;
{ @end $807180 }

procedure TXRiverDecalInfoList.SaveToStruct(Node: TOSWParserStruct);
var
  I: Integer;
  Child: TOSWParserStruct;
begin
  if Node <> nil then
    for I := 0 to Count - 1 do
    begin
      Child := Node.AddChild('*');
      GetRiverDecalInfo(I).SaveToStruct(Child);
    end;
end;

{ @routine $8071D0 TXRiverDecalSubset_Create }
constructor TXRiverDecalSubset.Create;
begin
  inherited Create;
  Name := '';
  CriticalDist := 0;
  TurnStep := 0;
  MaxTurnStep := 0;
  Scale := 1;
  CircularAngle := 180;
  MergePointsDistance := 0;
  RiverColor := -1;
  DecalInfos := TXRiverDecalInfoList.Create;
  StartRiverColor := -1;
  StartDecalList := TXRiverDecalInfoList.Create;
  DeltaRiverColor := -1;
  DeltaDecalList := TXRiverDecalInfoList.Create;
  Bridges := TXBridgePatternFreqs.Create;
end;
{ @end $8071D0 }

destructor TXRiverDecalSubset.Destroy;
begin
  Bridges.Free;
  DeltaDecalList.Free;
  StartDecalList.Free;
  DecalInfos.Free;
  inherited Destroy;
end;

{ @routine $807280 TXRiverDecalSubset_LoadFromStruct }
procedure TXRiverDecalSubset.LoadFromStruct(Node: TOSWParserStruct);
var
  Red, Green, Blue: Integer;
  Child: TOSWParserStruct;
begin
  if Assigned(Node) then
  begin
    Name := Node.ReadAsString('Name', Name);
    CriticalDist := Node.ReadAsSingle('CriticalDist', CriticalDist);
    TurnStep := Node.ReadAsSingle('TurnStep', TurnStep);
    MaxTurnStep := Node.ReadAsSingle('MaxTurnStep', MaxTurnStep);
    Scale := Node.ReadAsSingle('Scale', Scale);
    CircularAngle := Node.ReadAsSingle('CircularAngle', CircularAngle);
    MergePointsDistance := Node.ReadAsSingle('MergePointsDistance', MergePointsDistance);
    Red := Node.ReadAsInteger('RiverColor.Red', 0);
    Green := Node.ReadAsInteger('RiverColor.Green', 0);
    Blue := Node.ReadAsInteger('RiverColor.Blue', 0);
    RiverColor := Red + (Green shl 8) + (Blue shl 16);
    Child := Node.GetChild('DecalInfos');
    DecalInfos.LoadFromStruct(Child);
    if Node.GetChild('StartRiverColor') <> nil then
    begin
      Red := Node.ReadAsInteger('StartRiverColor.Red', 0);
      Green := Node.ReadAsInteger('StartRiverColor.Green', 0);
      Blue := Node.ReadAsInteger('StartRiverColor.Blue', 0);
      StartRiverColor := Red + (Green shl 8) + (Blue shl 16);
      Child := Node.GetChild('StartDecalList');
      StartDecalList.LoadFromStruct(Child);
    end;
    if Node.GetChild('DeltaRiverColor') <> nil then
    begin
      Red := Node.ReadAsInteger('DeltaRiverColor.Red', 0);
      Green := Node.ReadAsInteger('DeltaRiverColor.Green', 0);
      Blue := Node.ReadAsInteger('DeltaRiverColor.Blue', 0);
      DeltaRiverColor := Red + (Green shl 8) + (Blue shl 16);
      Child := Node.GetChild('DeltaDecalList');
      DeltaDecalList.LoadFromStruct(Child);
    end;
    Child := Node.GetChild('Bridges');
    Bridges.LoadFromStruct(Child);
  end;
end;
{ @end $807280 }

procedure TXRiverDecalSubset.SaveToStruct(Node: TOSWParserStruct);
var
  Red, Green, Blue: Integer;
  Child: TOSWParserStruct;
begin
  if Node = nil then Exit;
  Node.WriteAsString('Name', Name);
  Node.WriteAsSingle('CriticalDist', CriticalDist);
  Node.WriteAsSingle('TurnStep', TurnStep);
  Node.WriteAsSingle('MaxTurnStep', MaxTurnStep);
  Node.WriteAsSingle('Scale', Scale);
  Node.WriteAsSingle('CircularAngle', CircularAngle);
  Node.WriteAsSingle('MergePointsDistance', MergePointsDistance);
  Red := RiverColor mod 256;
  Green := (RiverColor mod 65536) div 256;
  Blue := RiverColor div 65536;
  Node.WriteAsInteger('RiverColor.Red', Red);
  Node.WriteAsInteger('RiverColor.Green', Green);
  Node.WriteAsInteger('RiverColor.Blue', Blue);
  Child := Node.AddChild('DecalInfos');
  DecalInfos.SaveToStruct(Child);
  if StartRiverColor > -1 then
  begin
    Red := StartRiverColor mod 256;
    Green := (StartRiverColor mod 65536) div 256;
    Blue := StartRiverColor div 65536;
    Node.WriteAsInteger('StartRiverColor.Red', Red);
    Node.WriteAsInteger('StartRiverColor.Green', Green);
    Node.WriteAsInteger('StartRiverColor.Blue', Blue);
    Child := Node.AddChild('StartDecalList');
    StartDecalList.SaveToStruct(Child);
  end;
  if DeltaRiverColor > -1 then
  begin
    Red := DeltaRiverColor mod 256;
    Green := (DeltaRiverColor mod 65536) div 256;
    Blue := DeltaRiverColor div 65536;
    Node.WriteAsInteger('DeltaRiverColor.Red', Red);
    Node.WriteAsInteger('DeltaRiverColor.Green', Green);
    Node.WriteAsInteger('DeltaRiverColor.Blue', Blue);
    Child := Node.AddChild('DeltaDecalList');
    DeltaDecalList.SaveToStruct(Child);
  end;
  Child := Node.AddChild('Bridges');
  Bridges.SaveToStruct(Child);
end;

{ @routine $8076B0 TXRiverDecalSet_Create }
constructor TXRiverDecalSet.Create;
begin
  inherited Create;
  Name := '';
  Transitions := TXTransitionDecalSet.Create;
end;
{ @end $8076B0 }

{ @routine $8076FC TXRiverDecalSet_Destroy }
destructor TXRiverDecalSet.Destroy;
begin
  Transitions.Free;
  Clean;
  inherited Destroy;
end;
{ @end $8076FC }

{ @routine $807730 TXRiverDecalSet_GetRiverDecalSubset }
function TXRiverDecalSet.GetRiverDecalSubset(Index: Integer): TXRiverDecalSubset;
begin
  if (Index > -1) and (Index < Count) then Result := TXRiverDecalSubset(Items[Index])
  else Result := nil;
end;
{ @end $807730 }

{ @routine $807754 TXRiverDecalSet_AddRiverDecalSubset }
function TXRiverDecalSet.AddRiverDecalSubset: TXRiverDecalSubset;
begin
  Result := TXRiverDecalSubset.Create;
  Add(Result);
end;
{ @end $807754 }

function TXRiverDecalSet.GetRiverDecalSubsetByRiverColor(Color: Integer): TXRiverDecalSubset;
var
  I: Integer;
begin
  for I := 0 to Count - 1 do
    if GetRiverDecalSubset(I).RiverColor = Color then
    begin
      Result := GetRiverDecalSubset(I);
      Exit;
    end;
  Result := nil;
end;

function TXRiverDecalSet.GetSubsetIndexByRiverColor(Color: Integer): Integer;
var
  I: Integer;
begin
  for I := 0 to Count - 1 do
    if GetRiverDecalSubset(I).RiverColor = Color then
    begin
      Result := I;
      Exit;
    end;
  Result := -1;
end;

{ @routine $807774 TXRiverDecalSet_LoadFromStruct }
procedure TXRiverDecalSet.LoadFromStruct(Node: TOSWParserStruct);
var
  Subset: TXRiverDecalSubset;
  Transition: TXTransitionDecalInfo;
  Child: TOSWParserStruct;
  I: Integer;
begin
  if not (Assigned(Node)) then Exit;
  Clean;
  Name := Node.ReadAsString('Name', Name);
  Child := Node.GetChild('RiverDecalSubsets');
  if Assigned(Child) then
    for I := 0 to Child.GetCount - 1 do
    begin
      Subset := AddRiverDecalSubset;
      Subset.LoadFromStruct(Child.GetChildByIndex(I));
    end;
  Child := Node.GetChild('TransitionDecals');
  Transitions.Clean;
  if Assigned(Child) then
    for I := 0 to Child.GetCount - 1 do
    begin
      Transition := Transitions.AddTransitionDecalInfo;
      Transition.LoadFromStruct(Child.GetChildByIndex(I));
    end;
end;
{ @end $807774 }

procedure TXRiverDecalSet.SaveToStruct(Node: TOSWParserStruct);
var
  Children, Child: TOSWParserStruct;
  I: Integer;
begin
  if Node = nil then Exit;
  Node.WriteAsString('Name', Name);
  Children := Node.AddChild('RiverDecalSubsets');
  for I := 0 to Count - 1 do
  begin
    Child := Children.AddChild('*');
    GetRiverDecalSubset(I).SaveToStruct(Child);
  end;
  Children := Node.AddChild('TransitionDecals');
  for I := 0 to Transitions.Count - 1 do
  begin
    Child := Children.AddChild('*');
    Transitions.GetTransitionDecalInfo(I).SaveToStruct(Child);
  end;
end;

{ @routine $8078D4 TXRiverDecalSetList_Create }
constructor TXRiverDecalSetList.Create;
begin
  inherited Create;
  Owner := nil;
end;
{ @end $8078D4 }

{ @routine $807910 TXRiverDecalSetList_Destroy }
destructor TXRiverDecalSetList.Destroy;
begin
  Clean;
  inherited Destroy;
end;
{ @end $807910 }

{ @routine $80793C TXRiverDecalSetList_GetRiverDecalSet }
function TXRiverDecalSetList.GetRiverDecalSet(Index: Integer): TXRiverDecalSet;
begin
  if (Index > -1) and (Index < Count) then Result := TXRiverDecalSet(Items[Index])
  else Result := nil;
end;
{ @end $80793C }

{ @routine $807960 TXRiverDecalSetList_AddRiverDecalSet }
function TXRiverDecalSetList.AddRiverDecalSet: TXRiverDecalSet;
begin
  Result := TXRiverDecalSet.Create;
  Add(Result);
end;
{ @end $807960 }

function TXRiverDecalSetList.GetRiverDecalInfoByName(Value: AnsiString): TXRiverDecalInfo;
var
  I, J, K: Integer;
begin
  for I := 0 to Count - 1 do
    for J := 0 to GetRiverDecalSet(I).Count - 1 do
      with GetRiverDecalSet(I).GetRiverDecalSubset(J) do
      begin
        for K := 0 to DecalInfos.Count - 1 do
          if DecalInfos.GetRiverDecalInfo(K).Name = Value then
          begin
            Result := DecalInfos.GetRiverDecalInfo(K);
            Exit;
          end;
        for K := 0 to StartDecalList.Count - 1 do
          if StartDecalList.GetRiverDecalInfo(K).Name = Value then
          begin
            Result := StartDecalList.GetRiverDecalInfo(K);
            Exit;
          end;
        for K := 0 to DeltaDecalList.Count - 1 do
          if DeltaDecalList.GetRiverDecalInfo(K).Name = Value then
          begin
            Result := DeltaDecalList.GetRiverDecalInfo(K);
            Exit;
          end;
      end;
  Result := nil;
end;

function TXRiverDecalSetList.IsStartRiverDecalInfo(Info: TXRiverDecalInfo): Boolean;
var
  I, J, K: Integer;
begin
  for I := 0 to Count - 1 do
    for J := 0 to GetRiverDecalSet(I).Count - 1 do
      with GetRiverDecalSet(I).GetRiverDecalSubset(J) do
      begin
        for K := 0 to StartDecalList.Count - 1 do
          if StartDecalList.GetRiverDecalInfo(K) = Info then
          begin
            Result := True;
            Exit;
          end;
      end;
  Result := False;
end;

{ @routine $807980 TXRiverDecalSetList_LoadFromFile }
procedure TXRiverDecalSetList.LoadFromFile(const FileName: AnsiString);
var Stream: TStream;
begin
  if FileStreamExists(FileName) then
  begin
    Stream := nil;
    try
      Stream := CreateFileStream(FileName, fmOpenRead or fmShareDenyWrite, False);
      LoadFromStream(Stream);
    finally
      Stream.Free;
    end;
  end;
end;
{ @end $807980 }

{ @routine $8079E0 TXRiverDecalSetList_LoadFromStream }
procedure TXRiverDecalSetList.LoadFromStream(Stream: TStream);
var
  Item: TXRiverDecalSet;
  Parser: TOSWParserEx;
  Node: TOSWParserStruct;
  I: Integer;
begin
  if Stream = nil then Exit;
  Parser := TOSWParserEx.Create;
  Parser.LoadFromStream(Stream);
  Node := Parser.GetSection(0);
  if Node = nil then
  begin
    Parser.Free;
    Exit;
  end;
  Clean;
  Node := Node.GetChild('RiverDecalSetList');
  if Node <> nil then
    for I := 0 to Node.GetCount - 1 do
    begin
      Item := AddRiverDecalSet;
      Item.LoadFromStruct(Node.GetChildByIndex(I));
    end;
  Parser.Free;
  AfterLoad;
end;
{ @end $8079E0 }

procedure TXRiverDecalSetList.SaveToFile(const FileName: AnsiString);
var
  Stream: TStream;
begin
  Stream := CreateFileStream(FileName, fmCreate, False);
  try
    SaveToStream(Stream);
  finally
    Stream.Free;
  end;
end;

procedure TXRiverDecalSetList.SaveToStream(Stream: TStream);
var
  Parser: TOSWParserEx;
  Node: TOSWParserStruct;
  I: Integer;
  Child: TOSWParserStruct;
begin
  if Stream = nil then Exit;
  Parser := TOSWParserEx.Create;
  Node := Parser.AddSection(nil, '', '', '').AddChild('RiverDecalSetList');
  for I := 0 to Count - 1 do
  begin
    Child := Node.AddChild('*');
    GetRiverDecalSet(I).SaveToStruct(Child);
  end;
  { The shipped writer frees this tree without writing it to Stream. }
  Parser.Free;
end;

procedure TXRiverDecalSetList.LoadFromStruct(Node: TOSWParserStruct);
var
  I: Integer;
  Child: TOSWParserStruct;
  Item: TXRiverDecalSet;
begin
  if Node = nil then Exit;
  Clean;
  for I := 0 to Node.GetCount - 1 do
  begin
    Item := AddRiverDecalSet;
    Child := Node.GetChildByIndex(I);
    Item.LoadFromStruct(Child);
  end;
end;

procedure TXRiverDecalSetList.SaveToStruct(Node: TOSWParserStruct);
var
  I: Integer;
  Child: TOSWParserStruct;
begin
  if Node <> nil then
    for I := 0 to Count - 1 do
    begin
      Child := Node.AddChild('*');
      GetRiverDecalSet(I).SaveToStruct(Child);
    end;
end;

{ @routine $807AA8 TXRiverDecalSetList_AfterLoad }
procedure TXRiverDecalSetList.AfterLoad;
var I, J, K: Integer;
begin
  for I := 0 to Count - 1 do
  begin
    for J := 0 to GetRiverDecalSet(I).Count - 1 do
    begin
      for K := 0 to GetRiverDecalSet(I).GetRiverDecalSubset(J).DecalInfos.Count - 1 do
        with GetRiverDecalSet(I).GetRiverDecalSubset(J).DecalInfos.GetRiverDecalInfo(K) do
        begin
          Decal := TXProject(Owner).Resources.Decals.GetDecal(Name);
          if Decal = nil then
            Log('Decal ' + Name + ' doesn''t exist!');
        end;
      for K := 0 to GetRiverDecalSet(I).GetRiverDecalSubset(J).StartDecalList.Count - 1 do
        with GetRiverDecalSet(I).GetRiverDecalSubset(J).StartDecalList.GetRiverDecalInfo(K) do
        begin
          Decal := TXProject(Owner).Resources.Decals.GetDecal(Name);
          if Decal = nil then
            Log('Decal ' + Name + ' doesn''t exist!');
        end;
      for K := 0 to GetRiverDecalSet(I).GetRiverDecalSubset(J).DeltaDecalList.Count - 1 do
        with GetRiverDecalSet(I).GetRiverDecalSubset(J).DeltaDecalList.GetRiverDecalInfo(K) do
        begin
          Decal := TXProject(Owner).Resources.Decals.GetDecal(Name);
          if Decal = nil then
            Log('Decal ' + Name + ' doesn''t exist!');
        end;
    end;
    for J := 0 to GetRiverDecalSet(I).Transitions.Count - 1 do
      with GetRiverDecalSet(I).Transitions.GetTransitionDecalInfo(J) do
        Decal := TXProject(Owner).Resources.Decals.GetDecal(Name);
  end;
end;
{ @end $807AA8 }

function TXRiverDecalSetList.GetRiverDecalSetByName(Value: AnsiString): TXRiverDecalSet;
var
  I: Integer;
begin
  for I := 0 to Count - 1 do
    if GetRiverDecalSet(I).Name = Value then
    begin
      Result := GetRiverDecalSet(I);
      Exit;
    end;
  Result := nil;
end;

{ @routine $807D74 TXTransitionDecalInfo_Create }
constructor TXTransitionDecalInfo.Create;
begin
  inherited Create;
  Scale := 1;
  StartRiverColor := 0;
  EndRiverColor := 0;
end;
{ @end $807D74 }

{ @routine $807DBC TXTransitionDecalInfo_Destroy }
destructor TXTransitionDecalInfo.Destroy;
begin
  inherited Destroy;
end;
{ @end $807DBC }

{ @routine $807DE4 TXTransitionDecalInfo_LoadFromStruct }
procedure TXTransitionDecalInfo.LoadFromStruct(Node: TOSWParserStruct);
var Red, Green, Blue: Integer;
begin
  if Assigned(Node) then
  begin
    Name := Node.ReadAsString('Name', Name);
    StartShift := Node.ReadAsSingle('StartShift', StartShift);
    EndShift := Node.ReadAsSingle('EndShift', EndShift);
    StartDepth := Node.ReadAsSingle('StartDepth', StartDepth);
    EndDepth := Node.ReadAsSingle('EndDepth', EndDepth);
    StartAngle := Node.ReadAsSingle('StartAngle', StartAngle);
    EndAngle := Node.ReadAsSingle('EndAngle', EndAngle);
    MaxRandomAngle := Node.ReadAsSingle('MaxRandomAngle', MaxRandomAngle);
    Switch := Node.ReadAsBoolean('Switch', Switch);
    Scale := Node.ReadAsSingle('Scale', Scale);
    Red := Node.ReadAsInteger('StartRiverColor.Red', 0);
    Green := Node.ReadAsInteger('StartRiverColor.Green', 0);
    Blue := Node.ReadAsInteger('StartRiverColor.Blue', 0);
    StartRiverColor := Red + (Green shl 8) + (Blue shl 16);
    Red := Node.ReadAsInteger('EndRiverColor.Red', 0);
    Green := Node.ReadAsInteger('EndRiverColor.Green', 0);
    Blue := Node.ReadAsInteger('EndRiverColor.Blue', 0);
    EndRiverColor := Red + (Green shl 8) + (Blue shl 16);
  end;
end;
{ @end $807DE4 }

procedure TXTransitionDecalInfo.SaveToStruct(Node: TOSWParserStruct);
var
  Red, Green, Blue: Integer;
begin
  if Node = nil then Exit;
  Node.WriteAsString('Name', Name);
  Node.WriteAsSingle('StartShift', StartShift);
  Node.WriteAsSingle('EndShift', EndShift);
  Node.WriteAsSingle('StartDepth', StartDepth);
  Node.WriteAsSingle('EndDepth', EndDepth);
  Node.WriteAsSingle('StartAngle', StartAngle);
  Node.WriteAsSingle('EndAngle', EndAngle);
  Node.WriteAsSingle('MaxRandomAngle', MaxRandomAngle);
  Node.WriteAsBoolean('Switch', Switch);
  Node.WriteAsSingle('Scale', Scale);
  Red := StartRiverColor mod 256;
  Green := (StartRiverColor mod 65536) div 256;
  Blue := StartRiverColor div 65536;
  Node.WriteAsInteger('StartRiverColor.Red', Red);
  Node.WriteAsInteger('StartRiverColor.Green', Green);
  Node.WriteAsInteger('StartRiverColor.Blue', Blue);
  Red := EndRiverColor mod 256;
  Green := (EndRiverColor mod 65536) div 256;
  Blue := EndRiverColor div 65536;
  Node.WriteAsInteger('EndRiverColor.Red', Red);
  Node.WriteAsInteger('EndRiverColor.Green', Green);
  Node.WriteAsInteger('EndRiverColor.Blue', Blue);
end;

{ @routine $8080E8 TXTransitionDecalSet_Destroy }
destructor TXTransitionDecalSet.Destroy;
begin
  Clean;
  inherited Destroy;
end;
{ @end $8080E8 }

{ @routine $808114 TXTransitionDecalSet_GetTransitionDecalInfo }
function TXTransitionDecalSet.GetTransitionDecalInfo(Index: Integer): TXTransitionDecalInfo;
begin
  if (Index > -1) and (Index < Count) then Result := TXTransitionDecalInfo(Items[Index])
  else Result := nil;
end;
{ @end $808114 }

{ @routine $808138 TXTransitionDecalSet_AddTransitionDecalInfo }
function TXTransitionDecalSet.AddTransitionDecalInfo: TXTransitionDecalInfo;
begin
  Result := TXTransitionDecalInfo.Create;
  Add(Result);
end;
{ @end $808138 }

procedure TXTransitionDecalSet.LoadFromStruct(Node: TOSWParserStruct);
var
  I: Integer;
  Item: TXRiverDecalInfo;
begin
  if Node = nil then Exit;
  Clean;
  for I := 0 to Node.GetCount - 1 do
  begin
    Item := AddTransitionDecalInfo;
    Item.LoadFromStruct(Node.GetChildByIndex(I));
  end;
end;

procedure TXTransitionDecalSet.SaveToStruct(Node: TOSWParserStruct);
var
  I: Integer;
  Child: TOSWParserStruct;
begin
  if Node <> nil then
    for I := 0 to Count - 1 do
    begin
      Child := Node.AddChild('*');
      GetTransitionDecalInfo(I).SaveToStruct(Child);
    end;
end;

constructor TXRiverDecalManager.Create;
begin
  inherited Create;
  FProject := nil;
  FRiverDecalSetList := TXRiverDecalSetList.Create;
end;

destructor TXRiverDecalManager.Destroy;
begin
  FRiverDecalSetList.Free;
  inherited Destroy;
end;

procedure TXRiverDecalManager.SetProject(Value: TObject);
begin
  if FProject <> Value then
  begin
    FProject := Value;
    FRiverDecalSetList.Project := Value;
  end;
end;

procedure TXRiverDecalManager.LoadFromFile(const FileName: AnsiString);
var Stream: TStream;
begin
  if FileStreamExists(FileName) then
  begin
    Stream := nil;
    try
      Stream := CreateFileStream(FileName, fmOpenRead or fmShareDenyWrite, False);
      LoadFromStream(Stream);
    finally
      Stream.Free;
    end;
  end;
end;

procedure TXRiverDecalManager.LoadFromStream(Stream: TStream);
var
  Parser: TOSWParserEx;
  Node: TOSWParserStruct;
begin
  if Stream = nil then Exit;
  Parser := TOSWParserEx.Create;
  Parser.LoadFromStream(Stream);
  Node := Parser.GetSection(0);
  if Node = nil then
  begin
    Parser.Free;
    Exit;
  end;
  RiverDecalSetList.LoadFromStruct(Node.GetChild('RiverDecalSetList'));
  Parser.Free;
  AfterLoad;
end;

procedure TXRiverDecalManager.SaveToFile(const FileName: AnsiString);
var
  Stream: TStream;
begin
  Stream := CreateFileStream(FileName, fmCreate, False);
  try
    SaveToStream(Stream);
  finally
    Stream.Free;
  end;
end;

procedure TXRiverDecalManager.SaveToStream(Stream: TStream);
var
  Parser: TOSWParserEx;
  Node: TOSWParserStruct;
begin
  if Stream = nil then Exit;
  Parser := TOSWParserEx.Create;
  Node := Parser.AddSection(nil, '', '', '').AddChild('RiverDecalSetList');
  RiverDecalSetList.SaveToStruct(Node);
  Parser.SaveToStream(Stream);
  Parser.Free;
  AfterLoad;
end;

procedure TXRiverDecalManager.AfterLoad;
var
  I, J, K: Integer;
begin
  for I := 0 to RiverDecalSetList.Count - 1 do
  begin
    for J := 0 to RiverDecalSetList.GetRiverDecalSet(I).Count - 1 do
      for K := 0 to RiverDecalSetList.GetRiverDecalSet(I).GetRiverDecalSubset(J).DecalInfos.Count - 1 do
        with RiverDecalSetList.GetRiverDecalSet(I).GetRiverDecalSubset(J).DecalInfos.GetRiverDecalInfo(K) do
          Decal := TXProject(Project).Resources.Decals.GetDecal(Name);
    for J := 0 to RiverDecalSetList.GetRiverDecalSet(I).Transitions.Count - 1 do
      with RiverDecalSetList.GetRiverDecalSet(I).Transitions.GetTransitionDecalInfo(J) do
        Decal := TXProject(Project).Resources.Decals.GetDecal(Name);
  end;
end;

{ @routine $808158 TXDecalSetManager_Create }
constructor TXDecalSetManager.Create;
begin
  FProject := nil;
  FPreviousDecalInfo := nil;
  FReverse := False;
  FDecalList := TPersistentObjectList.Create;
  FDecalInfoList := TPersistentObjectList.Create;
  FRiverDecalInfoList := TPersistentObjectList.Create;
  FSwitchedList := TIntegerList.Create;
  FDecalSetList := TXDecalSetList.Create;
  FRiverDecalSetList := TXRiverDecalSetList.Create;
  GlobalMapGenerator := nil;
  FVariantLocked := False;
  FBridgeInfo := nil;
  FRandomSeed := System.Random(MaxInt);
end;
{ @end $808158 }

{ @routine $80820C TXDecalSetManager_Destroy }
destructor TXDecalSetManager.Destroy;
begin
  FDecalList.Free;
  FDecalInfoList.Free;
  FRiverDecalInfoList.Free;
  FSwitchedList.Free;
  DecalSetList.Free;
  RiverDecalSetList.Free;
  inherited Destroy;
end;
{ @end $80820C }

{ @routine $808264 TXDecalSetManager_SetProject }
procedure TXDecalSetManager.SetProject(Value: TObject);
begin
  if Value <> FProject then
  begin
    FProject := Value;
    DecalSetList.Owner := Value;
    RiverDecalSetList.Owner := Value;
  end;
end;
{ @end $808264 }

{ @routine $80827C TXDecalSetManager_GetRandomDecalInfo }
function TXDecalSetManager.GetRandomDecalInfo(DecalSet: TXDecalSet): TXDecalInfo;
var
  I: Integer;
  Pick, Weight: Single;
  Decals: TXDecalInfoList;
begin
  Result := nil;
  Decals := DecalSet.DecalInfos;
  Weight := 0;
  for I := 0 to Decals.Count - 1 do
    Weight := Weight + Decals.GetDecalInfo(I).Frequency;
  if Weight = 0 then Result := Decals.GetDecalInfo(Random(Decals.Count))
  else
  begin
    Pick := Random * Weight;
    Weight := 0;
    for I := 0 to Decals.Count - 1 do
    begin
      Weight := Weight + Decals.GetDecalInfo(I).Frequency;
      if Weight >= Pick then
      begin
        Result := Decals.GetDecalInfo(I);
        Break;
      end;
    end;
  end;
  if (Result = nil) or (Result.Decal = nil) then
  begin
    Result := nil;
    for I := 0 to Decals.Count - 1 do
      if Decals.GetDecalInfo(I).Decal <> nil then
      begin
        Result := Decals.GetDecalInfo(I);
        Break;
      end;
  end;
end;
{ @end $80827C }

function TXDecalSetManager.GetRandomDecalInfo(DecalSet: TXDecalSet; Exponent: Single): TXDecalInfo; // @identity GetRandomDecalInfoWeighted
var
  I: Integer;
  Pick, Weight: Single;
  Decals: TXDecalInfoList;
begin
  Result := nil;
  Decals := DecalSet.DecalInfos;
  Weight := 0;
  for I := 0 to Decals.Count - 1 do
    Weight := OSWGeometry.Power(Decals.GetDecalInfo(I).Frequency, Exponent) + Weight;
  if Weight = 0 then Result := Decals.GetDecalInfo(Random(Decals.Count))
  else
  begin
    Pick := Random * Weight;
    Weight := 0;
    for I := 0 to Decals.Count - 1 do
    begin
      Weight := OSWGeometry.Power(Decals.GetDecalInfo(I).Frequency, Exponent) + Weight;
      if Weight >= Pick then
      begin
        Result := Decals.GetDecalInfo(I);
        Break;
      end;
    end;
  end;
  if (Result = nil) or (Result.Decal = nil) then
  begin
    Result := nil;
    for I := 0 to Decals.Count - 1 do
      if Decals.GetDecalInfo(I).Decal <> nil then
      begin
        Result := Decals.GetDecalInfo(I);
        Break;
      end;
  end;
end;

function TXDecalSetManager.GetRandomRiverDecalInfo(Decals: TXRiverDecalInfoList): TXRiverDecalInfo;
var
  I: Integer;
  Pick, Weight: Single;
begin
  Result := nil;
  if Decals.Count > 0 then
  begin
    Weight := 0;
    for I := 0 to Decals.Count - 1 do
      Weight := Weight + Decals.GetRiverDecalInfo(I).Frequency;
    if Weight = 0 then Result := Decals.GetRiverDecalInfo(Random(Decals.Count))
    else
    begin
      Pick := Random * Weight;
      Weight := 0;
      for I := 0 to Decals.Count - 1 do
      begin
        Weight := Weight + Decals.GetRiverDecalInfo(I).Frequency;
        if Weight >= Pick then
        begin
          Result := Decals.GetRiverDecalInfo(I);
          Break;
        end;
      end;
    end;
    if (Result = nil) or (Result.Decal = nil) then
    begin
      Result := nil;
      for I := 0 to Decals.Count - 1 do
        if Decals.GetRiverDecalInfo(I).Decal <> nil then
        begin
          Result := Decals.GetRiverDecalInfo(I);
          Break;
        end;
    end;
  end;
end;

{ @routine $808370 TXDecalSetManager_BuildBreakLinePoints }
procedure TXDecalSetManager.BuildBreakLinePoints(DecalSet: TXDecalSet; var Points: TAffineVectorList);
var
  Point, Previous, Across, Along, Start, Finish: TAffineVector;
  I, J, Count: Integer;
  Distance, Step, Offset, FromEnd, FromStart, Jitter: Single;
begin
  if DecalSet <> nil then
    if Points.Count >= 2 then
      for I := Points.Count - 1 downto 1 do
      begin
        Start := Points[I - 1];
        Finish := Points[I];
        Along := VectorSubtract(Start, Finish);
        Along[1] := 0;
        NormalizeVector(Along);
        Across := VectorRotateAroundY(Along, Pi / 2);
        Distance := VectorDistance2D(Start, Finish);
        Count := OSWGeometry.Floor(Distance / (DecalSet.Scale * DecalSet.BreakLineDist));
        Step := Distance / (Count + 1);
        Previous := Finish;
        for J := 0 to Count - 1 do
        begin
          Point := VectorAdd(Previous, VectorScale(Along, Step));
          FromEnd := (J + 1) * Step;
          FromStart := Distance - FromEnd;
          if (FromEnd > DecalSet.StraightDist) and (FromStart > DecalSet.StraightDist) then
            Jitter := DecalSet.BreakLineShift
          else
            Jitter := MinFloat(FromEnd, FromStart) / DecalSet.StraightDist * DecalSet.BreakLineShift;
          Offset := (Random - 0.5) * (Jitter * DecalSet.Scale);
          Previous := Point;
          Point := VectorAdd(Point, VectorScale(Across, Offset));
          Points.Insert(I, Point);
        end;
      end;
end;
{ @end $808370 }

{ @routine $808580 TXDecalSetManager_BuildConnections }
procedure TXDecalSetManager.BuildConnections(Name: AnsiString; Points: TAffineVectorList; EndDecal: TXDecal;
  EndInfo: TXDecalInfo; Reverse, ModifyPatternMap: Boolean);
var
  Settings: TXDecalSet;
  Decal: TXDecal;
  CurrentInfo: TXDecalInfo;
  I, J, K, Placed: Integer; // Unused J and K account for the eight bytes before Placed in the Windows frame.
  Offset, Target, Bisector, Edge, Join, Facing, Position,
    Heading, Previous, PreviousHeading, Across, TargetHeading: TAffineVector;
  Deflection, Angle, CurveRadius, TurnLimit, X, Z: Single;
  MinimumAngle, MaximumAngle, MinimumTargetAngle, MaximumTargetAngle, TargetAngle, LastTurn: Single;
  ReverseCurrent, ReversePrevious, PlaceCap: Boolean;
begin
  for I := Points.Count - 1 downto 1 do
    if VectorDistance2D(Points[I], Points[I - 1]) < XMath.Epsilon then
      Points.Delete(I);
  if Points.Count < 2 then Exit;
  Settings := DecalSetList.GetDecalSetByName(Name);
  if (Settings = nil) or (Settings.DecalInfos.Count = 0) then Exit;

  BuildBreakLinePoints(Settings, Points);
  if (EndDecal = nil) or (EndInfo = nil) then
  begin
    Heading := VectorSubtract(Points[1], Points[0]);
    NormalizeVector(Heading);
    Across := VectorRotateAroundY(Heading, Pi / 2);
    if Settings.EndDecalInfo.Decal <> nil then CurrentInfo := Settings.EndDecalInfo
    else CurrentInfo := GetRandomDecalInfo(Settings);
    Decal := TXDecalManager(TXProject(FProject).FMap.FDecalManager).AddNewDecal(CurrentInfo.Name);
    Position := VectorAdd(Points[0], VectorScale(Heading, Settings.Scale * CurrentInfo.Decal.Height / 2));
    Previous := Position;
    Decal.SetScaleFactor(AffineVectorMake(Settings.Scale, Settings.Scale, 0));
    Decal.FPosition.AsAffineVector := Previous;
    Decal.SetTexRollAngle(GetAngleBetweenVectors(Heading, Decal.FDirection.AsAffineVector));
  end
  else
  begin
    CurrentInfo := EndInfo;
    Decal := EndDecal;
    Previous := Decal.FPosition.AsAffineVector;
    Position := Previous;
    Heading := VectorRotateAroundY(Decal.FDirection.AsAffineVector, OSWGeometry.DegToRad(EndDecal.GetTexRollAngle));
    if Reverse then NegateVector(Heading);
    NormalizeVector(Heading);
    Across := VectorRotateAroundY(Heading, Pi / 2);
  end;

  FDecalList.Clear;
  FDecalInfoList.Clear;
  FSwitchedList.Clear;
  FDecalList.Add(Decal);
  FDecalInfoList.Add(CurrentInfo);
  FSwitchedList.Add(Ord(Reverse));
  FPreviousDecalInfo := CurrentInfo;
  ReverseCurrent := False;
  ReversePrevious := False;

  for I := 0 to Points.Count - 2 do
  begin
    PlaceCap := False;
    Placed := 0;
    Target := Points[I + 1];
    Target[1] := 0;
    LastTurn := 3.4e38;
    if I > 0 then
    begin
      Bisector := VectorCombine(Previous, Target, 0.5, 0.5);
      Facing := VectorSubtract(Previous, Target);
      RotateVectorAroundY(Facing, Pi / 2);
      Edge := VectorSubtract(Previous, VectorScale(Heading,
        (FPreviousDecalInfo.Decal.Height / 2 - FPreviousDecalInfo.StartTurnDepth) * Settings.Scale));
      if InfiniteLineIntersection(Bisector[0], Bisector[2], Bisector[0] + Facing[0], Bisector[2] + Facing[2],
        Edge[0], Edge[2], Edge[0] + Heading[2], Edge[2] - Heading[0], X, Z) then
      begin
        CurveRadius := Sqrt(Sqr(Previous[0] - X) + Sqr(Previous[2] - Z));
        TurnLimit := OSWGeometry.RadToDeg(SafeArcSinRatio(
          (FPreviousDecalInfo.Decal.Height / 2 - FPreviousDecalInfo.StartTurnDepth) * Settings.Scale, CurveRadius) * 2);
        if TurnLimit <= Settings.TurnStep then TurnLimit := Settings.TurnStep;
      end
      else TurnLimit := Settings.TurnStep;
    end
    else TurnLimit := 0;

    if (I = Points.Count - 2) or
       ((TurnLimit <= Settings.MaxTurnStep) and
        (VectorDistance2D(Previous, Points[I + 1]) < VectorDistance2D(Previous, Points[I + 2]))) then
    begin
      if (I = 0) and (EndDecal = nil) then FReverse := False
      else FReverse := True;
      while PlaceCap or (Settings.Scale * FPreviousDecalInfo.Decal.Height < VectorDistance2D(Previous, Target)) do
      begin
        PreviousHeading := Heading;
        if PlaceCap then CurrentInfo := Settings.EndDecalInfo else CurrentInfo := GetRandomDecalInfo(Settings);
        ReverseCurrent := False;
        if (CurrentInfo <> nil) and (CurrentInfo.Decal <> nil) then
        begin
          if not FReverse then
          begin
            TargetHeading := VectorSubtract(Target, Previous);
            if (I = Points.Count - 2) and PlaceCap then ReverseCurrent := True
            else if CurrentInfo.Switch then
            begin
              if VectorCrossProduct(Heading, TargetHeading)[1] > 0 then
                ReverseCurrent := CurrentInfo.StartAngle >= CurrentInfo.EndAngle
              else ReverseCurrent := CurrentInfo.StartAngle < CurrentInfo.EndAngle;
            end
            else ReverseCurrent := False;
            Position := VectorAdd(Previous, VectorScale(Heading,
              (FPreviousDecalInfo.Decal.Height / 2 - FPreviousDecalInfo.GetSwitchedEndDepth(ReversePrevious)) * Settings.Scale));
            Across := VectorRotateAroundY(Heading, Pi / 2);
            Position := VectorAdd(Position, VectorScale(Across,
              -Settings.Scale * FPreviousDecalInfo.GetSwitchedEndShift(ReversePrevious)));
            Deflection := FPreviousDecalInfo.GetSwitchedEndAngle(ReversePrevious) - CurrentInfo.GetSwitchedStartAngle(ReverseCurrent);
            Angle := GetAngleBetweenVectors(Heading, TargetHeading) + Deflection;
            MinimumAngle := -CurrentInfo.MaxRandomAngle;
            MaximumAngle := CurrentInfo.MaxRandomAngle;
            MinimumTargetAngle := Angle - OSWGeometry.RadToDeg(SafeArcSinRatio(
              Settings.CriticalDist, VectorDistance2D(Target, Heading)));
            MaximumTargetAngle := Angle + OSWGeometry.RadToDeg(SafeArcSinRatio(
              Settings.CriticalDist, VectorDistance2D(Target, Heading)));
            TargetAngle := Angle;
            if IsInRange(TargetAngle, MinimumAngle, MaximumAngle) then
              Deflection := Deflection - CurrentInfo.MaxRandomAngle + 2 * Random * CurrentInfo.MaxRandomAngle
            else if TargetAngle < MinimumAngle then Deflection := Deflection + CurrentInfo.MaxRandomAngle
            else Deflection := Deflection - CurrentInfo.MaxRandomAngle;
            Deflection := OSWGeometry.DegToRad(Deflection);
            Facing := Heading;
            RotateVectorAroundY(Facing, Deflection);
            Heading := Facing;
            Across := VectorRotateAroundY(Heading, Pi / 2);
            Position := VectorAdd(Position, VectorScale(Heading,
              (CurrentInfo.Decal.Height / 2 - CurrentInfo.GetSwitchedStartDepth(ReverseCurrent)) * Settings.Scale));
            Position := VectorAdd(Position, VectorScale(Across,
              CurrentInfo.GetSwitchedStartShift(ReverseCurrent) * Settings.Scale));
          end
          else
          begin
            TargetHeading := VectorSubtract(Target, Previous);
            if CurrentInfo.Switch then
            begin
              if VectorCrossProduct(Heading, TargetHeading)[1] > 0 then
                ReverseCurrent := CurrentInfo.StartAngle >= CurrentInfo.EndAngle
              else ReverseCurrent := CurrentInfo.StartAngle < CurrentInfo.EndAngle;
            end
            else if (I = Points.Count - 2) and PlaceCap then ReverseCurrent := True
            else ReverseCurrent := False;

            Bisector := VectorCombine(Previous, Target, 0.5, 0.5);
            Facing := VectorSubtract(Previous, Target);
            RotateVectorAroundY(Facing, Pi / 2);
            Edge := VectorSubtract(Previous, VectorScale(Heading,
              (FPreviousDecalInfo.Decal.Height / 2 - FPreviousDecalInfo.StartTurnDepth) * Settings.Scale));
            if InfiniteLineIntersection(Bisector[0], Bisector[2], Bisector[0] + Facing[0], Bisector[2] + Facing[2],
              Edge[0], Edge[2], Edge[0] + Heading[2], Edge[2] - Heading[0], X, Z) then
            begin
              CurveRadius := Sqrt(Sqr(Previous[0] - X) + Sqr(Previous[2] - Z));
              TurnLimit := OSWGeometry.RadToDeg(SafeArcSinRatio(
                (FPreviousDecalInfo.Decal.Height / 2 - FPreviousDecalInfo.StartTurnDepth) * Settings.Scale, CurveRadius) * 2);
              if TurnLimit <= Settings.TurnStep then TurnLimit := Settings.TurnStep;
            end
            else TurnLimit := Settings.TurnStep;

            Join := VectorAdd(Previous, VectorScale(Heading,
              (FPreviousDecalInfo.Decal.Height / 2 - FPreviousDecalInfo.GetSwitchedEndTurnDepth(ReversePrevious)) * Settings.Scale));
            Join := VectorAdd(Join, VectorScale(Across,
              -Settings.Scale * FPreviousDecalInfo.GetSwitchedEndTurnShift(ReversePrevious)));
            TargetHeading := VectorSubtract(Target, Join);
            NormalizeVector(TargetHeading);
            Deflection := GetAngleBetweenVectors(Heading, TargetHeading);
            Deflection := Abs(Deflection);
            if TurnLimit / 8 > Abs(LastTurn - Deflection) then Break;
            LastTurn := Deflection;
            if Deflection > XMath.Epsilon then
            begin
              if Deflection > TurnLimit then Angle := TurnLimit
              else
              begin
                Angle := Deflection;
                FReverse := False;
              end;
              if VectorCrossProduct(TargetHeading, Heading)[1] > 0 then Angle := -Angle;
              Angle := FPreviousDecalInfo.GetSwitchedEndAngle(ReversePrevious) + Angle - CurrentInfo.GetSwitchedStartAngle(ReverseCurrent);
              Offset := VectorScale(Heading,
                (CurrentInfo.Decal.Height / 2 - CurrentInfo.GetSwitchedStartTurnDepth(ReverseCurrent)) * Settings.Scale);
              RotateVectorAroundY(Offset, OSWGeometry.DegToRad(Angle));
              Position := VectorAdd(Join, Offset);
              Heading := Offset;
              NormalizeVector(Heading);
              Across := VectorRotateAroundY(Heading, Pi / 2);
              Position := VectorAdd(Position, VectorScale(Across,
                CurrentInfo.GetSwitchedStartTurnShift(ReverseCurrent) * Settings.Scale));
            end
            else FReverse := False;
          end;

          Decal := TXDecalManager(TXProject(FProject).FMap.FDecalManager).AddNewDecal(CurrentInfo.Name);
          Decal.SetScaleFactor(AffineVectorMake(Settings.Scale, Settings.Scale, 0));
          Decal.FPosition.AsAffineVector := Position;
          Inc(Placed);
          Facing := Heading;
          if ReverseCurrent then RotateVectorAroundY(Facing, Pi);
          Decal.SetTexRollAngle(GetAngleBetweenVectors(Facing, Decal.FDirection.AsAffineVector));
          FPreviousDecalInfo := CurrentInfo;
          ReversePrevious := ReverseCurrent;
          if Placed > VectorDistance2D(Points[I], Points[I + 1]) * (8 * Pi) then Exit;
          Previous := Position;

          with Settings.EndDecalInfo do
            if (I = Points.Count - 2) and (Decal <> nil) then
            begin
              PlaceCap := (Settings.CriticalDist + Decal.Height) * Settings.Scale > VectorDistance2D(Position, Target);
              PlaceCap := PlaceCap or (Settings.Scale * FPreviousDecalInfo.Decal.Height > VectorDistance2D(Previous, Target));
            end;
          if PlaceCap and (CurrentInfo = Settings.EndDecalInfo) then Break;
          if Settings.Scale * Settings.CriticalDist > VectorDistance2D(Position, Target) then
            with Settings.EndDecalInfo do
              if (I = Points.Count - 2) and (Decal <> nil) then Break;
        end;
      end;
    end;
    FDecalList.Add(Decal);
    FDecalInfoList.Add(CurrentInfo);
    FSwitchedList.Add(Ord(ReverseCurrent));
  end;
end;
{ @end $808580 }

function TXDecalSetManager.BuildConnectionsAndBridges(Name: AnsiString; Points: TAffineVectorList; EndDecal: TXDecal;
  EndInfo: TXDecalInfo; InitialDirection: TAffineVector; Reverse, ModifyPatternMap: Boolean;
  StraightRoadDistance: Single; AllowBridge: Boolean): Boolean;
var
  Decal, UnusedDecal: TXDecal;
  Settings: TXDecalSet;
  CurrentInfo: TXDecalInfo;
  I, J, K, RiverSubsetIndex, GridX, GridZ, UnusedIndex, Placed, RiverHeight: Integer;
  Width: Integer;
  Offset, Target, LineStart, LineEnd, Join, Facing, Position, Heading, Previous, Across,
    PreviousHeading, RiverAcross, TargetHeading, RiverA, RiverB, ReverseRiverA,
    ReverseRiverB: TAffineVector;
  StartX, EndX, StartZ, EndZ, Deflection, Angle, CurveRadius, TurnLimit, X, Z: Single;
  MinimumAngle, MaximumAngle, MinimumTargetAngle, MaximumTargetAngle, TargetAngle,
    LastTurn: Single;
  // Three unused four-byte slots remain among the bridge distance locals.
  UnusedBeforeDistance, NearestDistance, UnusedAfterDistance1, UnusedAfterDistance2: Single;
  Bridge: TXBridgeInfo;
  ReverseCurrent, ReversePrevious, FoundBridge, NewBridge, CheckRivers, PlaceCap, Hit, CrossesRiver: Boolean;
  RiverInfo: TXRiverDecalInfo;
  Subset: TXRiverDecalSubset;
  function GetRandomBridgeIndex(RiverSubset: TXRiverDecalSubset): Integer;
  var
    Index: Integer;
    Pick, Accumulated, Total: Single;
  begin
    Result := 0;
    Total := 0;
    for Index := 0 to RiverSubset.Bridges.Count - 1 do
      Total := Total + RiverSubset.Bridges.GetBridgePatternFreq(Index).Frequency;
    if Total <= 0 then
    begin
      if RiverSubset.Bridges.Count > 0 then Result := Random(RiverSubset.Bridges.Count);
      Exit;
    end;
    Pick := Random;
    Accumulated := 0;
    for Index := 0 to RiverSubset.Bridges.Count - 1 do
    begin
      Accumulated := RiverSubset.Bridges.GetBridgePatternFreq(Index).Frequency / Total + Accumulated;
      if Accumulated >= Pick then
      begin
        Result := Index;
        Break;
      end;
    end;
  end;

begin
  Result := True;
  for I := Points.Count - 1 downto 1 do
    if VectorDistance2D(Points[I], Points[I - 1]) < XMath.Epsilon then
      Points.Delete(I);
  if Points.Count < 2 then Exit;
  Settings := DecalSetList.GetDecalSetByName(Name);
  if (Settings = nil) or (Settings.DecalInfos.Count = 0) then Exit;

  BridgeAdded := False;
  BuildBreakLinePoints(Settings, Points);
  if (EndDecal = nil) or (EndInfo = nil) then
  begin
    if VectorLength(InitialDirection) > XMath.Epsilon then Heading := InitialDirection
    else Heading := VectorSubtract(Points[1], Points[0]);
    Heading[1] := 0;
    NormalizeVector(Heading);
    Across := VectorRotateAroundY(Heading, Pi * 0.5);
    if Settings.EndDecalInfo.Decal <> nil then CurrentInfo := Settings.EndDecalInfo
    else CurrentInfo := GetRandomDecalInfo(Settings);
    Decal := TXProject(Project).Map.DecalManager.AddNewDecal(CurrentInfo.Name);
    CurrentInfo.Decal := Decal;
    Position := VectorAdd(Points[0], VectorScale(Heading, Settings.Scale * CurrentInfo.Decal.Height / 2));
    Position[1] := 0;
    Previous := Position;
    Decal.SetScaleFactor(AffineVectorMake(Settings.Scale, Settings.Scale, 0));
    Decal.FPosition.AsAffineVector := Previous;
    Decal.SetTexRollAngle(GetAngleBetweenVectors(Heading, Decal.FDirection.AsAffineVector));
  end
  else
  begin
    CurrentInfo := EndInfo;
    Decal := EndDecal;
    CurrentInfo.Decal := Decal;
    Previous := Decal.FPosition.AsAffineVector;
    Position := Previous;
    Heading := VectorRotateAroundY(Decal.FDirection.AsAffineVector, OSWGeometry.DegToRad(EndDecal.GetTexRollAngle));
    if Reverse then NegateVector(Heading);
    NormalizeVector(Heading);
    Across := VectorRotateAroundY(Heading, Pi * 0.5);
  end;

  FDecalList.Clear;
  FDecalInfoList.Clear;
  FSwitchedList.Clear;
  FDecalList.Add(Decal);
  FDecalInfoList.Add(CurrentInfo);
  FSwitchedList.Add(Ord(Reverse));
  FPreviousDecalInfo := CurrentInfo;
  ReverseCurrent := False;
  ReversePrevious := False;
  if ModifyPatternMap then
    with TXProject(Project).GlobalMapGen do
    begin
      StartX := VectorSubtract(Previous, VectorScale(Heading, Decal.ScaleFactor[0] * Decal.Height / 2))[0];
      EndX := VectorAdd(Previous, VectorScale(Heading, Decal.ScaleFactor[0] * Decal.Height / 2))[0];
      StartZ := VectorSubtract(Previous, VectorScale(Heading, Decal.ScaleFactor[0] * Decal.Height / 2))[2];
      EndZ := VectorAdd(Previous, VectorScale(Heading, Decal.ScaleFactor[0] * Decal.Height / 2))[2];
      X := MinFloat(StartX, EndX);
      Z := MaxFloat(StartX, EndX);
      StartX := X;
      EndX := X;
      X := MinFloat(StartZ, EndZ);
      Z := MaxFloat(StartZ, EndZ);
      StartZ := X;
      EndZ := Z;
      for I := OSWGeometry.Floor(StartX) to OSWGeometry.Floor(EndX) do
        for J := OSWGeometry.Floor(StartZ) to OSWGeometry.Floor(EndZ) do
        begin
          Width := MapWidth;
          if IsInRange(Width div 2 + I, 0, Width - 1) then
            if IsInRange(MapHeight div 2 + J, 0, MapHeight - 1) then
              if GetWaterMapValue(MapWidth div 2 + I, MapHeight div 2 + J) = True then
                Result := False;
        end;
    end;

  for I := 0 to Points.Count - 2 do
  begin
    PlaceCap := False;
    Placed := 0;
    Target := Points[I + 1];
    Target[1] := 0;
    if (FRiverDecalSetList.Count > 0) and (FRiverDecalSetList.GetRiverDecalSet(0).Count > 0) then
    begin
      CheckRivers := True;
      RiverHeight := OSWGeometry.Round(FRiverDecalSetList.GetRiverDecalSet(0).GetRiverDecalSubset(0).RiverColor);
    end
    else CheckRivers := False;
    LastTurn := 3.4e38;
    if I > 0 then
    begin
      LineStart := VectorCombine(Previous, Target, 0.5, 0.5);
      Facing := VectorSubtract(Previous, Target);
      RotateVectorAroundY(Facing, Pi * 0.5);
      LineEnd := VectorSubtract(Previous, VectorScale(Heading,
        (FPreviousDecalInfo.Decal.Height / 2 - FPreviousDecalInfo.StartTurnDepth) * Settings.Scale));
      if InfiniteLineIntersection(LineStart[0], LineStart[2], LineStart[0] + Facing[0], LineStart[2] + Facing[2],
        LineEnd[0], LineEnd[2], LineEnd[0] + Heading[2], LineEnd[2] - Heading[0], X, Z) then
      begin
        CurveRadius := Sqrt(Sqr(Previous[0] - X) + Sqr(Previous[2] - Z));
        TurnLimit := OSWGeometry.RadToDeg(SafeArcSinRatio(
          (FPreviousDecalInfo.Decal.Height / 2 - FPreviousDecalInfo.StartTurnDepth) * Settings.Scale, CurveRadius) * 2);
        if TurnLimit <= Settings.TurnStep then TurnLimit := Settings.TurnStep;
      end
      else TurnLimit := Settings.TurnStep;
    end
    else TurnLimit := 0;

    if (I = Points.Count - 2) or
       ((TurnLimit <= Settings.MaxTurnStep) and
        (VectorDistance2D(Previous, Points[I + 1]) < VectorDistance2D(Previous, Points[I + 2]))) then
    begin
      if (I = 0) and (EndDecal = nil) then FReverse := False
      else FReverse := True;
      while True do
      begin
        PreviousHeading := Heading;
        if PlaceCap then CurrentInfo := Settings.EndDecalInfo
        else
        begin
          CurveRadius := MinFloat(VectorDistance2D(Points[0], Previous), VectorDistance2D(Target, Previous));
          if (CurveRadius >= StraightRoadDistance) or (CurveRadius <= XMath.Epsilon) then CurrentInfo := GetRandomDecalInfo(Settings)
          else CurrentInfo := GetRandomDecalInfo(Settings, StraightRoadDistance / CurveRadius);
        end;
        ReverseCurrent := False;
        if (CurrentInfo <> nil) and (CurrentInfo.Decal <> nil) then
        begin
          if not FReverse then
          begin
            TargetHeading := VectorSubtract(Target, Previous);
            if (I = Points.Count - 2) and PlaceCap then ReverseCurrent := True
            else if CurrentInfo.Switch then
            begin
              if VectorCrossProduct(Heading, TargetHeading)[1] > 0 then
                ReverseCurrent := CurrentInfo.StartAngle >= CurrentInfo.EndAngle
              else ReverseCurrent := CurrentInfo.StartAngle < CurrentInfo.EndAngle;
            end
            else ReverseCurrent := False;
            Across := VectorRotateAroundY(Heading, Pi * 0.5);
            Position := VectorAdd(Previous, VectorScale(Heading,
              (FPreviousDecalInfo.Decal.Height / 2 - FPreviousDecalInfo.GetSwitchedEndDepth(ReversePrevious)) * Settings.Scale));
            Position := VectorAdd(Position, VectorScale(Across,
              -Settings.Scale * FPreviousDecalInfo.GetSwitchedEndShift(ReversePrevious)));
            Deflection := FPreviousDecalInfo.GetSwitchedEndAngle(ReversePrevious) - CurrentInfo.GetSwitchedStartAngle(ReverseCurrent);
            Angle := GetAngleBetweenVectors(Heading, TargetHeading) + Deflection;
            MinimumAngle := -CurrentInfo.MaxRandomAngle;
            MaximumAngle := CurrentInfo.MaxRandomAngle;
            MinimumTargetAngle := Angle - OSWGeometry.RadToDeg(SafeArcSinRatio(
              Settings.CriticalDist, VectorDistance2D(Target, Heading)));
            MaximumTargetAngle := Angle + OSWGeometry.RadToDeg(SafeArcSinRatio(
              Settings.CriticalDist, VectorDistance2D(Target, Heading)));
            TargetAngle := Angle;
            if IsInRange(TargetAngle, MinimumAngle, MaximumAngle) then
              Deflection := Deflection - CurrentInfo.MaxRandomAngle + 2 * Random * CurrentInfo.MaxRandomAngle
            else if TargetAngle < MinimumAngle then Deflection := Deflection + CurrentInfo.MaxRandomAngle
            else Deflection := Deflection - CurrentInfo.MaxRandomAngle;
            Deflection := OSWGeometry.DegToRad(Deflection);
            Facing := Heading;
            RotateVectorAroundY(Facing, Deflection);
            Heading := Facing;
            Across := VectorRotateAroundY(Heading, Pi * 0.5);
            Position := VectorAdd(Position, VectorScale(Heading,
              (CurrentInfo.Decal.Height / 2 - CurrentInfo.GetSwitchedStartDepth(ReverseCurrent)) * Settings.Scale));
            Position := VectorAdd(Position, VectorScale(Across,
              CurrentInfo.GetSwitchedStartShift(ReverseCurrent) * Settings.Scale));
          end
          else
          begin
            TargetHeading := VectorSubtract(Target, Previous);
            if (I = Points.Count - 2) and PlaceCap then ReverseCurrent := True
            else if CurrentInfo.Switch then
            begin
              if VectorCrossProduct(Heading, TargetHeading)[1] > 0 then
                ReverseCurrent := CurrentInfo.StartAngle >= CurrentInfo.EndAngle
              else ReverseCurrent := CurrentInfo.StartAngle < CurrentInfo.EndAngle;
            end
            else ReverseCurrent := False;

            LineStart := VectorCombine(Previous, Target, 0.5, 0.5);
            Facing := VectorSubtract(Previous, Target);
            RotateVectorAroundY(Facing, Pi * 0.5);
            LineEnd := VectorSubtract(Previous, VectorScale(Heading,
              (FPreviousDecalInfo.Decal.Height / 2 - FPreviousDecalInfo.StartTurnDepth) * Settings.Scale));
            if InfiniteLineIntersection(LineStart[0], LineStart[2], LineStart[0] + Facing[0], LineStart[2] + Facing[2],
              LineEnd[0], LineEnd[2], LineEnd[0] + Heading[2], LineEnd[2] - Heading[0], X, Z) then
            begin
              CurveRadius := Sqrt(Sqr(Previous[0] - X) + Sqr(Previous[2] - Z));
              TurnLimit := OSWGeometry.RadToDeg(SafeArcSinRatio(
                (FPreviousDecalInfo.Decal.Height / 2 - FPreviousDecalInfo.StartTurnDepth) * Settings.Scale, CurveRadius) * 2);
              if TurnLimit <= Settings.TurnStep then TurnLimit := Settings.TurnStep;
            end
            else TurnLimit := Settings.TurnStep;

            Join := VectorAdd(Previous, VectorScale(Heading,
              (FPreviousDecalInfo.Decal.Height / 2 - FPreviousDecalInfo.GetSwitchedEndTurnDepth(ReversePrevious)) * Settings.Scale));
            Join := VectorAdd(Join, VectorScale(Across,
              -Settings.Scale * FPreviousDecalInfo.GetSwitchedEndTurnShift(ReversePrevious)));
            TargetHeading := VectorSubtract(Target, Join);
            NormalizeVector(TargetHeading);
            Deflection := GetAngleBetweenVectors(Heading, TargetHeading);
            Deflection := Abs(Deflection);
            LastTurn := Deflection;
            if Deflection > XMath.Epsilon then
            begin
              if Deflection > TurnLimit then Angle := TurnLimit
              else
              begin
                Angle := Deflection;
                FReverse := False;
              end;
              if VectorCrossProduct(TargetHeading, Heading)[1] > 0 then Angle := -Angle;
              Angle := FPreviousDecalInfo.GetSwitchedEndAngle(ReversePrevious) + Angle
                - CurrentInfo.GetSwitchedStartAngle(ReverseCurrent);
              Offset := VectorScale(Heading,
                (CurrentInfo.Decal.Height / 2 - CurrentInfo.GetSwitchedStartTurnDepth(ReverseCurrent)) * Settings.Scale);
              RotateVectorAroundY(Offset, OSWGeometry.DegToRad(Angle));
              Position := VectorAdd(Join, Offset);
              Heading := Offset;
              NormalizeVector(Heading);
              Across := VectorRotateAroundY(Heading, Pi * 0.5);
              Position := VectorAdd(Position, VectorScale(Across,
                CurrentInfo.GetSwitchedStartTurnShift(ReverseCurrent) * Settings.Scale));
            end
            else FReverse := False;
          end;

          Decal := TXProject(Project).Map.DecalManager.AddNewDecal(CurrentInfo.Name);
          Decal.SetScaleFactor(AffineVectorMake(Settings.Scale, Settings.Scale, 0));
          Decal.FPosition.AsAffineVector := Position;
          with TXProject(Project).GlobalMapGen do
            if GetAngleMapValue(OSWGeometry.Floor(MapWidth div 2 + Position[0]),
              OSWGeometry.Floor(MapHeight div 2 + Position[2])) > RoadTerrainMaxAngle then
            begin
              Result := False;
              if ModifyPatternMap then Exit;
            end;
          Inc(Placed);
          Facing := Heading;
          if ReverseCurrent then RotateVectorAroundY(Facing, Pi);
          Decal.SetTexRollAngle(GetAngleBetweenVectors(Facing, Decal.FDirection.AsAffineVector));
          if CheckRivers then
          begin
            FoundBridge := False;
            Join := Decal.FPosition.AsAffineVector;
            Facing := VectorRotateAroundY(Decal.FDirection.AsAffineVector, OSWGeometry.DegToRad(Decal.GetTexRollAngle));
            RiverAcross := VectorRotateAroundY(Facing, Pi * 0.5);
            LineStart := VectorAdd(Join, VectorScale(Facing,
              (Decal.Height / 2 - CurrentInfo.GetSwitchedEndDepth(False)) * Settings.Scale));
            LineStart := VectorAdd(LineStart, VectorScale(RiverAcross,
              -Settings.Scale * CurrentInfo.GetSwitchedEndShift(False)));
            LineEnd := VectorSubtract(Join, VectorScale(Facing,
              (Decal.Height / 2 - CurrentInfo.GetSwitchedStartDepth(False)) * Settings.Scale));
            LineEnd := VectorAdd(LineEnd, VectorScale(RiverAcross,
              -Settings.Scale * CurrentInfo.GetSwitchedStartShift(False)));

            CrossesRiver := False;
            for GridX := -2 to 2 do
              for GridZ := -2 to 2 do
              begin
                if TXProject(Project).GlobalMapGen.GetRiverMapValue(
                    OSWGeometry.Floor(TXProject(Project).Map.Width div 2 + LineStart[0] + GridX),
                    OSWGeometry.Floor(TXProject(Project).Map.Height div 2 + LineStart[2] + GridZ)) > -1 then
                begin
                  CrossesRiver := True;
                  RiverSubsetIndex := TXProject(Project).GlobalMapGen.GetRiverMapValue(
                    OSWGeometry.Floor(TXProject(Project).Map.Width div 2 + LineStart[0] + GridX),
                    OSWGeometry.Floor(TXProject(Project).Map.Height div 2 + LineStart[2] + GridZ));
                end;
              end;
            if CrossesRiver then
            begin
              with TXProject(Project).Map.DecalManager do
                if TXProject(Project).GlobalMapGen.RiverDecalFirstInd > -1 then
                  for J := TXProject(Project).GlobalMapGen.RiverDecalFirstInd to
                    TXProject(Project).GlobalMapGen.RiverDecalLastInd do
                  begin
                    Join := GetDecal(J).FPosition.AsAffineVector;
                    Facing := VectorRotateAroundY(GetDecal(J).FDirection.AsAffineVector,
                      OSWGeometry.DegToRad(GetDecal(J).GetTexRollAngle));
                    RiverAcross := VectorRotateAroundY(Facing, -Pi * 0.5);
                    RiverInfo := FRiverDecalSetList.GetRiverDecalInfoByName(GetDecal(J).SummerLibMaterialName);
                    if RiverInfo <> nil then
                    begin
                      RiverA := VectorAdd(Join, VectorScale(Facing,
                        (RiverInfo.Decal.Height / 2 - RiverInfo.StartDepth) * RiverInfo.Decal.ScaleFactor[0]));
                      RiverA := VectorAdd(RiverA, VectorScale(RiverAcross,
                        RiverInfo.Decal.ScaleFactor[0] * RiverInfo.StartShift));
                      RiverB := VectorSubtract(Join, VectorScale(Facing,
                        (RiverInfo.Decal.Height / 2 - RiverInfo.EndDepth) * RiverInfo.Decal.ScaleFactor[0]));
                      RiverB := VectorAdd(RiverB, VectorScale(RiverAcross, RiverInfo.Decal.ScaleFactor[0] * RiverInfo.EndShift));
                      ReverseRiverA := VectorAdd(Join, VectorScale(Facing,
                        (RiverInfo.Decal.Height / 2 - RiverInfo.EndDepth) * RiverInfo.Decal.ScaleFactor[0]));
                      ReverseRiverA := VectorAdd(ReverseRiverA, VectorScale(RiverAcross,
                        RiverInfo.Decal.ScaleFactor[0] * RiverInfo.EndShift));
                      ReverseRiverB := VectorSubtract(Join, VectorScale(Facing,
                        (RiverInfo.Decal.Height / 2 - RiverInfo.StartDepth) * RiverInfo.Decal.ScaleFactor[0]));
                      ReverseRiverB := VectorAdd(ReverseRiverB, VectorScale(RiverAcross,
                        RiverInfo.Decal.ScaleFactor[0] * RiverInfo.StartShift));

                      Hit := LineIntersection(LineStart[0], LineStart[2], LineEnd[0], LineEnd[2],
                        RiverA[0], RiverA[2], RiverB[0], RiverB[2], X, Z);
                      if not Hit then
                        Hit := LineIntersection(LineStart[0], LineStart[2], LineEnd[0], LineEnd[2],
                          ReverseRiverA[0], ReverseRiverA[2], ReverseRiverB[0], ReverseRiverB[2], X, Z);
                    end
                    else Hit := False;
                    if not Hit then Continue;
                    if FRiverDecalSetList.IsStartRiverDecalInfo(RiverInfo) then Result := False;
                    if Abs(RiverInfo.StartShift - RiverInfo.EndShift) > TXGlobalMapGenerator(GlobalMapGen).RiverDecalCurve then
                      Result := False;
                    if Abs(VectorAngleCosine(VectorSubtract(RiverB, RiverA), VectorSubtract(LineStart, LineEnd))) >
                       Abs(Cos(OSWGeometry.DegToRad(TXProject(Project).GlobalMapGen.MinBridgeAngle))) then Result := False;
                    Subset := FRiverDecalSetList.GetRiverDecalSet(0).GetRiverDecalSubset(RiverSubsetIndex);
                    NewBridge := True;
                    NearestDistance := 3.4e38;
                    for K := 0 to TXGlobalMapGenerator(GlobalMapGen).BridgeInfoList.Count - 1 do
                      if TXGlobalMapGenerator(GlobalMapGen).BridgeInfoList.GetBridgeInfo(K).Decal = GetDecal(J) then
                      begin
                        NewBridge := False;
                        Break;
                      end;
                    if NewBridge and not TXGlobalMapGenerator(GlobalMapGen).BridgeInfoList.IsDecalInList(
                        GetDecal(J)) then
                    begin
                      FoundBridge := True;
                      Join := AffineVectorMake(X, RiverHeight, Z);
                      with TXGlobalMapGenerator(GlobalMapGen) do
                      begin
                        if BridgeInfoList.Count - 1 > LastBridgeIndex then
                          if VectorDistance2D(Join, BridgeInfoList.GetBridgeInfo(BridgeInfoList.Count - 1).Position) <
                            MinBridgeDistance then Result := False;
                        for GridX := 0 to BridgeInfoList.Count - 1 do
                          if VectorDistance2D(Join, BridgeInfoList.GetBridgeInfo(GridX).Position) < NearestDistance then
                            NearestDistance := VectorDistance2D(Join, BridgeInfoList.GetBridgeInfo(GridX).Position);
                        if NearestDistance < BridgeCollapseDist then Break;

                        Bridge := BridgeInfoList.AddBridgeInfo;
                        if not BridgeAdded then
                        begin
                          BridgeAdded := True;
                          BridgeInfo := Bridge;
                          if AllowBridge then
                          begin
                            Facing := VectorRotateAroundY(XVector,
                              OSWGeometry.DegToRad(GetDecal(J).GetTexRollAngle));
                            Bridge.Direction := Facing;
                          end
                          else Bridge.Direction := Heading;
                        end
                        else Bridge.Direction := Heading;
                        Facing := VectorRotateAroundY(XVector,
                          OSWGeometry.DegToRad(GetDecal(J).GetTexRollAngle));
                        Bridge.Direction := Facing;
                        Bridge.Position := Join;
                        Bridge.Decal := GetDecal(J);
                        Bridge.PlaceDecals := False;
                        Bridge.RiverSubsetIndex := FRiverDecalSetList.GetRiverDecalSet(0).IndexOf(Subset);
                        Bridge.BridgePatternIndex := GetRandomBridgeIndex(Subset);

                        if VectorDotProduct(Heading, Facing) > 0 then Heading := Facing
                        else Heading := VectorNegate(Facing);
                        Position := Join;
                        Position[1] := 0;
                        Position := VectorAdd(Position, VectorScale(Heading,
                          Subset.Bridges.GetBridgePatternFreq(Bridge.BridgePatternIndex).Size / 2));
                        CurrentInfo := Settings.EndDecalInfo;
                        Angle := GetAngleBetweenVectors(Heading, Decal.FDirection.AsAffineVector);
                        Decal := TXProject(Project).Map.DecalManager.AddNewDecal(CurrentInfo.Name);
                        Decal.SetScaleFactor(AffineVectorMake(Settings.Scale, Settings.Scale, 0));
                        Decal.FPosition.AsAffineVector := VectorSubtract(Position, VectorScale(Heading,
                          Subset.Bridges.GetBridgePatternFreq(Bridge.BridgePatternIndex).Size));
                        Decal.SetTexRollAngle(Angle);
                        Decal := TXProject(Project).Map.DecalManager.AddNewDecal(CurrentInfo.Name);
                        Decal.SetScaleFactor(AffineVectorMake(Settings.Scale, Settings.Scale, 0));
                        Decal.FPosition.AsAffineVector := Position;
                        Decal.SetTexRollAngle(Angle + 180);
                      end;
                      Break;
                    end;
                  end;
            end;
          end;

          if ModifyPatternMap then
            with TXProject(Project).GlobalMapGen do
            begin
              StartX := VectorSubtract(Position, VectorScale(Heading, Decal.ScaleFactor[0] * Decal.Height / 2))[0];
              EndX := VectorAdd(Position, VectorScale(Heading, Decal.ScaleFactor[0] * Decal.Height / 2))[0];
              StartZ := VectorSubtract(Position, VectorScale(Heading, Decal.ScaleFactor[0] * Decal.Height / 2))[2];
              EndZ := VectorAdd(Position, VectorScale(Heading, Decal.ScaleFactor[0] * Decal.Height / 2))[2];
              X := MinFloat(StartX, EndX);
              Z := MaxFloat(StartX, EndX);
              StartX := X;
              EndX := Z;
              X := MinFloat(StartZ, EndZ);
              Z := MaxFloat(StartZ, EndZ);
              StartZ := X;
              EndZ := Z;
              for J := OSWGeometry.Floor(StartX) to OSWGeometry.Floor(EndX) do
                for K := OSWGeometry.Floor(StartZ) to OSWGeometry.Floor(EndZ) do
                  if IsInRange(MapWidth div 2 + J, 0, MapWidth - 1) then
                    if IsInRange(MapHeight div 2 + K, 0, MapHeight - 1) and
                       (GetWaterMapValue(MapWidth div 2 + J, MapHeight div 2 + K) = True) then
                      Result := False;
            end;
          CurrentInfo.Decal := Decal;
          FPreviousDecalInfo := CurrentInfo;
          ReversePrevious := ReverseCurrent;
          Previous := Position;
          if PlaceCap and (CurrentInfo = Settings.EndDecalInfo) then Break;
          with Settings.EndDecalInfo do
            if (I = Points.Count - 2) and (Decal <> nil) then
            begin
              PlaceCap := Settings.Scale * Settings.CriticalDist + Settings.Scale * Decal.Height >
                VectorDistance2D(Position, Target);
              PlaceCap := PlaceCap or (Settings.Scale * FPreviousDecalInfo.Decal.Height > VectorDistance2D(Position, Target));
            end
            else if Settings.Scale * FPreviousDecalInfo.Decal.Height > VectorDistance2D(Previous, Target) then Break;
        end;
      end;
    end;
    FDecalList.Add(Decal);
    FDecalInfoList.Add(CurrentInfo);
    FSwitchedList.Add(Ord(ReverseCurrent));
  end;
end;

procedure TXDecalSetManager.BuildRiverConnections(Name: AnsiString; Points: TAffineVectorList;
  EndDecal: TXDecal; EndInfo: TXRiverDecalInfo; FirstIsStart, FirstIsDelta, LastIsStart,
  LastIsDelta, Switched, ModifyPatternMap: Boolean);
var
  Decal: TXDecal;
  Settings: TXRiverDecalSet;
  Subset, PreviousSubset: TXRiverDecalSubset;
  CurrentInfo: TXRiverDecalInfo;
  Transition: TXTransitionDecalInfo;
  I, J, UnusedIndex, StartColor, EndColor, GridZ: Integer;
  Radius, CX, CY, Passes, DX, DY: Integer;
  Offset, Target, Bisector, Edge, Join, Facing, Position, Heading, Previous, Across,
    TargetHeading: TAffineVector;
  StartX, EndX, StartZ, EndZ, Deflection, Angle, CurveRadius, TurnLimit, X, Z: Single;
  MinimumAngle, MaximumAngle, TargetAngle, LastTurn, Height, BaseHeight, Depth, Lowest: Single;
  ReverseCurrent, ReversePrevious, PlaceCap, TooSharp, RandomSelection: Boolean;


begin
  for I := Points.Count - 1 downto 1 do
    if VectorDistance2D(Points[I], Points[I - 1]) < XMath.Epsilon then Points.Delete(I);
  if Points.Count < 2 then Exit;
  Settings := RiverDecalSetList.GetRiverDecalSetByName(Name);
  if Settings = nil then Exit;
  StartColor := OSWGeometry.Round(Points[1][1]);
  Subset := Settings.GetRiverDecalSubsetByRiverColor(StartColor);
  if (Subset = nil) or (Subset.DecalInfos.Count = 0) then Exit;
  if (EndDecal = nil) or (EndInfo = nil) then
  begin
    Heading := VectorSubtract(Points[1], Points[0]);
    Heading[1] := 0;
    NormalizeVector(Heading);
    Across := VectorRotateAroundY(Heading, Pi * 0.5);
    if FirstIsStart then CurrentInfo := GetRandomRiverDecalInfo(Subset.StartDecalList)
    else if FirstIsDelta then CurrentInfo := GetRandomRiverDecalInfo(Subset.DeltaDecalList)
    else CurrentInfo := GetRandomRiverDecalInfo(Subset.DecalInfos);
    Decal := TXProject(Project).Map.DecalManager.AddNewDecal(CurrentInfo.Name);
    Position := VectorAdd(Points[0], VectorScale(Heading, Subset.Scale * CurrentInfo.Decal.Height / 2));
    Position[1] := 0;
    Previous := Position;
    Decal.SetScaleFactor(AffineVectorMake(Subset.Scale, Subset.Scale, 0));
    Decal.Position.AsAffineVector := Previous;
    X := Previous[0];
    Z := Previous[2];
    with TXGlobalMapGenerator(GlobalMapGen) do
    begin
      Depth := Subset.Scale * Decal.Height * RiverDepthFactor;
      BaseHeight := GetHeightData(MapWidth div 2 + OSWGeometry.Round(X), MapHeight div 2 + OSWGeometry.Round(Z)) - Depth;
    end;
    Decal.SetTexRollAngle(GetAngleBetweenVectors(Heading, Decal.FDirection.AsAffineVector));
    if FirstIsDelta then Decal.SetTexRollAngle(Decal.GetTexRollAngle + 180);
    ReversePrevious := False;
  end
  else
  begin
    CurrentInfo := EndInfo;
    Decal := EndDecal;
    ReversePrevious := Switched;
    X := EndDecal.Position.AsAffineVector[0];
    Z := EndDecal.Position.AsAffineVector[2];
    with TXGlobalMapGenerator(GlobalMapGen) do
    begin
      Depth := Subset.Scale * Decal.Height * RiverDepthFactor;
      BaseHeight := GetHeightData(MapWidth div 2 + OSWGeometry.Round(X), MapHeight div 2 + OSWGeometry.Round(Z)) - Depth;
    end;
    Previous := Decal.Position.AsAffineVector;
    Position := Previous;
    Heading := VectorRotateAroundY(Decal.FDirection.AsAffineVector, OSWGeometry.DegToRad(EndDecal.GetTexRollAngle));
    Heading[1] := 0;
    Bisector := VectorSubtract(Points[1], Previous);
    if Points.Count > 2 then
    begin
      Edge := VectorSubtract(Points[2], Points[1]);
      Bisector := VectorAdd(Bisector, Edge);
    end;
    Bisector[1] := 0;
    if VectorDotProduct(Heading, Bisector) < 0 then
    begin
      RotateVectorAroundY(Heading, Pi);
      ReversePrevious := not ReversePrevious;
    end;
    NormalizeVector(Heading);
    Across := VectorRotateAroundY(Heading, Pi * 0.5);
  end;
  DecalList.Clear;
  RiverDecalInfoList.Clear;
  SwitchedList.Clear;
  DecalList.Add(Decal);
  RiverDecalInfoList.Add(CurrentInfo);
  SwitchedList.Add(Ord(Switched));
  PrevDecalInfo := CurrentInfo;
  ReverseCurrent := False;
  PlaceCap := False;
  if ModifyPatternMap then
    with TXProject(Project).GlobalMapGen do
    begin
      StartX := VectorSubtract(Previous, VectorScale(Heading, Subset.Scale * Decal.Height / 2))[0];
      EndX := VectorAdd(Previous, VectorScale(Heading, Subset.Scale * Decal.Height / 2))[0];
      StartZ := VectorSubtract(Previous, VectorScale(Heading, Subset.Scale * Decal.Height / 2))[2];
      EndZ := VectorAdd(Previous, VectorScale(Heading, Subset.Scale * Decal.Height / 2))[2];
      X := MinFloat(StartX, EndX);
      Z := MaxFloat(StartX, EndX);
      StartX := X;
      EndX := Z;
      X := MinFloat(StartZ, EndZ);
      Z := MaxFloat(StartZ, EndZ);
      StartZ := X;
      EndZ := Z;
      for J := OSWGeometry.Floor(StartX) to OSWGeometry.Floor(EndX) do
        for GridZ := OSWGeometry.Floor(StartZ) to OSWGeometry.Floor(EndZ) do
          if IsInRange(MapWidth div 2 + J, 0, MapWidth - 1) and
             IsInRange(MapHeight div 2 + GridZ, 0, MapHeight - 1) then
            SetRiverMapValue(MapWidth div 2 + J, MapHeight div 2 + GridZ, Settings.IndexOf(Subset));
    end;
  RandomSelection := True;
  for I := 0 to Points.Count - 2 do
  begin
    PreviousSubset := Subset;
    Subset := Settings.GetRiverDecalSubsetByRiverColor(OSWGeometry.Round(Points[I + 1][1]));
    if Subset <> nil then
    begin
      Target := Points[I + 1];
      Target[1] := 0;
      LastTurn := 3.4e38;
      PlaceCap := False;
      if I > 0 then
      begin
        Bisector := VectorCombine(Previous, Target, 0.5, 0.5);
        Facing := VectorSubtract(Previous, Target);
        RotateVectorAroundY(Facing, Pi * 0.5);
        Edge := VectorSubtract(Previous, VectorScale(Heading,
          (PrevDecalInfo.Decal.Height / 2 - PrevDecalInfo.StartTurnDepth) * Decal.ScaleFactor[0]));
        if InfiniteLineIntersection(Bisector[0], Bisector[2], Bisector[0] + Facing[0], Bisector[2] + Facing[2],
           Edge[0], Edge[2], Edge[0] + Heading[2], Edge[2] - Heading[0], X, Z) then
        begin
          CurveRadius := Sqrt(Sqr(Previous[0] - X) + Sqr(Previous[2] - Z));
          TurnLimit := OSWGeometry.RadToDeg(SafeArcSinRatio(
            (PrevDecalInfo.Decal.Height / 2 - PrevDecalInfo.StartTurnDepth) * Decal.ScaleFactor[0], CurveRadius) * 2);
          if TurnLimit <= Subset.TurnStep then TurnLimit := Subset.TurnStep;
        end
        else TurnLimit := Subset.TurnStep;
      end
      else TurnLimit := 0;
      if (I = Points.Count - 2) or ((TurnLimit <= Subset.MaxTurnStep) and
         (VectorDistance2D(Previous, Points[I + 1]) < VectorDistance2D(Previous, Points[I + 2]))) then
      begin
        if (I = 0) and (EndDecal = nil) then NeedRotate := False
        else NeedRotate := True;
        while True do
        begin
          if Assigned(EndDecal) and (VectorDistance2D(Previous, Points[0]) < Subset.Scale * Subset.MergePointsDistance) then
          begin
            CurrentInfo := Subset.DecalInfos.GetMostFrequentDecalInfo;
            RandomSelection := False;
          end
          else if not PlaceCap then CurrentInfo := GetRandomRiverDecalInfo(Subset.DecalInfos)
          else
          begin
            if LastIsStart then CurrentInfo := GetRandomRiverDecalInfo(Subset.StartDecalList);
            if LastIsDelta then CurrentInfo := GetRandomRiverDecalInfo(Subset.DeltaDecalList);
          end;
          ReverseCurrent := False;
          if PlaceCap then NeedRotate := False;
          if (CurrentInfo <> nil) and (CurrentInfo.Decal <> nil) then
          begin
            if not NeedRotate then
            begin
              TargetHeading := VectorSubtract(Target, Previous);
              if (I = Points.Count - 2) and PlaceCap then
              begin
                if LastIsStart then ReverseCurrent := True
                else if LastIsDelta then ReverseCurrent := False;
              end
              else if CurrentInfo.Switch then
              begin
                if VectorCrossProduct(Heading, TargetHeading)[1] > 0 then ReverseCurrent := CurrentInfo.StartAngle >= CurrentInfo.EndAngle
                else ReverseCurrent := CurrentInfo.StartAngle < CurrentInfo.EndAngle;
              end
              else ReverseCurrent := False;
              Position := VectorAdd(Previous, VectorScale(Heading,
                (PrevDecalInfo.Decal.Height / 2 - PrevDecalInfo.GetSwitchedEndDepth(ReversePrevious)) * Decal.ScaleFactor[0]));
              Across := VectorRotateAroundY(Heading, Pi * 0.5);
              Position := VectorAdd(Position, VectorScale(Across,
                -Decal.ScaleFactor[0] * PrevDecalInfo.GetSwitchedEndShift(ReversePrevious)));
              Deflection := PrevDecalInfo.GetSwitchedEndAngle(ReversePrevious) - CurrentInfo.GetSwitchedStartAngle(ReverseCurrent);
              Angle := GetAngleBetweenVectors(Heading, TargetHeading) + Deflection;
              MinimumAngle := -CurrentInfo.MaxRandomAngle;
              MaximumAngle := CurrentInfo.MaxRandomAngle;
              TargetAngle := Angle;
              if IsInRange(TargetAngle, MinimumAngle, MaximumAngle) then
                Deflection := Deflection - CurrentInfo.MaxRandomAngle + 2 * Random * CurrentInfo.MaxRandomAngle
              else if TargetAngle < MinimumAngle then Deflection := Deflection + CurrentInfo.MaxRandomAngle
              else Deflection := Deflection - CurrentInfo.MaxRandomAngle;
              Deflection := OSWGeometry.DegToRad(Deflection);
              Facing := Heading;
              RotateVectorAroundY(Facing, Deflection);
              Heading := Facing;
              Across := VectorRotateAroundY(Heading, Pi * 0.5);
              Position := VectorAdd(Position, VectorScale(Heading,
                (CurrentInfo.Decal.Height / 2 - CurrentInfo.GetSwitchedStartDepth(ReverseCurrent)) * Subset.Scale));
              Position := VectorAdd(Position, VectorScale(Across,
                CurrentInfo.GetSwitchedStartShift(ReverseCurrent) * Subset.Scale));
            end
            else
            begin
              TargetHeading := VectorSubtract(Target, Previous);
              if (I = Points.Count - 2) and PlaceCap then
              begin
                if LastIsStart then ReverseCurrent := True
                else if LastIsDelta then ReverseCurrent := False;
              end
              else if CurrentInfo.Switch then
              begin
                if VectorCrossProduct(Heading, TargetHeading)[1] > 0 then ReverseCurrent := CurrentInfo.StartAngle >= CurrentInfo.EndAngle
                else ReverseCurrent := CurrentInfo.StartAngle < CurrentInfo.EndAngle;
              end
              else ReverseCurrent := False;
              Bisector := VectorCombine(Previous, Target, 0.5, 0.5);
              Facing := VectorSubtract(Previous, Target);
              RotateVectorAroundY(Facing, Pi * 0.5);
              Edge := VectorSubtract(Previous, VectorScale(Heading,
                (PrevDecalInfo.Decal.Height / 2 - PrevDecalInfo.StartTurnDepth) * Decal.ScaleFactor[0]));
              if InfiniteLineIntersection(Bisector[0], Bisector[2], Bisector[0] + Facing[0], Bisector[2] + Facing[2],
                 Edge[0], Edge[2], Edge[0] + Heading[2], Edge[2] - Heading[0], X, Z) then
              begin
                CurveRadius := Sqrt(Sqr(Previous[0] - X) + Sqr(Previous[2] - Z));
                TurnLimit := OSWGeometry.RadToDeg(SafeArcSinRatio(
                  (PrevDecalInfo.Decal.Height / 2 - PrevDecalInfo.StartTurnDepth) * Decal.ScaleFactor[0], CurveRadius) * 2);
                if TurnLimit <= Subset.TurnStep then TurnLimit := Subset.TurnStep;
              end
              else TurnLimit := Subset.TurnStep;
              Join := VectorAdd(Previous, VectorScale(Heading,
                (PrevDecalInfo.Decal.Height / 2 - PrevDecalInfo.GetSwitchedEndTurnDepth(ReversePrevious)) * Decal.ScaleFactor[0]));
              Join := VectorAdd(Join, VectorScale(Across,
                -Decal.ScaleFactor[0] * PrevDecalInfo.GetSwitchedEndTurnShift(ReversePrevious)));
              TargetHeading := VectorSubtract(Target, Join);
              NormalizeVector(TargetHeading);
              Deflection := GetAngleBetweenVectors(Heading, TargetHeading);
              Deflection := Abs(Deflection);
              if TurnLimit / 8 > Abs(LastTurn - Deflection) then
              begin
                // The river path keeps turning when the angle stabilizes.
              end;
              LastTurn := Deflection;
              if Deflection < XMath.Epsilon then NeedRotate := False;
              if Deflection > TurnLimit then Angle := TurnLimit
              else
              begin
                Angle := Deflection;
                NeedRotate := False;
              end;
              if VectorCrossProduct(TargetHeading, Heading)[1] > 0 then Angle := -Angle;
              Angle := PrevDecalInfo.GetSwitchedEndAngle(ReversePrevious) + Angle
                - CurrentInfo.GetSwitchedStartAngle(ReverseCurrent);
              Offset := VectorScale(Heading,
                (CurrentInfo.Decal.Height / 2 - CurrentInfo.GetSwitchedStartTurnDepth(ReverseCurrent)) * Subset.Scale);
              RotateVectorAroundY(Offset, OSWGeometry.DegToRad(Angle));
              Position := VectorAdd(Join, Offset);
              Heading := Offset;
              NormalizeVector(Heading);
              Across := VectorRotateAroundY(Heading, Pi * 0.5);
              Position := VectorAdd(Position, VectorScale(Across,
                CurrentInfo.GetSwitchedStartTurnShift(ReverseCurrent) * Subset.Scale));
            end;
            Decal := TXProject(Project).Map.DecalManager.AddNewDecal(CurrentInfo.Name);
            Decal.SetScaleFactor(AffineVectorMake(Subset.Scale, Subset.Scale, 0));
            Decal.Position.AsAffineVector := Position;
            PreviousSubset := Subset;
            X := Position[0];
            Z := Position[2];
            with TXGlobalMapGenerator(GlobalMapGen) do
            begin
              CX := MapWidth div 2 + OSWGeometry.Round(X);
              CY := MapHeight div 2 + OSWGeometry.Round(Z);
              Height := GetHeightData(CX, CY);
              Depth := Subset.Scale * Decal.Height * RiverDepthFactor;
              Radius := OSWGeometry.Round(Subset.Scale * Decal.Height * RiverPlateauFactor + RiverMinPlateauRadius);
              Lowest := 3.4E38;
              for DX := -Radius to Radius do
                for DY := -Radius to Radius do
                  if Lowest > GetHeightData(CX + DX, CY + DY) then
                    Lowest := GetHeightData(CX + DX, CY + DY);
              Lowest := Lowest - Depth;
              for DX := -Radius to Radius do
                for DY := -Radius to Radius do
                begin
                  Height := GetHeightData(CX + DX, CY + DY);
                  if (CX + DX >= 0) and (CX + DX < MapWidth) and (CY + DY >= 0) and (CY + DY < MapHeight) then
                    if OffsetMap[CX + DX, CY + DY] > Lowest - Height then
                      OffsetMap[CX + DX, CY + DY] := Lowest - Height;
                end;
              Radius := OSWGeometry.Round(Subset.Scale * Decal.Height * RiverSmRadiusFactor);
              Passes := OSWGeometry.Round(Subset.Scale * Decal.Height * RiverSmPassesFactor);
              for DX := 1 to Passes do SmoothFinalHeightMap(CX, CY, Radius);
            end;
            Facing := Heading;
            if ReverseCurrent then RotateVectorAroundY(Facing, Pi);
            Decal.SetTexRollAngle(GetAngleBetweenVectors(Facing, Decal.FDirection.AsAffineVector));
            if ModifyPatternMap then
              with TXProject(Project).GlobalMapGen do
              begin
                Join := VectorScale(Heading, Subset.Scale * Decal.Height / 2);
                StartX := VectorSubtract(Position, Join)[0];
                EndX := VectorAdd(Position, Join)[0];
                StartZ := VectorSubtract(Position, Join)[2];
                EndZ := VectorAdd(Position, Join)[2];
                X := MinFloat(StartX, EndX);
                Z := MaxFloat(StartX, EndX);
                StartX := X;
                EndX := Z;
                X := MinFloat(StartZ, EndZ);
                Z := MaxFloat(StartZ, EndZ);
                StartZ := X;
                EndZ := Z;
                for J := OSWGeometry.Floor(StartX) to OSWGeometry.Floor(EndX) do
                  for GridZ := OSWGeometry.Floor(StartZ) to OSWGeometry.Floor(EndZ) do
                    if IsInRange(MapWidth div 2 + J, 0, MapWidth - 1) and
                       IsInRange(MapHeight div 2 + GridZ, 0, MapHeight - 1) then
                      SetRiverMapValue(MapWidth div 2 + J, MapHeight div 2 + GridZ, Settings.IndexOf(Subset));
              end;
            TooSharp := False;
            Bisector := VectorSubtract(Target, Previous);
            Edge := VectorSubtract(Position, Previous);
            if VectorAngleCosine(Bisector, Edge) < Cos(OSWGeometry.DegToRad(Subset.CircularAngle)) then
              TooSharp := True;
            Previous := Position;
            PrevDecalInfo := CurrentInfo;
            ReversePrevious := ReverseCurrent;
            if TooSharp then Break;
            if PlaceCap then Break;
            if (VectorDistance2D(Previous, Target) < Subset.Scale * Subset.CriticalDist) or
               (VectorDistance2D(Previous, Target) <= Subset.Scale * PrevDecalInfo.Decal.Height) then
            begin
              if (I <> Points.Count - 2) or not (LastIsStart or LastIsDelta) then Break;
              PlaceCap := True;
            end;
          end;
        end;
      end;
      if (I < Points.Count - 2) and (OSWGeometry.Round(Points[I][1]) <> OSWGeometry.Round(Points[I + 1][1])) then
      begin
        StartX := VectorSubtract(Previous, VectorScale(Heading, Subset.Scale * Decal.Height / 2))[0];
        EndX := VectorAdd(Previous, VectorScale(Heading, Subset.Scale * Decal.Height / 2))[0];
        StartZ := VectorSubtract(Previous, VectorScale(Heading, Subset.Scale * Decal.Height / 2))[2];
        EndZ := VectorAdd(Previous, VectorScale(Heading, Subset.Scale * Decal.Height / 2))[2];
        X := MinFloat(StartX, EndX);
        Z := MaxFloat(StartX, EndX);
        StartX := X;
        EndX := Z;
        X := MinFloat(StartZ, EndZ);
        Z := MaxFloat(StartZ, EndZ);
        StartZ := X;
        EndZ := Z;
        with TXProject(Project).GlobalMapGen do
          for J := OSWGeometry.Floor(StartX) to OSWGeometry.Floor(EndX) do
            for GridZ := OSWGeometry.Floor(StartZ) to OSWGeometry.Floor(EndZ) do
              if IsInRange(MapWidth div 2 + J, 0, MapWidth - 1) and
                 IsInRange(MapHeight div 2 + GridZ, 0, MapHeight - 1) then
                SetRiverMapValue(MapWidth div 2 + J, MapHeight div 2 + GridZ, Settings.IndexOf(Subset));
        StartColor := OSWGeometry.Round(Points[I][1]);
        EndColor := OSWGeometry.Round(Points[I + 1][1]);
        Transition := nil;
        for J := 0 to Settings.Transitions.Count - 1 do
        begin
          if ((Settings.Transitions.GetTransitionDecalInfo(J).StartRiverColor = StartColor) and
              (Settings.Transitions.GetTransitionDecalInfo(J).EndRiverColor = EndColor)) or
             ((Settings.Transitions.GetTransitionDecalInfo(J).StartRiverColor = EndColor) and
              (Settings.Transitions.GetTransitionDecalInfo(J).EndRiverColor = StartColor)) then
          begin
            Transition := Settings.Transitions.GetTransitionDecalInfo(J);
            Break;
          end;
        end;
        if Transition = nil then RiverDecalInfoList.Add(CurrentInfo)
        else
        begin
          ReverseCurrent := Transition.StartRiverColor = EndColor;
          TargetHeading := VectorSubtract(Target, Previous);
          Position := VectorAdd(Previous, VectorScale(Heading,
            (PrevDecalInfo.Decal.Height / 2 - PrevDecalInfo.GetSwitchedEndDepth(ReversePrevious)) * Decal.ScaleFactor[0]));
          Deflection := PrevDecalInfo.GetSwitchedEndAngle(ReversePrevious) - Transition.GetSwitchedStartAngle(ReverseCurrent);
          Deflection := OSWGeometry.DegToRad(Deflection);
          Facing := Heading;
          RotateVectorAroundY(Facing, Deflection);
          Heading := Facing;
          Across := VectorRotateAroundY(Heading, Pi * 0.5);
          Position := VectorAdd(Position, VectorScale(Heading,
            (CurrentInfo.Decal.Height / 2 - CurrentInfo.GetSwitchedStartDepth(ReverseCurrent)) * Subset.Scale));
          Position := VectorAdd(Position, VectorScale(Across,
            CurrentInfo.GetSwitchedStartShift(ReverseCurrent) * Subset.Scale));
          Position := VectorAdd(Position, VectorScale(Across,
            -Decal.ScaleFactor[0] * PrevDecalInfo.GetSwitchedEndShift(ReversePrevious)));
          Decal := TXProject(Project).Map.DecalManager.AddNewDecal(Transition.Name);
          Decal.SetScaleFactor(AffineVectorMake(Transition.Scale, Transition.Scale, 0));
          Decal.Position.AsAffineVector := Position;
          if VectorDistance2D(Decal.Position.AsAffineVector, Points[I]) <
             VectorDistance2D(TXDecal(DecalList[DecalList.Count - 1]).Position.AsAffineVector, Points[I]) then
          begin
            DecalList.Delete(DecalList.Count - 1);
            SwitchedList.Delete(SwitchedList.Count - 1);
            DecalList.Add(Decal);
            SwitchedList.Add(Ord(ReverseCurrent));
          end;
          X := Position[0];
          Z := Position[2];
          with TXGlobalMapGenerator(GlobalMapGen) do
          begin
            CX := MapWidth div 2 + OSWGeometry.Round(X);
            CY := MapHeight div 2 + OSWGeometry.Round(Z);
            Height := GetHeightData(CX, CY);
            Depth := Subset.Scale * Decal.Height * TXGlobalMapGenerator(Self.GlobalMapGen).RiverDepthFactor;
            Radius := OSWGeometry.Round(Subset.Scale * Decal.Height * RiverPlateauFactor + RiverMinPlateauRadius);
            Lowest := 3.4E38;
            for DX := -Radius to Radius do
              for DY := -Radius to Radius do
                if Lowest > GetHeightData(CX + DX, CY + DY) then
                  Lowest := GetHeightData(CX + DX, CY + DY);
            Lowest := Lowest - Depth;
            for DX := -Radius to Radius do
              for DY := -Radius to Radius do
              begin
                Height := GetHeightData(CX + DX, CY + DY);
                if (CX + DX >= 0) and (CX + DX < MapWidth) and (CY + DY >= 0) and (CY + DY < MapHeight) then
                  if OffsetMap[CX + DX, CY + DY] > Lowest - Height then
                    OffsetMap[CX + DX, CY + DY] := Lowest - Height;
              end;
            Radius := OSWGeometry.Round(Subset.Scale * Decal.Height * RiverSmRadiusFactor);
            Passes := OSWGeometry.Round(Subset.Scale * Decal.Height * RiverSmPassesFactor);
            for DX := 1 to Passes do SmoothFinalHeightMap(CX, CY, Radius);
          end;
          Facing := Heading;
          if ReverseCurrent then RotateVectorAroundY(Facing, Pi);
          Decal.SetTexRollAngle(GetAngleBetweenVectors(Facing, Decal.FDirection.AsAffineVector));
          Previous := Position;
          PrevDecalInfo := Transition;
          ReversePrevious := ReverseCurrent;
          RiverDecalInfoList.Add(Transition);
          StartX := VectorSubtract(Previous, VectorScale(Heading, Subset.Scale * Decal.Height / 2))[0];
          EndX := VectorAdd(Previous, VectorScale(Heading, Subset.Scale * Decal.Height / 2))[0];
          StartZ := VectorSubtract(Previous, VectorScale(Heading, Subset.Scale * Decal.Height / 2))[2];
          EndZ := VectorAdd(Previous, VectorScale(Heading, Subset.Scale * Decal.Height / 2))[2];
          X := MinFloat(StartX, EndX);
          Z := MaxFloat(StartX, EndX);
          StartX := X;
          EndX := Z;
          X := MinFloat(StartZ, EndZ);
          Z := MaxFloat(StartZ, EndZ);
          StartZ := X;
          EndZ := Z;
          with TXProject(Project).GlobalMapGen do
            for J := OSWGeometry.Floor(StartX) to OSWGeometry.Floor(EndX) do
              for GridZ := OSWGeometry.Floor(StartZ) to OSWGeometry.Floor(EndZ) do
                if IsInRange(MapWidth div 2 + J, 0, MapWidth - 1) and
                   IsInRange(MapHeight div 2 + GridZ, 0, MapHeight - 1) then
                  SetRiverMapValue(MapWidth div 2 + J, MapHeight div 2 + GridZ, Settings.IndexOf(Subset));
        end;
      end
      else RiverDecalInfoList.Add(CurrentInfo);
      DecalList.Add(Decal);
      SwitchedList.Add(Ord(ReverseCurrent));
    end;
  end;
end;

{ @routine $809634 TXDecalSetManager_Random }
function TXDecalSetManager.Random: Single;
begin
  if FProject <> nil then
  begin
    TXProject(FProject).GlobalMapGen.Seed := (64525 * TXProject(FProject).GlobalMapGen.Seed + 1013904223) mod 4294967296;
    Result := TXProject(FProject).GlobalMapGen.Seed / 4294967296;
  end
  else
  begin
    FRandomSeed := (64525 * FRandomSeed + 1013904223) mod 4294967296;
    Result := FRandomSeed / 4294967296;
  end;
end;
{ @end $809634 }

{ @routine $8096DC TXDecalSetManager_RandomIndex }
function TXDecalSetManager.Random(Count: Integer): Integer; // @identity RandomIndex
begin
  Result := OSWGeometry.Trunc(Random * Count);
end;
{ @end $8096DC }

// @unit-initialization $809734
// @unit-finalization $809704
initialization
end.
