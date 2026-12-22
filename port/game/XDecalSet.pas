unit XDecalSet;
{$I oc3.inc}
{$Q-}{$R-}

{ Decal sets (native unit XDecalSet, 0x008062B0..0x0080973B): the decal infos of a decal set (shift/depth/angle
  ranges, frequency), the decal set and river decal set lists read from their parser files, and the decal set
  manager that lays decals along a polyline (roads/rivers of the map generator). Every routine was translated from
  the disassembly of the game executable; this repository's decomp/ recovery bodies were used as hints only.
  Instance sizes from the native VMTs: TXDecalInfo $40 (= TXRiverDecalInfo), TXTransitionDecalInfo $4C,
  TXDecalInfoList/TXRiverDecalInfoList/TXTransitionDecalSet $1C, TXDecalSet $34, TXDecalSetList $30,
  TXRiverDecalSubset $3C, TXRiverDecalSet $24, TXRiverDecalSetList $20, TXDecalSetManager $40. Nothing here is
  streamed in binary form (parser files only). The random key of 0x809634 is a 64-bit linear congruential
  generator (lockstep: kept exactly). }

interface

uses
  Classes, SysUtils, OSWVectorTypes, OSWPersistentClasses, OSWVectorLists, OSWSerializer, XDecal;

type
  TXDecalInfo = class(TObject)
  public
    FName: String;                               { 04 }
    FTag: TXDecal;                               { 08 decal of the decal library named FName (resolved after load) }
    FStartShift: Single;                         { 0C }
    FEndShift: Single;                           { 10 }
    FStartDepth: Single;                         { 14 }
    FEndDepth: Single;                           { 18 }
    FStartTurnShift: Single;                     { 1C }
    FEndTurnShift: Single;                       { 20 }
    FStartTurnDepth: Single;                     { 24 }
    FEndTurnDepth: Single;                       { 28 }
    FStartAngle: Single;                         { 2C }
    FEndAngle: Single;                           { 30 }
    FMaxRandomAngle: Single;                     { 34 }
    FSwitch: Boolean;                            { 38 }
    FFrequency: Single;                          { 3C }
    constructor Create; virtual;                                     { slot 0, 0x8062B0 }
    destructor Sub_00806330; virtual;                                { slot 1: clears FTag, destroys }
    procedure Sub_0080635C(Node: TOSWParserStruct); virtual;         { slot 2 LoadFromStruct }
    procedure Sub_008065D8(Node: TOSWParserStruct); virtual;         { slot 3 SaveToStruct }
    function Sub_008067E0(Flip: Boolean): Single;                    { StartShift / -EndShift }
    function Sub_008067FC(Flip: Boolean): Single;                    { EndShift / -StartShift }
    function Sub_00806818(Flip: Boolean): Single;                    { StartDepth / EndDepth }
    function Sub_00806830(Flip: Boolean): Single;                    { EndDepth / StartDepth }
    function Sub_00806848(Flip: Boolean): Single;                    { StartTurnShift / -EndTurnShift }
    function Sub_00806864(Flip: Boolean): Single;                    { EndTurnShift / -StartTurnShift }
    function Sub_00806880(Flip: Boolean): Single;                    { StartTurnDepth / EndTurnDepth }
    function Sub_00806898(Flip: Boolean): Single;                    { EndTurnDepth / StartTurnDepth }
    function Sub_008068B0(Flip: Boolean): Single;                    { StartAngle / EndAngle }
    function Sub_008068C8(Flip: Boolean): Single;                    { EndAngle / StartAngle }
  end;

  TXRiverDecalInfo = class(TXDecalInfo)
  public
    constructor Create; override;                                    { 0x807068 }
    destructor Sub_00806330; override;                               { 0x8070A0 }
    procedure Sub_0080635C(Node: TOSWParserStruct); override;        { 0x8070C8 }
    procedure Sub_008065D8(Node: TOSWParserStruct); override;        { 0x8070D0 }
  end;

  TXTransitionDecalInfo = class(TXRiverDecalInfo)
  public
    FScale: Single;                              { 40 }
    FStartRiverColor: Integer;                   { 44 }
    FEndRiverColor: Integer;                     { 48 }
    constructor Create; override;                                    { 0x807D74 }
    destructor Sub_00806330; override;                               { 0x807DBC }
    procedure Sub_00807DE4(Node: TOSWParserStruct);                  { load }
  end;

  TXDecalInfoList = class(TPersistentObjectList)
  public
    destructor Destroy; override;                                    { 0x8068E0 }
    function Sub_00806914(Index: Integer): TXDecalInfo;              { item or nil }
    function Sub_00806938: TXDecalInfo;                              { Add }
    procedure Sub_00806958(Node: TOSWParserStruct);                  { load (one info per child) }
  end;

  TXRiverDecalInfoList = class(TXDecalInfoList)
  public
    constructor Create; override;                                    { 0x8070D8 }
    destructor Destroy; override;                                    { 0x807110 }
    function Sub_0080713C(Index: Integer): TXRiverDecalInfo;         { item or nil }
    function Sub_00807160: TXRiverDecalInfo;                         { Add }
    procedure Sub_00807180(Node: TOSWParserStruct);                  { load }
  end;

  TXTransitionDecalSet = class(TPersistentObjectList)
  public
    destructor Destroy; override;                                    { 0x8080E8 }
    function Sub_00808114(Index: Integer): TXTransitionDecalInfo;    { item or nil }
    function Sub_00808138: TXTransitionDecalInfo;                    { Add }
  end;

  TXDecalSet = class(TObject)
  public
    FName: String;                               { 04 }
    FCriticalDist: Single;                       { 08 }
    FTurnStep: Single;                           { 0C }
    FMaxTurnStep: Single;                        { 10 }
    FScale: Single;                              { 14 }
    FCircularAngle: Single;                      { 18 }
    FBreakLineDist: Single;                      { 1C }
    FBreakLineShift: Single;                     { 20 }
    FStraightDist: Single;                       { 24 }
    FMaxConnectAngle: Single;                    { 28 }
    FDecalInfos: TXDecalInfoList;                { 2C }
    FEndDecalInfo: TXDecalInfo;                  { 30 }
    constructor Create;                                              { 0x8069A8 }
    procedure Sub_00806A38(Node: TOSWParserStruct);                  { load }
    property FField04: String read FName write FName;                { s10c: alias used by XMapGenerator }
  end;

  TXDecalSetList = class(TPersistentObjectList)
  public
    FProject: TObject;                           { 1C TXProject }
    FPrevDecalInfo: TXDecalInfo;                 { 20 }
    FNeedRotate: Boolean;                        { 24 }
    FRandKey: Int64;                             { 28 }
    constructor Create; override;                                    { 0x806C74 }
    destructor Destroy; override;                                    { 0x806CC8 }
    function Sub_00806CFC(Index: Integer): TXDecalSet;               { item or nil }
    function Sub_00806D20: TXDecalSet;                               { Add }
    function Sub_00806D40(AName: String): TXDecalSet;                { find by name (SameText) }
    procedure Sub_00806DC0(const FileName: String);                  { load the file }
    procedure Sub_00806E20(Stream: TStream);                         { load the stream }
    procedure Sub_00806EE4;                                          { resolve the decals of the infos }
    procedure Sub_00807060;
  published
    property Project: TObject read FProject write FProject;
    property PrevDecalInfo: TXDecalInfo read FPrevDecalInfo write FPrevDecalInfo;
    property NeedRotate: Boolean read FNeedRotate write FNeedRotate;
    property RandKey: Int64 read FRandKey write FRandKey;
  end;

  TXRiverDecalSubset = class(TObject)
  public
    FName: String;                               { 04 }
    FCriticalDist: Single;                       { 08 }
    FTurnStep: Single;                           { 0C }
    FMaxTurnStep: Single;                        { 10 }
    FScale: Single;                              { 14 }
    FCircularAngle: Single;                      { 18 }
    FMergePointsDistance: Single;                { 1C }
    FRiverColor: Integer;                        { 20 }
    FDecalInfos: TXRiverDecalInfoList;           { 24 }
    FStartRiverColor: Integer;                   { 28 }
    FStartDecalList: TXRiverDecalInfoList;       { 2C }
    FDeltaRiverColor: Integer;                   { 30 }
    FDeltaDecalList: TXRiverDecalInfoList;       { 34 }
    FBridges: TPersistentObjectList;             { 38 TXBridgePatternFreqs }
    constructor Create;                                              { 0x8071D0 }
    procedure Sub_00807280(Node: TOSWParserStruct);                  { load }
  end;

  TXRiverDecalSet = class(TPersistentObjectList)
  public
    FName: String;                               { 1C }
    FTransitionDecals: TXTransitionDecalSet;     { 20 }
    constructor Create; override;                                    { 0x8076B0 }
    destructor Destroy; override;                                    { 0x8076FC }
    function Sub_00807730(Index: Integer): TXRiverDecalSubset;       { item or nil }
    function Sub_00807754: TXRiverDecalSubset;                       { Add }
    procedure Sub_00807774(Node: TOSWParserStruct);                  { load }
  published
    property Name: String read FName write FName;
    property TransitionDecals: TXTransitionDecalSet read FTransitionDecals write FTransitionDecals;
  end;

  TXRiverDecalSetList = class(TPersistentObjectList)
  public
    FProject: TObject;                           { 1C TXProject }
    constructor Create; override;                                    { 0x8078D4 }
    destructor Destroy; override;                                    { 0x807910 }
    function Sub_0080793C(Index: Integer): TXRiverDecalSet;          { item or nil }
    function Sub_00807960: TXRiverDecalSet;                          { Add }
    procedure Sub_00807980(const FileName: String);                  { load the file }
    procedure Sub_008079E0(Stream: TStream);                         { load the stream }
    procedure Sub_00807AA8;                                          { resolve the decals }
  published
    property Project: TObject read FProject write FProject;
  end;

  TXDecalSetManager = class(TObject)
  public
    FProject: TObject;                           { 04 TXProject }
    FPrevDecalInfo: TXDecalInfo;                 { 08 }
    FNeedRotate: Boolean;                        { 0C }
    FDecalList: TPersistentObjectList;           { 10 decals laid by the last Sub_00808580 }
    FDecalInfoList: TPersistentObjectList;       { 14 their infos }
    FRiverDecalInfoList: TPersistentObjectList;  { 18 }
    FSwitchedList: TIntegerList;                 { 1C their switch flags }
    FDecalSetList: TXDecalSetList;               { 20 }
    FRiverDecalSetList: TXRiverDecalSetList;     { 24 }
    FGlobalMapGen: TObject;                      { 28 }
    FBridgeAdded: Boolean;                       { 2C }
    FBridgeInfo: TObject;                        { 30 }
    FRandKey: Int64;                             { 38 }
    constructor Create;                                              { 0x808158 }
    destructor Destroy; override;                                    { 0x80820C }
    procedure SetProject(Value: TObject);                            { 0x808264 }
    function Sub_0080827C(DecalSet: TXDecalSet): TXDecalInfo;        { random info by frequency }
    procedure Sub_00808370(DecalSet: TXDecalSet; var List: TAffineVectorList); { break long segments }
    procedure Sub_00808580(AName: String; List: TAffineVectorList; ADecal: TXDecal; AInfo: TXDecalInfo;
      ASwitched: Boolean; AModifyPattern: Boolean);                  { lay the decals along a polyline }
    function Sub_00809634: Single;                                   { random in [0, 1) }
    function Sub_008096DC(N: Integer): Integer;                      { random integer below N }
  end;

implementation

uses
  OC3Random, OSWGeometry, OSWApplicationFileIO, OSWMisc, XMath, XPatternFreqs, XProject, XMap, XResource,
  XGlobalMap, debug;

const
  cHalfPi: Single = 1.5707963267948966;          { $3FC90FDB }
  cPi: Single = 3.1415926535897932;              { $40490FDB }
  cEightPi: Extended = 25.132741228718345908;    { 0x809628 }
  cXMathEpsilon: Single = 1e-5;                  { 0x8F5CC4, the XMath constant (implementation-private there) }

{ TXDecalInfo }

constructor TXDecalInfo.Create;
begin
  inherited Create;
  FName := '';
  FTag := nil;
  FStartShift := 0;
  FEndShift := 0;
  FStartDepth := 0;
  FEndDepth := 0;
  FStartTurnShift := 0;
  FEndTurnShift := 0;
  FStartTurnDepth := 0;
  FEndTurnDepth := 0;
  FStartAngle := 0;
  FEndAngle := 0;
  FMaxRandomAngle := 0;
  FSwitch := False;
end;

destructor TXDecalInfo.Sub_00806330;
begin
  FTag := nil;
  inherited Destroy;
end;

procedure TXDecalInfo.Sub_0080635C(Node: TOSWParserStruct);
begin
  if Node <> nil then
  begin
    FName := Node.Sub_00896BAC('Name', FName);
    FStartShift := Node.Sub_00896B1C('StartShift', FStartShift);
    FEndShift := Node.Sub_00896B1C('EndShift', FEndShift);
    FStartDepth := Node.Sub_00896B1C('StartDepth', FStartDepth);
    FEndDepth := Node.Sub_00896B1C('EndDepth', FEndDepth);
    FStartTurnShift := Node.Sub_00896B1C('StartTurnShift', FStartTurnShift);
    FEndTurnShift := Node.Sub_00896B1C('EndTurnShift', FEndTurnShift);
    FStartTurnDepth := Node.Sub_00896B1C('StartTurnDepth', FStartTurnDepth);
    FEndTurnDepth := Node.Sub_00896B1C('EndTurnDepth', FEndTurnDepth);
    FStartAngle := Node.Sub_00896B1C('StartAngle', FStartAngle);
    FEndAngle := Node.Sub_00896B1C('EndAngle', FEndAngle);
    FMaxRandomAngle := Node.Sub_00896B1C('MaxRandomAngle', FMaxRandomAngle);
    FSwitch := Node.Sub_008967B4('Switch', FSwitch);
    FFrequency := Node.Sub_00896B1C('Frequency', FFrequency);
  end;
end;

procedure TXDecalInfo.Sub_008065D8(Node: TOSWParserStruct);
begin
  if Node <> nil then
  begin
    Node.Sub_008971C4('Name', FName);
    Node.Sub_0089713C('StartShift', FStartShift);
    Node.Sub_0089713C('EndShift', FEndShift);
    Node.Sub_0089713C('StartDepth', FStartDepth);
    Node.Sub_0089713C('EndDepth', FEndDepth);
    Node.Sub_0089713C('StartTurnShift', FStartTurnShift);
    Node.Sub_0089713C('EndTurnShift', FEndTurnShift);
    Node.Sub_0089713C('StartTurnDepth', FStartTurnDepth);
    Node.Sub_0089713C('EndTurnDepth', FEndTurnDepth);
    Node.Sub_0089713C('StartAngle', FStartAngle);
    Node.Sub_0089713C('EndAngle', FEndAngle);
    Node.Sub_0089713C('MaxRandomAngle', FMaxRandomAngle);
    Node.Sub_00896E90('Switch', FSwitch);
    Node.Sub_0089713C('Frequency', FFrequency);
  end;
end;

function TXDecalInfo.Sub_008067E0(Flip: Boolean): Single;
begin
  if not Flip then Result := FStartShift else Result := -FEndShift;
end;

function TXDecalInfo.Sub_008067FC(Flip: Boolean): Single;
begin
  if not Flip then Result := FEndShift else Result := -FStartShift;
end;

function TXDecalInfo.Sub_00806818(Flip: Boolean): Single;
begin
  if not Flip then Result := FStartDepth else Result := FEndDepth;
end;

function TXDecalInfo.Sub_00806830(Flip: Boolean): Single;
begin
  if not Flip then Result := FEndDepth else Result := FStartDepth;
end;

function TXDecalInfo.Sub_00806848(Flip: Boolean): Single;
begin
  if not Flip then Result := FStartTurnShift else Result := -FEndTurnShift;
end;

function TXDecalInfo.Sub_00806864(Flip: Boolean): Single;
begin
  if not Flip then Result := FEndTurnShift else Result := -FStartTurnShift;
end;

function TXDecalInfo.Sub_00806880(Flip: Boolean): Single;
begin
  if not Flip then Result := FStartTurnDepth else Result := FEndTurnDepth;
end;

function TXDecalInfo.Sub_00806898(Flip: Boolean): Single;
begin
  if not Flip then Result := FEndTurnDepth else Result := FStartTurnDepth;
end;

function TXDecalInfo.Sub_008068B0(Flip: Boolean): Single;
begin
  if not Flip then Result := FStartAngle else Result := FEndAngle;
end;

function TXDecalInfo.Sub_008068C8(Flip: Boolean): Single;
begin
  if not Flip then Result := FEndAngle else Result := FStartAngle;
end;

{ TXRiverDecalInfo }

constructor TXRiverDecalInfo.Create;
begin
  inherited Create;
end;

destructor TXRiverDecalInfo.Sub_00806330;
begin
  inherited Sub_00806330;
end;

procedure TXRiverDecalInfo.Sub_0080635C(Node: TOSWParserStruct);
begin
  inherited Sub_0080635C(Node);
end;

procedure TXRiverDecalInfo.Sub_008065D8(Node: TOSWParserStruct);
begin
  inherited Sub_008065D8(Node);
end;

{ TXTransitionDecalInfo }

constructor TXTransitionDecalInfo.Create;
begin
  inherited Create;
  FScale := 1.0;
  FStartRiverColor := 0;
  FEndRiverColor := 0;
end;

destructor TXTransitionDecalInfo.Sub_00806330;
begin
  inherited Sub_00806330;
end;

function RiverColor(Node: TOSWParserStruct; const Prefix: String): Integer;
var
  R, G, B: Integer;
begin
  R := Node.Sub_00896A8C(Prefix + '.Red', 0);
  G := Node.Sub_00896A8C(Prefix + '.Green', 0);
  B := Node.Sub_00896A8C(Prefix + '.Blue', 0);
  Result := R + G shl 8 + B shl 16;
end;

procedure TXTransitionDecalInfo.Sub_00807DE4(Node: TOSWParserStruct);
begin
  if Node <> nil then
  begin
    FName := Node.Sub_00896BAC('Name', FName);
    FStartShift := Node.Sub_00896B1C('StartShift', FStartShift);
    FEndShift := Node.Sub_00896B1C('EndShift', FEndShift);
    FStartDepth := Node.Sub_00896B1C('StartDepth', FStartDepth);
    FEndDepth := Node.Sub_00896B1C('EndDepth', FEndDepth);
    FStartAngle := Node.Sub_00896B1C('StartAngle', FStartAngle);
    FEndAngle := Node.Sub_00896B1C('EndAngle', FEndAngle);
    FMaxRandomAngle := Node.Sub_00896B1C('MaxRandomAngle', FMaxRandomAngle);
    FSwitch := Node.Sub_008967B4('Switch', FSwitch);
    FScale := Node.Sub_00896B1C('Scale', FScale);
    FStartRiverColor := RiverColor(Node, 'StartRiverColor');
    FEndRiverColor := RiverColor(Node, 'EndRiverColor');
  end;
end;

{ TXDecalInfoList }

destructor TXDecalInfoList.Destroy;
begin
  Clean;
  Clear;
  inherited Destroy;
end;

function TXDecalInfoList.Sub_00806914(Index: Integer): TXDecalInfo;
begin
  if (Index > -1) and (Index < FCount) then
    Result := TXDecalInfo(Sub_0089DF30(Index))
  else
    Result := nil;
end;

function TXDecalInfoList.Sub_00806938: TXDecalInfo;
begin
  Result := TXDecalInfo.Create;
  Sub_0089DD90(Result);
end;

procedure TXDecalInfoList.Sub_00806958(Node: TOSWParserStruct);
var
  I: Integer;
  Info: TXDecalInfo;
begin
  if Node <> nil then
  begin
    Clean;
    for I := 0 to Node.Sub_008959B0 - 1 do
    begin
      Info := Sub_00806938;
      Info.Sub_0080635C(Node.Sub_00895D5C(I));
    end;
  end;
end;

{ TXRiverDecalInfoList }

constructor TXRiverDecalInfoList.Create;
begin
  inherited Create;
end;

destructor TXRiverDecalInfoList.Destroy;
begin
  Clean;
  inherited Destroy;
end;

function TXRiverDecalInfoList.Sub_0080713C(Index: Integer): TXRiverDecalInfo;
begin
  if (Index > -1) and (Index < FCount) then
    Result := TXRiverDecalInfo(Sub_00806914(Index))
  else
    Result := nil;
end;

function TXRiverDecalInfoList.Sub_00807160: TXRiverDecalInfo;
begin
  Result := TXRiverDecalInfo.Create;
  Sub_0089DD90(Result);
end;

procedure TXRiverDecalInfoList.Sub_00807180(Node: TOSWParserStruct);
var
  I: Integer;
  Info: TXRiverDecalInfo;
begin
  if Node <> nil then
  begin
    Clean;
    for I := 0 to Node.Sub_008959B0 - 1 do
    begin
      Info := Sub_00807160;
      Info.Sub_0080635C(Node.Sub_00895D5C(I));
    end;
  end;
end;

{ TXTransitionDecalSet }

destructor TXTransitionDecalSet.Destroy;
begin
  Clean;
  inherited Destroy;
end;

function TXTransitionDecalSet.Sub_00808114(Index: Integer): TXTransitionDecalInfo;
begin
  if (Index > -1) and (Index < FCount) then
    Result := TXTransitionDecalInfo(Sub_0089DF30(Index))
  else
    Result := nil;
end;

function TXTransitionDecalSet.Sub_00808138: TXTransitionDecalInfo;
begin
  Result := TXTransitionDecalInfo.Create;
  Sub_0089DD90(Result);
end;

{ TXDecalSet }

constructor TXDecalSet.Create;
begin
  inherited Create;
  FName := '';
  FCriticalDist := 0;
  FTurnStep := 0;
  FMaxTurnStep := 0;
  FScale := 1.0;
  FCircularAngle := 180.0;
  PCardinal(@FBreakLineDist)^ := $7F7FC99E;     { 3.4E38 }
  FBreakLineShift := 0;
  FStraightDist := 0;
  FMaxConnectAngle := 0;
  FDecalInfos := TXDecalInfoList.Create;
  FEndDecalInfo := TXDecalInfo.Create;
end;

procedure TXDecalSet.Sub_00806A38(Node: TOSWParserStruct);
begin
  if Node <> nil then
  begin
    FName := Node.Sub_00896BAC('Name', FName);
    FCriticalDist := Node.Sub_00896B1C('CriticalDist', FCriticalDist);
    FTurnStep := Node.Sub_00896B1C('TurnStep', FTurnStep);
    FMaxTurnStep := Node.Sub_00896B1C('MaxTurnStep', FMaxTurnStep);
    FScale := Node.Sub_00896B1C('Scale', FScale);
    FCircularAngle := Node.Sub_00896B1C('CircularAngle', FCircularAngle);
    FBreakLineDist := Node.Sub_00896B1C('BreakLineDist', FBreakLineDist);
    FBreakLineShift := Node.Sub_00896B1C('BreakLineShift', FBreakLineShift);
    FStraightDist := Node.Sub_00896B1C('StraightDist', FStraightDist);
    FMaxConnectAngle := Node.Sub_00896B1C('MaxConnectAngle', FMaxConnectAngle);
    FDecalInfos.Sub_00806958(Node.Sub_008959F8('DecalInfos'));
    FEndDecalInfo.Sub_0080635C(Node.Sub_008959F8('EndDecalInfo'));
  end;
end;

{ TXDecalSetList }

constructor TXDecalSetList.Create;
begin
  inherited Create;
  FProject := nil;
  FPrevDecalInfo := nil;
  FNeedRotate := False;
  FRandKey := Random($7FFFFFFF);
end;

destructor TXDecalSetList.Destroy;
begin
  Clean;
  Clear;
  inherited Destroy;
end;

function TXDecalSetList.Sub_00806CFC(Index: Integer): TXDecalSet;
begin
  if (Index > -1) and (Index < FCount) then
    Result := TXDecalSet(Sub_0089DF30(Index))
  else
    Result := nil;
end;

function TXDecalSetList.Sub_00806D20: TXDecalSet;
begin
  Result := TXDecalSet.Create;
  Sub_0089DD90(Result);
end;

function TXDecalSetList.Sub_00806D40(AName: String): TXDecalSet;
var
  I: Integer;
begin
  for I := 0 to FCount - 1 do
    if SameText(Sub_00806CFC(I).FName, AName) then
    begin
      Result := Sub_00806CFC(I);
      Exit;
    end;
  Result := nil;
end;

procedure TXDecalSetList.Sub_00806DC0(const FileName: String);
var
  S: TStream;
begin
  if OSWApplicationFileIO.Sub_004C3618(FileName) then
  begin
    S := OSWApplicationFileIO.Sub_004C32FC(FileName, $20, False);
    try
      Sub_00806E20(S);
    finally
      S.Free;
    end;
  end;
end;

procedure TXDecalSetList.Sub_00806E20(Stream: TStream);
var
  P: TOSWParserEx;
  Root, L: TOSWParserStruct;
  I: Integer;
  DS: TXDecalSet;
begin
  if Stream <> nil then
  begin
    P := TOSWParserEx.Create;
    P.Sub_0089917C(Stream);
    Root := P.Sub_008990A4(0);
    if Root = nil then
    begin
      P.Free;
      Exit;
    end;
    Clean;
    L := Root.Sub_008959F8('DecalSetList');
    for I := 0 to L.Sub_008959B0 - 1 do
    begin
      DS := Sub_00806D20;
      DS.Sub_00806A38(L.Sub_00895D5C(I));
    end;
    P.Free;
    Sub_00807060;
  end;
end;

function DecalCollection(Project: TObject): TXDecalCollection; inline;
begin
  Result := TXProject(Project).FResource.FDecalCollection;
end;

procedure TXDecalSetList.Sub_00806EE4;
var
  I, J: Integer;
  DS: TXDecalSet;
begin
  for I := 0 to FCount - 1 do
    for J := 0 to Sub_00806CFC(I).FDecalInfos.FCount - 1 do
    begin
      DS := Sub_00806CFC(I);
      DS.FDecalInfos.Sub_00806914(J).FTag :=
        DecalCollection(FProject).Sub_0080BF3C(DS.FDecalInfos.Sub_00806914(J).FName);
      if DS.FDecalInfos.Sub_00806914(J).FTag = nil then
        debug.Sub_008CEBEC('Decal ' + DS.FDecalInfos.Sub_00806914(J).FName + ' doesn''t exist!');
      { the end decal is resolved inside the loop over the infos, as in the original }
      DS.FEndDecalInfo.FTag := DecalCollection(FProject).Sub_0080BF3C(DS.FEndDecalInfo.FName);
      if DS.FEndDecalInfo.FTag = nil then
        debug.Sub_008CEBEC('Decal ' + DS.FEndDecalInfo.FName + ' doesn''t exist!');
    end;
end;

procedure TXDecalSetList.Sub_00807060;
begin
  Sub_00806EE4;
end;

{ TXRiverDecalSubset }

constructor TXRiverDecalSubset.Create;
begin
  inherited Create;
  FName := '';
  FCriticalDist := 0;
  FTurnStep := 0;
  FMaxTurnStep := 0;
  FScale := 1.0;
  FCircularAngle := 180.0;
  FMergePointsDistance := 0;
  FRiverColor := -1;
  FDecalInfos := TXRiverDecalInfoList.Create;
  FStartRiverColor := -1;
  FStartDecalList := TXRiverDecalInfoList.Create;
  FDeltaRiverColor := -1;
  FDeltaDecalList := TXRiverDecalInfoList.Create;
  FBridges := TXBridgePatternFreqs.Create;
end;

procedure TXRiverDecalSubset.Sub_00807280(Node: TOSWParserStruct);
begin
  if Node <> nil then
  begin
    FName := Node.Sub_00896BAC('Name', FName);
    FCriticalDist := Node.Sub_00896B1C('CriticalDist', FCriticalDist);
    FTurnStep := Node.Sub_00896B1C('TurnStep', FTurnStep);
    FMaxTurnStep := Node.Sub_00896B1C('MaxTurnStep', FMaxTurnStep);
    FScale := Node.Sub_00896B1C('Scale', FScale);
    FCircularAngle := Node.Sub_00896B1C('CircularAngle', FCircularAngle);
    FMergePointsDistance := Node.Sub_00896B1C('MergePointsDistance', FMergePointsDistance);
    FRiverColor := RiverColor(Node, 'RiverColor');
    FDecalInfos.Sub_00807180(Node.Sub_008959F8('DecalInfos'));
    if Node.Sub_008959F8('StartRiverColor') <> nil then
    begin
      FStartRiverColor := RiverColor(Node, 'StartRiverColor');
      FStartDecalList.Sub_00807180(Node.Sub_008959F8('StartDecalList'));
    end;
    if Node.Sub_008959F8('DeltaRiverColor') <> nil then
    begin
      FDeltaRiverColor := RiverColor(Node, 'DeltaRiverColor');
      FDeltaDecalList.Sub_00807180(Node.Sub_008959F8('DeltaDecalList'));
    end;
    TXBridgePatternFreqs(FBridges).Sub_00577988(Node.Sub_008959F8('Bridges'));
  end;
end;

{ TXRiverDecalSet }

constructor TXRiverDecalSet.Create;
begin
  inherited Create;
  FName := '';
  FTransitionDecals := TXTransitionDecalSet.Create;
end;

destructor TXRiverDecalSet.Destroy;
begin
  FTransitionDecals.Free;
  Clean;
  inherited Destroy;
end;

function TXRiverDecalSet.Sub_00807730(Index: Integer): TXRiverDecalSubset;
begin
  if (Index > -1) and (Index < FCount) then
    Result := TXRiverDecalSubset(Sub_0089DF30(Index))
  else
    Result := nil;
end;

function TXRiverDecalSet.Sub_00807754: TXRiverDecalSubset;
begin
  Result := TXRiverDecalSubset.Create;
  Sub_0089DD90(Result);
end;

procedure TXRiverDecalSet.Sub_00807774(Node: TOSWParserStruct);
var
  L: TOSWParserStruct;
  I: Integer;
  Sub: TXRiverDecalSubset;
  T: TXTransitionDecalInfo;
begin
  if Node <> nil then
  begin
    Clean;
    FName := Node.Sub_00896BAC('Name', FName);
    L := Node.Sub_008959F8('RiverDecalSubsets');
    if L <> nil then
      for I := 0 to L.Sub_008959B0 - 1 do
      begin
        Sub := Sub_00807754;
        Sub.Sub_00807280(L.Sub_00895D5C(I));
      end;
    L := Node.Sub_008959F8('TransitionDecals');
    FTransitionDecals.Clean;
    if L <> nil then
      for I := 0 to L.Sub_008959B0 - 1 do
      begin
        T := FTransitionDecals.Sub_00808138;
        T.Sub_00807DE4(L.Sub_00895D5C(I));
      end;
  end;
end;

{ TXRiverDecalSetList }

constructor TXRiverDecalSetList.Create;
begin
  inherited Create;
  FProject := nil;
end;

destructor TXRiverDecalSetList.Destroy;
begin
  Clean;
  inherited Destroy;
end;

function TXRiverDecalSetList.Sub_0080793C(Index: Integer): TXRiverDecalSet;
begin
  if (Index > -1) and (Index < FCount) then
    Result := TXRiverDecalSet(Sub_0089DF30(Index))
  else
    Result := nil;
end;

function TXRiverDecalSetList.Sub_00807960: TXRiverDecalSet;
begin
  Result := TXRiverDecalSet.Create;
  Sub_0089DD90(Result);
end;

procedure TXRiverDecalSetList.Sub_00807980(const FileName: String);
var
  S: TStream;
begin
  if OSWApplicationFileIO.Sub_004C3618(FileName) then
  begin
    S := OSWApplicationFileIO.Sub_004C32FC(FileName, $20, False);
    try
      Sub_008079E0(S);
    finally
      S.Free;
    end;
  end;
end;

procedure TXRiverDecalSetList.Sub_008079E0(Stream: TStream);
var
  P: TOSWParserEx;
  Root, L: TOSWParserStruct;
  I: Integer;
  RS: TXRiverDecalSet;
begin
  if Stream <> nil then
  begin
    P := TOSWParserEx.Create;
    P.Sub_0089917C(Stream);
    Root := P.Sub_008990A4(0);
    if Root = nil then
    begin
      P.Free;
      Exit;
    end;
    Clean;
    L := Root.Sub_008959F8('RiverDecalSetList');
    for I := 0 to L.Sub_008959B0 - 1 do
    begin
      RS := Sub_00807960;
      RS.Sub_00807774(L.Sub_00895D5C(I));
    end;
    P.Free;
    Sub_00807AA8;
  end;
end;

procedure TXRiverDecalSetList.Sub_00807AA8;

  procedure ResolveList(List: TXRiverDecalInfoList; Index: Integer);
  var
    Info: TXRiverDecalInfo;
  begin
    Info := List.Sub_0080713C(Index);
    Info.FTag := DecalCollection(FProject).Sub_0080BF3C(Info.FName);
    if Info.FTag = nil then
      debug.Sub_008CEBEC('Decal ' + Info.FName + ' doesn''t exist!');
  end;

var
  I, J, K: Integer;
  T: TXTransitionDecalInfo;
begin
  for I := 0 to FCount - 1 do
  begin
    for J := 0 to Sub_0080793C(I).FCount - 1 do
    begin
      for K := 0 to Sub_0080793C(I).Sub_00807730(J).FDecalInfos.FCount - 1 do
        ResolveList(Sub_0080793C(I).Sub_00807730(J).FDecalInfos, K);
      for K := 0 to Sub_0080793C(I).Sub_00807730(J).FStartDecalList.FCount - 1 do
        ResolveList(Sub_0080793C(I).Sub_00807730(J).FStartDecalList, K);
      for K := 0 to Sub_0080793C(I).Sub_00807730(J).FDeltaDecalList.FCount - 1 do
        ResolveList(Sub_0080793C(I).Sub_00807730(J).FDeltaDecalList, K);
    end;
    for J := 0 to Sub_0080793C(I).FTransitionDecals.FCount - 1 do
    begin
      T := Sub_0080793C(I).FTransitionDecals.Sub_00808114(J);
      T.FTag := DecalCollection(FProject).Sub_0080BF3C(T.FName);
    end;
  end;
end;

{ TXDecalSetManager }

constructor TXDecalSetManager.Create;
begin
  FProject := nil;
  FPrevDecalInfo := nil;
  FNeedRotate := False;
  FDecalList := TPersistentObjectList.Create;
  FDecalInfoList := TPersistentObjectList.Create;
  FRiverDecalInfoList := TPersistentObjectList.Create;
  FSwitchedList := TIntegerList.Create;
  FDecalSetList := TXDecalSetList.Create;
  FRiverDecalSetList := TXRiverDecalSetList.Create;
  FGlobalMapGen := nil;
  FBridgeAdded := False;
  FBridgeInfo := nil;
  FRandKey := Random($7FFFFFFF);
end;

destructor TXDecalSetManager.Destroy;
begin
  FDecalList.Free;
  FDecalInfoList.Free;
  FRiverDecalInfoList.Free;
  FSwitchedList.Free;
  FDecalSetList.Free;
  FRiverDecalSetList.Free;
  inherited Destroy;
end;

procedure TXDecalSetManager.SetProject(Value: TObject);
begin
  if Value <> FProject then
  begin
    FProject := Value;
    FDecalSetList.FProject := Value;
    FRiverDecalSetList.FProject := Value;
  end;
end;

function TXDecalSetManager.Sub_0080827C(DecalSet: TXDecalSet): TXDecalInfo;
var
  L: TXDecalInfoList;
  Sum, R: Single;
  I: Integer;
begin
  { PORT: when no info is picked by the frequency walk the original reads an undefined register here; nil is
    handled like an unresolved decal (the search below) }
  Result := nil;
  L := DecalSet.FDecalInfos;
  Sum := 0;
  for I := 0 to L.FCount - 1 do
    Sum := L.Sub_00806914(I).FFrequency + Sum;
  if Sum = 0 then
    Result := L.Sub_00806914(Sub_008096DC(L.FCount))
  else
  begin
    R := Sub_00809634 * Sum;
    Sum := 0;
    for I := 0 to L.FCount - 1 do
    begin
      Sum := L.Sub_00806914(I).FFrequency + Sum;
      if not (Sum < R) then
      begin
        Result := L.Sub_00806914(I);
        Break;
      end;
    end;
  end;
  if (Result = nil) or (Result.FTag = nil) then
  begin
    Result := nil;
    for I := 0 to L.FCount - 1 do
      if L.Sub_00806914(I).FTag <> nil then
      begin
        Result := L.Sub_00806914(I);
        Break;
      end;
  end;
end;

procedure TXDecalSetManager.Sub_00808370(DecalSet: TXDecalSet; var List: TAffineVectorList);
var
  I, J, Cnt: Integer;
  P0, P1, D, N, Cur, Q, T: TAffineVector;
  Len, Step, A, B, Shift, Off: Single;
begin
  if (DecalSet <> nil) and (List.FCount >= 2) then
    for I := List.FCount - 1 downto 1 do
    begin
      P0 := List.Sub_004A9D98(I - 1);
      P1 := List.Sub_004A9D98(I);
      D := OSWGeometry.Sub_004A2504(P0, P1);
      D[1] := 0;
      OSWGeometry.Sub_004A328C(D);
      N := OSWGeometry.Sub_004A3C30(D, cHalfPi);
      Len := XMath.Sub_005103E0(P0, P1);
      Cnt := OSWGeometry.Sub_004A6AA0(Len / (DecalSet.FScale * DecalSet.FBreakLineDist));
      Step := Len / (Cnt + 1);
      Cur := P1;
      for J := 0 to Cnt - 1 do
      begin
        T := OSWGeometry.Sub_004A368C(D, Step);
        Q := OSWGeometry.Sub_004A2338(Cur, T);
        A := (J + 1) * Step;
        B := Len - A;
        if (A > DecalSet.FStraightDist) and (B > DecalSet.FStraightDist) then
          Shift := DecalSet.FBreakLineShift
        else
          Shift := OSWGeometry.Sub_004A6B7C(A, B) / DecalSet.FStraightDist * DecalSet.FBreakLineShift;
        Off := (Sub_00809634 - 0.5) * (Shift * DecalSet.FScale);
        Cur := Q;
        T := OSWGeometry.Sub_004A368C(N, Off);
        Q := OSWGeometry.Sub_004A2338(Q, T);
        List.Sub_004A9DB8(I, Q);
      end;
    end;
end;

function DecalHeight(Info: TXDecalInfo): Single; inline;
begin
  Result := Info.FTag.Height;
end;

procedure TXDecalSetManager.Sub_00808580(AName: String; List: TAffineVectorList; ADecal: TXDecal;
  AInfo: TXDecalInfo; ASwitched: Boolean; AModifyPattern: Boolean);
var
  Info: TXDecalSet;
  LC: TXDecal;
  S, L58: TXDecalInfo;
  I, L1C: Integer;
  L20, L24, L28, L2C, L30, L34, L38, L3C, L40, L44, L48, L4C, D1: Single;
  L4D, L4E, L4F: Boolean;
  L64, L70, L7C, L88, L94, LA0, LAC, LB8, LC4, LD0, LDC, LE8, T: TAffineVector;

  { the turn limit at the current point (0x8088FE / 0x808F98) }
  procedure TurnLimit;
  begin
    L7C := OSWGeometry.Sub_004A27D0(LC4, L70, 0.5, 0.5);
    LA0 := OSWGeometry.Sub_004A2504(LC4, L70);
    OSWGeometry.Sub_004A3B9C(LA0, cHalfPi);
    L88 := OSWGeometry.Sub_004A2504(LC4, OSWGeometry.Sub_004A368C(LB8,
      (DecalHeight(FPrevDecalInfo) / 2.0 - FPrevDecalInfo.FStartTurnDepth) * Info.FScale));
    if XMath.Sub_0050E24C(L30, L34, L7C[0], L7C[2], L7C[0] + LA0[0], L7C[2] + LA0[2], L88[0], L88[2],
      L88[0] + LB8[2], L88[2] - LB8[0]) then
    begin
      L28 := Sqrt(Sqr(LC4[0] - L30) + Sqr(LC4[2] - L34));
      L2C := OSWGeometry.Sub_004A64F4(OSWGeometry.Sub_004A67D4((DecalHeight(FPrevDecalInfo) / 2.0 -
        FPrevDecalInfo.FStartTurnDepth) * Info.FScale / L28) * 2.0);
      if L2C > Info.FTurnStep then
      else                                  { NaN too (0x808A5C, ja): the crossing nearer than the offset }
        L2C := Info.FTurnStep;
    end
    else
      L2C := Info.FTurnStep;
  end;

begin
  for I := List.FCount - 1 downto 1 do
    if XMath.Sub_005103E0(List.Sub_004A9D98(I), List.Sub_004A9D98(I - 1)) < cXMathEpsilon then
      List.Sub_004A96E8(I);
  if List.FCount < 2 then
    Exit;
  Info := FDecalSetList.Sub_00806D40(AName);
  if Info = nil then
    Exit;
  if Info.FDecalInfos.FCount = 0 then
    Exit;
  Sub_00808370(Info, List);
  { PORT: LE8 is read before it is set when the first decal of a segment takes the rotated branch (the original
    uses the stack contents left there); zero here }
  FillChar(LE8, SizeOf(LE8), 0);
  if (ADecal = nil) or (AInfo = nil) then
  begin
    LB8 := OSWGeometry.Sub_004A2504(List.Sub_004A9D98(1), List.Sub_004A9D98(0));
    OSWGeometry.Sub_004A328C(LB8);
    LDC := OSWGeometry.Sub_004A3C30(LB8, cHalfPi);
    if Info.FEndDecalInfo.FTag <> nil then
      S := Info.FEndDecalInfo
    else
      S := Sub_0080827C(Info);
    LC := TXProject(FProject).FMap.FDecalManager.Sub_0080C680(S.FName);
    LAC := OSWGeometry.Sub_004A2338(List.Sub_004A9D98(0),
      OSWGeometry.Sub_004A368C(LB8, Info.FScale * DecalHeight(S) / 2.0));
    LC4 := LAC;
    LC.Sub_0080B208(OSWGeometry.Sub_004A2144(Info.FScale, Info.FScale, 0));
    LC.FPosition.Sub_00890D00(LC4);
    LC.SetTexRollAngle(XMath.Sub_00510BBC(LB8, LC.FDirection.Sub_00890D28));
  end
  else
  begin
    S := AInfo;
    LC := ADecal;
    LC4 := LC.FPosition.Sub_00890D28;
    LAC := LC4;
    LB8 := OSWGeometry.Sub_004A3C30(LC.FDirection.Sub_00890D28, OSWGeometry.Sub_004A64E4(ADecal.GetTexRollAngle));
    if ASwitched then
      OSWGeometry.Sub_004A359C(LB8);
    OSWGeometry.Sub_004A328C(LB8);
    LDC := OSWGeometry.Sub_004A3C30(LB8, cHalfPi);
  end;
  FDecalList.Clear;
  FDecalInfoList.Clear;
  FSwitchedList.Sub_004A96C4;
  FDecalList.Sub_0089DD90(LC);
  FDecalInfoList.Sub_0089DD90(S);
  FSwitchedList.Sub_004AA56C(Ord(ASwitched));
  FPrevDecalInfo := S;
  L4D := False;
  L4E := False;
  for I := 0 to List.FCount - 2 do
  begin
    L4F := False;
    L1C := 0;
    L70 := List.Sub_004A9D98(I + 1);
    L70[1] := 0;
    PCardinal(@L4C)^ := $7F7FC99E;               { 3.4E38 }
    if I > 0 then
      TurnLimit
    else
      L2C := 0;
    if I <> List.FCount - 2 then
    begin
      if L2C > Info.FMaxTurnStep then
      begin
        FDecalList.Sub_0089DD90(LC);
        FDecalInfoList.Sub_0089DD90(S);
        FSwitchedList.Sub_004AA56C(Ord(L4D));
        Continue;
      end;
      D1 := XMath.Sub_005103E0(LC4, List.Sub_004A9D98(I + 1));
      if XMath.Sub_005103E0(LC4, List.Sub_004A9D98(I + 2)) > D1 then
      else                                  { NaN too (0x808AE3, jbe) }
      begin
        FDecalList.Sub_0089DD90(LC);
        FDecalInfoList.Sub_0089DD90(S);
        FSwitchedList.Sub_004AA56C(Ord(L4D));
        Continue;
      end;
    end;
    if (I = 0) and (ADecal = nil) then
      FNeedRotate := False
    else
      FNeedRotate := True;
    while L4F or (Info.FScale * DecalHeight(FPrevDecalInfo) < XMath.Sub_005103E0(LC4, L70)) do
    begin
      LD0 := LB8;
      if L4F then
        S := Info.FEndDecalInfo
      else
        S := Sub_0080827C(Info);
      L4D := False;
      if S.FTag = nil then
        Continue;
      if not FNeedRotate then
      begin
        LE8 := OSWGeometry.Sub_004A2504(L70, LC4);
        if (I = List.FCount - 2) and L4F then
          L4D := True
        else if S.FSwitch then
        begin
          T := OSWGeometry.Sub_004A2A60(LB8, LE8);
          if T[1] > 0 then
            L4D := S.FStartAngle >= S.FEndAngle
          else
            L4D := S.FStartAngle < S.FEndAngle;
        end
        else
          L4D := False;
        LAC := OSWGeometry.Sub_004A2338(LC4, OSWGeometry.Sub_004A368C(LB8,
          (DecalHeight(FPrevDecalInfo) / 2.0 - FPrevDecalInfo.Sub_00806830(L4E)) * Info.FScale));
        LDC := OSWGeometry.Sub_004A3C30(LB8, cHalfPi);
        LAC := OSWGeometry.Sub_004A2338(LAC, OSWGeometry.Sub_004A368C(LDC,
          FPrevDecalInfo.Sub_008067FC(L4E) * -Info.FScale));
        L20 := FPrevDecalInfo.Sub_008068C8(L4E) - S.Sub_008068B0(L4D);
        L24 := XMath.Sub_00510BBC(LB8, LE8) + L20;
        L38 := -S.FMaxRandomAngle;
        L3C := S.FMaxRandomAngle;
        L40 := L24 - OSWGeometry.Sub_004A64F4(OSWGeometry.Sub_004A67D4(Info.FCriticalDist /
          XMath.Sub_005103E0(L70, LB8)));
        L44 := L24 + OSWGeometry.Sub_004A64F4(OSWGeometry.Sub_004A67D4(Info.FCriticalDist /
          XMath.Sub_005103E0(L70, LB8)));
        L48 := L24;
        if OSWGeometry.Sub_004A6B30(L48, L38, L3C) then
          L20 := Sub_00809634 * 2.0 * S.FMaxRandomAngle + (L20 - S.FMaxRandomAngle)
        else if L48 < L38 then
          L20 := L20 + S.FMaxRandomAngle
        else
          L20 := L20 - S.FMaxRandomAngle;
        L20 := OSWGeometry.Sub_004A64E4(L20);
        LA0 := LB8;
        OSWGeometry.Sub_004A3B9C(LA0, L20);
        LB8 := LA0;
        LDC := OSWGeometry.Sub_004A3C30(LB8, cHalfPi);
        LAC := OSWGeometry.Sub_004A2338(LAC, OSWGeometry.Sub_004A368C(LB8,
          (DecalHeight(S) / 2.0 - S.Sub_00806818(L4D)) * Info.FScale));
        LAC := OSWGeometry.Sub_004A2338(LAC, OSWGeometry.Sub_004A368C(LDC, S.Sub_008067E0(L4D) * Info.FScale));
      end
      else
      begin
        if S.FSwitch then
        begin
          T := OSWGeometry.Sub_004A2A60(LB8, LE8);
          if T[1] > 0 then
            L4D := S.FStartAngle >= S.FEndAngle
          else
            L4D := S.FStartAngle < S.FEndAngle;
        end
        else if (I = List.FCount - 2) and L4F then
          L4D := True
        else
          L4D := False;
        TurnLimit;
        L94 := OSWGeometry.Sub_004A2338(LC4, OSWGeometry.Sub_004A368C(LB8,
          (DecalHeight(FPrevDecalInfo) / 2.0 - FPrevDecalInfo.Sub_00806898(L4E)) * Info.FScale));
        L94 := OSWGeometry.Sub_004A2338(L94, OSWGeometry.Sub_004A368C(LDC,
          FPrevDecalInfo.Sub_00806864(L4E) * -Info.FScale));
        LE8 := OSWGeometry.Sub_004A2504(L70, L94);
        OSWGeometry.Sub_004A328C(LE8);
        L20 := XMath.Sub_00510BBC(LB8, LE8);
        L20 := Abs(L20);
        if L2C / 8.0 > Abs(L4C - L20) then
          Break;
        L4C := L20;
        if L20 > cXMathEpsilon then
        begin
          if L20 > L2C then
            L24 := L2C
          else
          begin
            L24 := L20;
            FNeedRotate := False;
          end;
          T := OSWGeometry.Sub_004A2A60(LE8, LB8);
          if T[1] > 0 then
            L24 := -L24;
          L24 := FPrevDecalInfo.Sub_008068C8(L4E) + L24 - S.Sub_008068B0(L4D);
          L64 := OSWGeometry.Sub_004A368C(LB8, (DecalHeight(S) / 2.0 - S.Sub_00806880(L4D)) * Info.FScale);
          OSWGeometry.Sub_004A3B9C(L64, OSWGeometry.Sub_004A64E4(L24));
          LAC := OSWGeometry.Sub_004A2338(L94, L64);
          LB8 := L64;
          OSWGeometry.Sub_004A328C(LB8);
          LDC := OSWGeometry.Sub_004A3C30(LB8, cHalfPi);
          LAC := OSWGeometry.Sub_004A2338(LAC, OSWGeometry.Sub_004A368C(LDC, S.Sub_00806848(L4D) * Info.FScale));
        end
        else
          FNeedRotate := False;
      end;
      LC := TXProject(FProject).FMap.FDecalManager.Sub_0080C680(S.FName);
      LC.Sub_0080B208(OSWGeometry.Sub_004A2144(Info.FScale, Info.FScale, 0));
      LC.FPosition.Sub_00890D00(LAC);
      Inc(L1C);
      LA0 := LB8;
      if L4D then
        OSWGeometry.Sub_004A3B9C(LA0, cPi);
      LC.SetTexRollAngle(XMath.Sub_00510BBC(LA0, LC.FDirection.Sub_00890D28));
      FPrevDecalInfo := S;
      L4E := L4D;
      if L1C > XMath.Sub_005103E0(List.Sub_004A9D98(I), List.Sub_004A9D98(I + 1)) * cEightPi then
        Exit;
      LC4 := LAC;
      L58 := Info.FEndDecalInfo;
      if (I = List.FCount - 2) and (L58.FTag <> nil) then
        L4F := ((Info.FCriticalDist + DecalHeight(L58)) * Info.FScale > XMath.Sub_005103E0(LAC, L70)) or
          (Info.FScale * DecalHeight(FPrevDecalInfo) > XMath.Sub_005103E0(LC4, L70));
      if L4F and (S = Info.FEndDecalInfo) then
        Break;
      if (Info.FScale * Info.FCriticalDist > XMath.Sub_005103E0(LAC, L70)) and (I = List.FCount - 2) and
        (Info.FEndDecalInfo.FTag <> nil) then
        Break;
    end;
    FDecalList.Sub_0089DD90(LC);
    FDecalInfoList.Sub_0089DD90(S);
    FSwitchedList.Sub_004AA56C(Ord(L4D));
  end;
end;

function TXDecalSetManager.Sub_00809634: Single;
var
  Gen: TXGlobalMapGenerator;
  Key: Int64;
begin
  if FProject <> nil then
  begin
    Gen := TXGlobalMapGenerator(TXProject(FProject).FGlobalMapGen);
    Key := (Gen.Field108 * $FC0D + $3C6EF35F) mod $100000000;
    Gen.Field108 := Key;
    Result := TXGlobalMapGenerator(TXProject(FProject).FGlobalMapGen).Field108 / 4294967296.0;
  end
  else
  begin
    FRandKey := (FRandKey * $FC0D + $3C6EF35F) mod $100000000;
    Result := FRandKey / 4294967296.0;
  end;
end;

function TXDecalSetManager.Sub_008096DC(N: Integer): Integer;
begin
  Result := OSWGeometry.Sub_004A698C(Sub_00809634 * N);
end;

end.
