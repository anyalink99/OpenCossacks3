unit XTrackPointPreset;
{$I oc3.inc}

{ Track point presets (native unit XTrackPointPreset, code 0x871AEC..0x872A34): movement infos of a preset, the
  presets and the preset library loaded from a definition file. Ported from this repository's decomp/ recovery and
  the disassembly of decomp/game-g/cossacks.exe; field layout from port/decl/XTrackPointPreset.pas (offsets
  04..64 as declared there). }

interface

uses
  SysUtils, OSWPersistentClasses, OSWSerializer, XGameObject;

type
  TXTrackPointPreset = class;

  TXTrackPointMoveInfo = class(TObject)
  public
    FOwner: TXTrackPointPreset;                  { 04 }
    FIndex: Integer;                             { 08 }
    FMoveStep: Single;                           { 0C }
    FTurnRadius: Single;                         { 10 }
    FIntervalMin: Single;                        { 14 }
    FIntervalMax: Single;                        { 18 }
    FAccelStart: Single;                         { 1C }
    FAccelStop: Single;                          { 20 }
    FMaxTurnAngle: Single;                       { 24 }
    FNextMoveStep: Single;                       { 28 }
    FAnimCycle: AnsiString;
    FAnimCycleIndex: Integer;
    FAnimStart: AnsiString;
    FAnimStartIndex: Integer;
    FAnimStop: AnsiString;
    FAnimStopIndex: Integer;
    FAnimInc: AnsiString;
    FAnimIncIndex: Integer;
    FAnimDec: AnsiString;
    FAnimDecIndex: Integer;
    FAnimTLeft: AnsiString;
    FAnimTLeftIndex: Integer;
    FAnimTRight: AnsiString;
    FAnimTRightIndex: Integer;
    constructor Create(AOwner: TXTrackPointPreset);           { 0x871AEC }
    procedure Sub_00871B70(Values: TOSWParserStruct);         { load from a definition node }
    procedure Sub_00871E24(const Value: AnsiString);   { set AnimCycle }
    procedure Sub_00871E40(const Value: AnsiString);   { set AnimDec }
    procedure Sub_00871E5C(const Value: AnsiString);   { set AnimInc }
    procedure Sub_00871E78(const Value: AnsiString);   { set AnimStart }
    procedure Sub_00871E94(const Value: AnsiString);   { set AnimStop }
    procedure Sub_00871EB0(const Value: AnsiString);   { set AnimTLeft }
    procedure Sub_00871ECC(const Value: AnsiString);   { set AnimTRight }
    function Sub_00871EE8(Actor: TXGameObject): Integer;   { resolve AnimCycle }
    function Sub_00871F18(Actor: TXGameObject): Integer;   { resolve AnimDec }
    function Sub_00871F48(Actor: TXGameObject): Integer;   { resolve AnimInc }
    function Sub_00871F78(Actor: TXGameObject): Integer;   { resolve AnimStart }
    function Sub_00871FA8(Actor: TXGameObject): Integer;   { resolve AnimStop }
    function Sub_00871FD8(Actor: TXGameObject): Integer;   { resolve AnimTLeft }
    function Sub_00872008(Actor: TXGameObject): Integer;   { resolve AnimTRight }
    function Sub_0087223C: TXTrackPointMoveInfo;              { next (Self at the end) }
    function Sub_00872268: TXTrackPointMoveInfo;              { previous (Self at the start) }
  end;

  TXTrackPointPreset = class(TObject)
  public
    FItems: TPersistentObjectList;               { 04 }
    FName: AnsiString;                           { 08 }
    FMaxTurnAngle: Single;                       { 0C }
    FMaxStrafeDist: Single;                      { 10 }
    FStrafeMoveStep: Single;                     { 14 }
    FMinMoveStep: Single;                        { 18 }
    FMaxMoveStep: Single;                        { 1C }
    FZeroStart: Boolean;                         { 20 }
    FSlowSpeedDist: Single;                      { 24 }
    FAnimIdleTurnLeft: AnsiString;
    FAnimIdleTurnLeftIndex: Integer;
    FAnimIdleTurnRight: AnsiString;
    FAnimIdleTurnRightIndex: Integer;
    FAnimIdle: AnsiString;
    FAnimIdleIndex: Integer;
    FAnimIdleStop: AnsiString;
    FAnimIdleStopIndex: Integer;
    FAnimForward: AnsiString;
    FAnimForwardIndex: Integer;
    FAnimBackward: AnsiString;
    FAnimBackwardIndex: Integer;
    FAnimLeft: AnsiString;
    FAnimLeftIndex: Integer;
    FAnimRight: AnsiString;
    FAnimRightIndex: Integer;
    constructor Create;                                       { 0x872038 }
    destructor Destroy; override;                             { 0x8720D8 }
    function Sub_00872100: TXTrackPointMoveInfo;              { add a new move info }
    procedure Sub_00872124;                                   { clear }
    function Sub_00872130(Index: Cardinal): TXTrackPointMoveInfo;  { item (nil if out of range) }
    function Sub_00872164(Item: TObject): Integer;            { index of }
    procedure Sub_00872170;                                   { sort by MoveStep, link NextMoveStep/Index }
    function Sub_00872228: Integer;                           { count }
    function Sub_00872230: Boolean;                           { has move infos }
    procedure Sub_00872284(Node: TOSWParserStruct);           { read from a definition node }
    procedure Sub_008727D4(const Value: AnsiString);   { set AnimIdle }
    procedure Sub_008727F0(const Value: AnsiString);   { set AnimIdleStop }
    procedure Sub_0087280C(const Value: AnsiString);   { set AnimIdleTurnLeft }
    procedure Sub_00872828(const Value: AnsiString);   { set AnimIdleTurnRight }
    procedure Sub_00872844(const Value: AnsiString);   { set AnimForward }
    procedure Sub_00872860(const Value: AnsiString);   { set AnimBackward }
    procedure Sub_0087287C(const Value: AnsiString);   { set AnimLeft }
    procedure Sub_00872898(const Value: AnsiString);   { set AnimRight }
    function Sub_008728B4(Actor: TXGameObject): Integer;   { resolve AnimIdle }
    function Sub_008728E4(Actor: TXGameObject): Integer;   { resolve AnimIdleStop }
    function Sub_00872914(Actor: TXGameObject): Integer;   { resolve AnimIdleTurnLeft }
    function Sub_00872944(Actor: TXGameObject): Integer;   { resolve AnimIdleTurnRight }
    function Sub_00872974(Actor: TXGameObject): Integer;   { resolve AnimForward }
    function Sub_008729A4(Actor: TXGameObject): Integer;   { resolve AnimBackward }
    function Sub_008729D4(Actor: TXGameObject): Integer;   { resolve AnimLeft }
    function Sub_00872A04(Actor: TXGameObject): Integer;   { resolve AnimRight }
  end;

  TXTrackPointLibrary = class(TObject)
  public
    FItems: TPersistentObjectList;               { 04 }
    FFileName: AnsiString;                       { 08 }
    constructor Create;                                       { 0x87262C }
    destructor Destroy; override;                             { 0x872668 }
    function Sub_0087269C: TXTrackPointPreset;                { add }
    procedure Sub_008726C0;                                   { clear }
    function Sub_008726CC: Integer;                           { count }
    function Sub_008726D4(Index: Cardinal): TXTrackPointPreset;  { item (nil if out of range) }
    function Sub_00872708(const Name: AnsiString): TXTrackPointPreset;  { find by name (last match first) }
    procedure Sub_00872748(Node: TOSWParserStruct);           { read from a definition node }
    procedure Sub_0087278C(const Name: AnsiString);           { load from file }
  end;

implementation

uses
  D7Compare, XBaseActor;

{ TXTrackPointMoveInfo }

constructor TXTrackPointMoveInfo.Create(AOwner: TXTrackPointPreset);
begin
  inherited Create;
  FOwner := AOwner;
  FIndex := -1;
  FMoveStep := 0;
  FTurnRadius := 0;
  PLongWord(@FIntervalMin)^ := $3F000000;   { 0.5 }
  PLongWord(@FIntervalMax)^ := $3FC00000;   { 1.5 }
  FAccelStart := 0;
  FAccelStop := 0;
  PLongWord(@FMaxTurnAngle)^ := $428C0000;  { 70.0 }
  FAnimCycleIndex := -1;
  FAnimStartIndex := -1;
  FAnimStopIndex := -1;
  FAnimIncIndex := -1;
  FAnimDecIndex := -1;
  FAnimTLeftIndex := -1;
  FAnimTRightIndex := -1;
end;

procedure TXTrackPointMoveInfo.Sub_00871B70(Values: TOSWParserStruct);
begin
  if Values <> nil then
  begin
    FMoveStep := Values.Sub_00896B1C('MoveStep', FMoveStep);
    FTurnRadius := Values.Sub_00896B1C('TurnRadius', FTurnRadius);
    FIntervalMin := Values.Sub_00896B1C('IntervalMin', FIntervalMin);
    FIntervalMax := Values.Sub_00896B1C('IntervalMax', FIntervalMax);
    FAccelStart := Values.Sub_00896B1C('AccelStart', FAccelStart);
    FAccelStop := Values.Sub_00896B1C('AccelStop', FAccelStop);
    FMaxTurnAngle := Values.Sub_00896B1C('MaxTurnAngle', FMaxTurnAngle);
    Sub_00871E24(Values.Sub_00896BAC('AnimCycle', FAnimCycle));
    Sub_00871E78(Values.Sub_00896BAC('AnimStart', FAnimStart));
    Sub_00871E94(Values.Sub_00896BAC('AnimStop', FAnimStop));
    Sub_00871E5C(Values.Sub_00896BAC('AnimInc', FAnimInc));
    Sub_00871E40(Values.Sub_00896BAC('AnimDec', FAnimDec));
    Sub_00871EB0(Values.Sub_00896BAC('AnimTLeft', FAnimTLeft));
    Sub_00871ECC(Values.Sub_00896BAC('AnimTRight', FAnimTRight));
  end;
end;

procedure TXTrackPointMoveInfo.Sub_00871E24(const Value: AnsiString);
begin
  FAnimCycle := Value;
  FAnimCycleIndex := -1;
end;

procedure TXTrackPointMoveInfo.Sub_00871E40(const Value: AnsiString);
begin
  FAnimDec := Value;
  FAnimDecIndex := -1;
end;

procedure TXTrackPointMoveInfo.Sub_00871E5C(const Value: AnsiString);
begin
  FAnimInc := Value;
  FAnimIncIndex := -1;
end;

procedure TXTrackPointMoveInfo.Sub_00871E78(const Value: AnsiString);
begin
  FAnimStart := Value;
  FAnimStartIndex := -1;
end;

procedure TXTrackPointMoveInfo.Sub_00871E94(const Value: AnsiString);
begin
  FAnimStop := Value;
  FAnimStopIndex := -1;
end;

procedure TXTrackPointMoveInfo.Sub_00871EB0(const Value: AnsiString);
begin
  FAnimTLeft := Value;
  FAnimTLeftIndex := -1;
end;

procedure TXTrackPointMoveInfo.Sub_00871ECC(const Value: AnsiString);
begin
  FAnimTRight := Value;
  FAnimTRightIndex := -1;
end;

function TXTrackPointMoveInfo.Sub_00871EE8(Actor: TXGameObject): Integer;
begin
  if (FAnimCycleIndex < 0) and (FAnimCycle <> '') then
    FAnimCycleIndex := TXBaseActor(Actor.Sub_007C76A8).Animations.Sub_005515FC(FAnimCycle);
  Result := FAnimCycleIndex;
end;

function TXTrackPointMoveInfo.Sub_00871F18(Actor: TXGameObject): Integer;
begin
  if (FAnimDecIndex < 0) and (FAnimDec <> '') then
    FAnimDecIndex := TXBaseActor(Actor.Sub_007C76A8).Animations.Sub_005515FC(FAnimDec);
  Result := FAnimDecIndex;
end;

function TXTrackPointMoveInfo.Sub_00871F48(Actor: TXGameObject): Integer;
begin
  if (FAnimIncIndex < 0) and (FAnimInc <> '') then
    FAnimIncIndex := TXBaseActor(Actor.Sub_007C76A8).Animations.Sub_005515FC(FAnimInc);
  Result := FAnimIncIndex;
end;

function TXTrackPointMoveInfo.Sub_00871F78(Actor: TXGameObject): Integer;
begin
  if (FAnimStartIndex < 0) and (FAnimStart <> '') then
    FAnimStartIndex := TXBaseActor(Actor.Sub_007C76A8).Animations.Sub_005515FC(FAnimStart);
  Result := FAnimStartIndex;
end;

function TXTrackPointMoveInfo.Sub_00871FA8(Actor: TXGameObject): Integer;
begin
  if (FAnimStopIndex < 0) and (FAnimStop <> '') then
    FAnimStopIndex := TXBaseActor(Actor.Sub_007C76A8).Animations.Sub_005515FC(FAnimStop);
  Result := FAnimStopIndex;
end;

function TXTrackPointMoveInfo.Sub_00871FD8(Actor: TXGameObject): Integer;
begin
  if (FAnimTLeftIndex < 0) and (FAnimTLeft <> '') then
    FAnimTLeftIndex := TXBaseActor(Actor.Sub_007C76A8).Animations.Sub_005515FC(FAnimTLeft);
  Result := FAnimTLeftIndex;
end;

function TXTrackPointMoveInfo.Sub_00872008(Actor: TXGameObject): Integer;
begin
  if (FAnimTRightIndex < 0) and (FAnimTRight <> '') then
    FAnimTRightIndex := TXBaseActor(Actor.Sub_007C76A8).Animations.Sub_005515FC(FAnimTRight);
  Result := FAnimTRightIndex;
end;

function TXTrackPointMoveInfo.Sub_0087223C: TXTrackPointMoveInfo;
begin
  if (FOwner <> nil) and (FOwner.Sub_00872228 - 1 > FIndex) then
    Result := FOwner.Sub_00872130(FIndex + 1)
  else
    Result := Self;
end;

function TXTrackPointMoveInfo.Sub_00872268: TXTrackPointMoveInfo;
begin
  if (FOwner <> nil) and (FIndex > 0) then
    Result := FOwner.Sub_00872130(FIndex - 1)
  else
    Result := Self;
end;

{ TXTrackPointPreset }

constructor TXTrackPointPreset.Create;
begin
  inherited Create;
  FItems := TPersistentObjectList.Create;
  FName := 'noname';
  FMaxTurnAngle := 0;
  FMaxStrafeDist := 0;
  FMinMoveStep := 0;
  FMaxMoveStep := 0;
  FAnimIdleTurnLeftIndex := -1;
  FAnimIdleTurnRightIndex := -1;
  FAnimIdleIndex := -1;
  FAnimForwardIndex := -1;
  FAnimBackwardIndex := -1;
  FAnimLeftIndex := -1;
  FAnimRightIndex := -1;
end;

destructor TXTrackPointPreset.Destroy;
begin
  Sub_00872124;
  FItems.Free;
  inherited;
end;

function TXTrackPointPreset.Sub_00872100: TXTrackPointMoveInfo;
begin
  Result := TXTrackPointMoveInfo.Create(Self);
  FItems.Sub_0089DD90(Result);
end;

procedure TXTrackPointPreset.Sub_00872124;
begin
  FItems.Clean;                { VMT +4C: frees the items }
end;

function TXTrackPointPreset.Sub_00872130(Index: Cardinal): TXTrackPointMoveInfo;
begin
  if Int64(FItems.Count) > Int64(Index) then
    Result := TXTrackPointMoveInfo(FItems.List^[Index])
  else
    Result := nil;
end;

function TXTrackPointPreset.Sub_00872164(Item: TObject): Integer;
begin
  Result := FItems.Sub_0089DF38(Item);
end;

procedure TXTrackPointPreset.Sub_00872170;
var
  I, J, N: Integer;
  Current, Prior: TXTrackPointMoveInfo;
begin
  for I := Sub_00872228 - 1 downto 1 do
  begin
    Current := TXTrackPointMoveInfo(FItems.List^[I]);
    for J := I - 1 downto 0 do
    begin
      Prior := TXTrackPointMoveInfo(FItems.List^[J]);
      { original: fcomp + jae, so an unordered compare also exchanges }
      if NotTrue(Current.FMoveStep >= Prior.FMoveStep) then
      begin
        FItems.Sub_0089DEC0(I, J);
        Current := Prior;
      end;
    end;
  end;
  N := Sub_00872228 - 2;
  for I := 0 to N do
  begin
    Current := TXTrackPointMoveInfo(FItems.List^[I]);
    Prior := TXTrackPointMoveInfo(FItems.List^[I + 1]);
    Current.FNextMoveStep := Prior.FMoveStep;
    Current.FIndex := I;
  end;
  if Sub_00872228 > 0 then
  begin
    PLongWord(@TXTrackPointMoveInfo(FItems.Sub_0089DFCC).FNextMoveStep)^ := $7F800000;   { +INF }
    TXTrackPointMoveInfo(FItems.Sub_0089DFCC).FIndex := Sub_00872228 - 1;
  end;
end;

function TXTrackPointPreset.Sub_00872228: Integer;
begin
  Result := FItems.Count;
end;

function TXTrackPointPreset.Sub_00872230: Boolean;
begin
  Result := FItems.Count > 0;
end;

procedure TXTrackPointPreset.Sub_00872284(Node: TOSWParserStruct);
var
  I: Integer;
  Items: TOSWParserStruct;
begin
  Sub_00872124;
  if Node <> nil then
  begin
    FName := Node.Sub_00896BAC('Name', FName);
    FMaxTurnAngle := Node.Sub_00896B1C('MaxTurnAngle', FMaxTurnAngle);
    FMaxStrafeDist := Node.Sub_00896B1C('MaxStrafeDist', FMaxStrafeDist);
    FStrafeMoveStep := Node.Sub_00896B1C('StrafeMoveStep', FStrafeMoveStep);
    FMinMoveStep := Node.Sub_00896B1C('MinMoveStep', FMinMoveStep);
    FMaxMoveStep := Node.Sub_00896B1C('MaxMoveStep', FMaxMoveStep);
    FZeroStart := Node.Sub_008967B4('ZeroStart', FZeroStart);
    FSlowSpeedDist := Node.Sub_00896B1C('SlowSpeedDist', FSlowSpeedDist);
    Sub_0087280C(Node.Sub_00896BAC('AnimIdleTurnLeft', FAnimIdleTurnLeft));
    Sub_00872828(Node.Sub_00896BAC('AnimIdleTurnRight', FAnimIdleTurnRight));
    Sub_008727D4(Node.Sub_00896BAC('AnimIdle', FAnimIdle));
    Sub_008727F0(Node.Sub_00896BAC('AnimIdleStop', FAnimIdleStop));
    Sub_00872844(Node.Sub_00896BAC('AnimForward', FAnimForward));
    Sub_00872860(Node.Sub_00896BAC('AnimBackward', FAnimBackward));
    Sub_0087287C(Node.Sub_00896BAC('AnimLeft', FAnimLeft));
    Sub_00872898(Node.Sub_00896BAC('AnimRight', FAnimRight));
    Items := Node.Sub_008959F8('Items');
    if Items <> nil then
      for I := 0 to Items.Sub_008959B0 - 1 do
        Sub_00872100.Sub_00871B70(Items.Sub_00895D5C(I));
    Sub_00872170;
  end;
end;

procedure TXTrackPointPreset.Sub_008727D4(const Value: AnsiString);
begin
  FAnimIdle := Value;
  FAnimIdleIndex := -1;
end;

procedure TXTrackPointPreset.Sub_008727F0(const Value: AnsiString);
begin
  FAnimIdleStop := Value;
  FAnimIdleStopIndex := -1;
end;

procedure TXTrackPointPreset.Sub_0087280C(const Value: AnsiString);
begin
  FAnimIdleTurnLeft := Value;
  FAnimIdleTurnLeftIndex := -1;
end;

procedure TXTrackPointPreset.Sub_00872828(const Value: AnsiString);
begin
  FAnimIdleTurnRight := Value;
  FAnimIdleTurnRightIndex := -1;
end;

procedure TXTrackPointPreset.Sub_00872844(const Value: AnsiString);
begin
  FAnimForward := Value;
  FAnimForwardIndex := -1;
end;

procedure TXTrackPointPreset.Sub_00872860(const Value: AnsiString);
begin
  FAnimBackward := Value;
  FAnimBackwardIndex := -1;
end;

procedure TXTrackPointPreset.Sub_0087287C(const Value: AnsiString);
begin
  FAnimLeft := Value;
  FAnimLeftIndex := -1;
end;

procedure TXTrackPointPreset.Sub_00872898(const Value: AnsiString);
begin
  FAnimRight := Value;
  FAnimRightIndex := -1;
end;

function TXTrackPointPreset.Sub_008728B4(Actor: TXGameObject): Integer;
begin
  if (FAnimIdleIndex < 0) and (FAnimIdle <> '') then
    FAnimIdleIndex := TXBaseActor(Actor.Sub_007C76A8).Animations.Sub_005515FC(FAnimIdle);
  Result := FAnimIdleIndex;
end;

function TXTrackPointPreset.Sub_008728E4(Actor: TXGameObject): Integer;
begin
  if (FAnimIdleStopIndex < 0) and (FAnimIdleStop <> '') then
    FAnimIdleStopIndex := TXBaseActor(Actor.Sub_007C76A8).Animations.Sub_005515FC(FAnimIdleStop);
  Result := FAnimIdleStopIndex;
end;

function TXTrackPointPreset.Sub_00872914(Actor: TXGameObject): Integer;
begin
  if (FAnimIdleTurnLeftIndex < 0) and (FAnimIdleTurnLeft <> '') then
    FAnimIdleTurnLeftIndex := TXBaseActor(Actor.Sub_007C76A8).Animations.Sub_005515FC(FAnimIdleTurnLeft);
  Result := FAnimIdleTurnLeftIndex;
end;

function TXTrackPointPreset.Sub_00872944(Actor: TXGameObject): Integer;
begin
  if (FAnimIdleTurnRightIndex < 0) and (FAnimIdleTurnRight <> '') then
    FAnimIdleTurnRightIndex := TXBaseActor(Actor.Sub_007C76A8).Animations.Sub_005515FC(FAnimIdleTurnRight);
  Result := FAnimIdleTurnRightIndex;
end;

function TXTrackPointPreset.Sub_00872974(Actor: TXGameObject): Integer;
begin
  if (FAnimForwardIndex < 0) and (FAnimForward <> '') then
    FAnimForwardIndex := TXBaseActor(Actor.Sub_007C76A8).Animations.Sub_005515FC(FAnimForward);
  Result := FAnimForwardIndex;
end;

function TXTrackPointPreset.Sub_008729A4(Actor: TXGameObject): Integer;
begin
  if (FAnimBackwardIndex < 0) and (FAnimBackward <> '') then
    FAnimBackwardIndex := TXBaseActor(Actor.Sub_007C76A8).Animations.Sub_005515FC(FAnimBackward);
  Result := FAnimBackwardIndex;
end;

function TXTrackPointPreset.Sub_008729D4(Actor: TXGameObject): Integer;
begin
  if (FAnimLeftIndex < 0) and (FAnimLeft <> '') then
    FAnimLeftIndex := TXBaseActor(Actor.Sub_007C76A8).Animations.Sub_005515FC(FAnimLeft);
  Result := FAnimLeftIndex;
end;

function TXTrackPointPreset.Sub_00872A04(Actor: TXGameObject): Integer;
begin
  if (FAnimRightIndex < 0) and (FAnimRight <> '') then
    FAnimRightIndex := TXBaseActor(Actor.Sub_007C76A8).Animations.Sub_005515FC(FAnimRight);
  Result := FAnimRightIndex;
end;

{ TXTrackPointLibrary }

constructor TXTrackPointLibrary.Create;
begin
  inherited Create;
  FItems := TPersistentObjectList.Create;
end;

destructor TXTrackPointLibrary.Destroy;
begin
  Sub_008726C0;
  FItems.Free;
  inherited;
end;

function TXTrackPointLibrary.Sub_0087269C: TXTrackPointPreset;
begin
  Result := TXTrackPointPreset.Create;
  FItems.Sub_0089DD90(Result);
end;

procedure TXTrackPointLibrary.Sub_008726C0;
begin
  FItems.Clean;                { VMT +4C: frees the items }
end;

function TXTrackPointLibrary.Sub_008726CC: Integer;
begin
  Result := FItems.Count;
end;

function TXTrackPointLibrary.Sub_008726D4(Index: Cardinal): TXTrackPointPreset;
begin
  if Int64(FItems.Count) > Int64(Index) then
    Result := TXTrackPointPreset(FItems.List^[Index])
  else
    Result := nil;
end;

function TXTrackPointLibrary.Sub_00872708(const Name: AnsiString): TXTrackPointPreset;
var
  I: Integer;
begin
  for I := Sub_008726CC - 1 downto 0 do
  begin
    Result := Sub_008726D4(I);
    if SameText(Result.FName, Name) then
      Exit;
  end;
  Result := nil;
end;

procedure TXTrackPointLibrary.Sub_00872748(Node: TOSWParserStruct);
var
  I: Integer;
begin
  Sub_008726C0;
  if Node <> nil then
    for I := 0 to Node.Sub_008959B0 - 1 do
      Sub_0087269C.Sub_00872284(Node.Sub_00895D5C(I));
end;

procedure TXTrackPointLibrary.Sub_0087278C(const Name: AnsiString);
var
  Doc: TOSWParserEx;
begin
  FFileName := Name;
  Doc := TOSWParserEx.Create;
  Doc.Sub_008990CC(Name);
  Sub_00872748(Doc.Sub_008990A4(0));
  Doc.Free;
end;

end.
