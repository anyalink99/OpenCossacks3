unit XTrackPointPreset;
interface
uses OSWPersistentClasses, OSWSerializer, OSWScene;
type
  TXTrackPointPreset = class;
  TXTrackPointMoveInfo = class(TObject) // @size $64
  public
    Owner: TXTrackPointPreset; // @offset $04
    Index: Integer; // @offset $08
    MinSpeed: Single; // @offset $0C
    TurnRadius: Single; // @offset $10
    IntervalMin: Single; // @offset $14
    IntervalMax: Single; // @offset $18
    AccelStart: Single; // @offset $1C
    AccelStop: Single; // @offset $20
    MaxTurnAngle: Single; // @offset $24
    MaxSpeed: Single; // @offset $28
    AnimCycle: AnsiString; // @offset $2C
    AnimCycleIndex: Integer; // @offset $30
    AnimStart: AnsiString; // @offset $34
    AnimStartIndex: Integer; // @offset $38
    AnimStop: AnsiString; // @offset $3C
    AnimStopIndex: Integer; // @offset $40
    AnimInc: AnsiString; // @offset $44
    AnimIncIndex: Integer; // @offset $48
    AnimDec: AnsiString; // @offset $4C
    AnimDecIndex: Integer; // @offset $50
    AnimTLeft: AnsiString; // @offset $54
    AnimTLeftIndex: Integer; // @offset $58
    AnimTRight: AnsiString; // @offset $5C
    AnimTRightIndex: Integer; // @offset $60
    procedure SetAnimCycle(const Value: AnsiString); // @addr $871E24
    function GetAnimIndexCycle(GameObject: TOSWBaseSceneObject): Integer; // @addr $871EE8
    procedure SetAnimStart(const Value: AnsiString); // @addr $871E78
    function GetAnimIndexStart(GameObject: TOSWBaseSceneObject): Integer; // @addr $871F78
    procedure SetAnimStop(const Value: AnsiString); // @addr $871E94
    function GetAnimIndexStop(GameObject: TOSWBaseSceneObject): Integer; // @addr $871FA8
    procedure SetAnimInc(const Value: AnsiString); // @addr $871E5C
    function GetAnimIndexInc(GameObject: TOSWBaseSceneObject): Integer; // @addr $871F48
    procedure SetAnimDec(const Value: AnsiString); // @addr $871E40
    function GetAnimIndexDec(GameObject: TOSWBaseSceneObject): Integer; // @addr $871F18
    procedure SetAnimTLeft(const Value: AnsiString); // @addr $871EB0
    function GetAnimIndexTLeft(GameObject: TOSWBaseSceneObject): Integer; // @addr $871FD8
    procedure SetAnimTRight(const Value: AnsiString); // @addr $871ECC
    function GetAnimIndexTRight(GameObject: TOSWBaseSceneObject): Integer; // @addr $872008
    procedure SaveToStruct(Node: TOSWParserStruct); // @unbound
    procedure LoadFromStruct(Node: TOSWParserStruct); // @addr $871B70
    constructor Create(Preset: TXTrackPointPreset); virtual; // @addr $871AEC @slot $00
    function GetNext: TXTrackPointMoveInfo; // @addr $87223C
    function GetPrev: TXTrackPointMoveInfo; // @addr $872268
  end;
  TXTrackPointPreset = class(TObject) // @size $68
  public
    Moves: TPersistentObjectList; // @offset $04
    Name: AnsiString; // @offset $08
    MaxTurnAngle: Single; // @offset $0C
    MaxStrafeDist: Single; // @offset $10
    StrafeMoveStep: Single; // @offset $14
    MinSpeed: Single; // @offset $18
    MaxSpeed: Single; // @offset $1C
    ZeroStart: Boolean; // @offset $20
    SlowSpeedDist: Single; // @offset $24
    AnimIdleTurnLeft: AnsiString; // @offset $28
    AnimIdleTurnLeftIndex: Integer; // @offset $2C
    AnimIdleTurnRight: AnsiString; // @offset $30
    AnimIdleTurnRightIndex: Integer; // @offset $34
    AnimIdle: AnsiString; // @offset $38
    AnimIdleIndex: Integer; // @offset $3C
    AnimIdleStop: AnsiString; // @offset $40
    AnimIdleStopIndex: Integer; // @offset $44
    AnimForward: AnsiString; // @offset $48
    AnimForwardIndex: Integer; // @offset $4C
    AnimBackward: AnsiString; // @offset $50
    AnimBackwardIndex: Integer; // @offset $54
    AnimLeft: AnsiString; // @offset $58
    AnimLeftIndex: Integer; // @offset $5C
    AnimRight: AnsiString; // @offset $60
    AnimRightIndex: Integer; // @offset $64
    function GetItemByIndex(Index: Integer): TXTrackPointMoveInfo; // @addr $872130
    function IndexOf(Value: TXTrackPointMoveInfo): Integer; // @addr $872164
    function GetCount: Integer; // @addr $872228
    procedure SetAnimIdleTurnLeft(const Value: AnsiString); // @addr $87280C
    function GetAnimIndexIdleTurnLeft(GameObject: TOSWBaseSceneObject): Integer; // @addr $872914
    procedure SetAnimIdleTurnRight(const Value: AnsiString); // @addr $872828
    function GetAnimIndexIdleTurnRight(GameObject: TOSWBaseSceneObject): Integer; // @addr $872944
    procedure SetAnimIdle(const Value: AnsiString); // @addr $8727D4
    function GetAnimIndexIdle(GameObject: TOSWBaseSceneObject): Integer; // @addr $8728B4
    procedure SetAnimIdleStop(const Value: AnsiString); // @addr $8727F0
    function GetAnimIndexIdleStop(GameObject: TOSWBaseSceneObject): Integer; // @addr $8728E4
    procedure SetAnimForward(const Value: AnsiString); // @addr $872844
    function GetAnimIndexForward(GameObject: TOSWBaseSceneObject): Integer; // @addr $872974
    procedure SetAnimBackward(const Value: AnsiString); // @addr $872860
    function GetAnimIndexBackward(GameObject: TOSWBaseSceneObject): Integer; // @addr $8729A4
    procedure SetAnimLeft(const Value: AnsiString); // @addr $87287C
    function GetAnimIndexLeft(GameObject: TOSWBaseSceneObject): Integer; // @addr $8729D4
    procedure SetAnimRight(const Value: AnsiString); // @addr $872898
    function GetAnimIndexRight(GameObject: TOSWBaseSceneObject): Integer; // @addr $872A04
    procedure SaveToStruct(Node: TOSWParserStruct); // @unbound
    procedure Delete(Index: Integer); // @unbound
    procedure LoadFromStruct(Node: TOSWParserStruct); // @addr $872284
    constructor Create; // @addr $872038
    destructor Destroy; override; // @addr $8720D8
    function Add: TXTrackPointMoveInfo; // @addr $872100
    procedure Clear; // @addr $872124
    function GetIsValid: Boolean; // @addr $872230
    procedure Resort; // @addr $872170
  end;
  TXTrackPointLibrary = class(TObject) // @size $0C
  public
    Items: TPersistentObjectList; // @offset $04
    FileName: AnsiString; // @offset $08
    function GetItemByName(const Name: AnsiString): TXTrackPointPreset; // @addr $872708
    constructor Create; // @addr $87262C
    destructor Destroy; override; // @addr $872668
    function Add: TXTrackPointPreset; // @addr $87269C
    procedure Clear; // @addr $8726C0
    function GetCount: Integer; // @addr $8726CC
    function GetItemByIndex(Index: Integer): TXTrackPointPreset; // @addr $8726D4
    procedure SaveToStruct(Node: TOSWParserStruct); // @unbound
    procedure Delete(Index: Integer); // @unbound
    function IndexOf(Preset: TXTrackPointPreset): Integer; // @unbound
    procedure SaveToFile(const Path: AnsiString); // @unbound
    procedure LoadFromStruct(Node: TOSWParserStruct); // @addr $872748
    procedure LoadFromFile(const Path: AnsiString); // @addr $87278C
  end;
implementation

uses XGameObject, SysUtils, Math;

{ @routine $871AEC TXTrackPointMoveInfo_Create }
constructor TXTrackPointMoveInfo.Create(Preset: TXTrackPointPreset);
begin
  Owner := Preset;
  Index := -1;
  MinSpeed := 0;
  TurnRadius := 0;
  IntervalMin := 0.5;
  IntervalMax := 1.5;
  AccelStart := 0;
  AccelStop := 0;
  MaxTurnAngle := 70;
  AnimCycleIndex := -1;
  AnimStartIndex := -1;
  AnimStopIndex := -1;
  AnimIncIndex := -1;
  AnimDecIndex := -1;
  AnimTLeftIndex := -1;
  AnimTRightIndex := -1;
end;
{ @end $871AEC }

{ @routine $871B70 TXTrackPointMoveInfo_LoadFromStruct }
procedure TXTrackPointMoveInfo.LoadFromStruct(Node: TOSWParserStruct);
begin
  if Node = nil then Exit;
  MinSpeed := Node.ReadAsSingle('MoveStep', MinSpeed);
  TurnRadius := Node.ReadAsSingle('TurnRadius', TurnRadius);
  IntervalMin := Node.ReadAsSingle('IntervalMin', IntervalMin);
  IntervalMax := Node.ReadAsSingle('IntervalMax', IntervalMax);
  AccelStart := Node.ReadAsSingle('AccelStart', AccelStart);
  AccelStop := Node.ReadAsSingle('AccelStop', AccelStop);
  MaxTurnAngle := Node.ReadAsSingle('MaxTurnAngle', MaxTurnAngle);
  SetAnimCycle(Node.ReadAsString('AnimCycle', AnimCycle));
  SetAnimStart(Node.ReadAsString('AnimStart', AnimStart));
  SetAnimStop(Node.ReadAsString('AnimStop', AnimStop));
  SetAnimInc(Node.ReadAsString('AnimInc', AnimInc));
  SetAnimDec(Node.ReadAsString('AnimDec', AnimDec));
  SetAnimTLeft(Node.ReadAsString('AnimTLeft', AnimTLeft));
  SetAnimTRight(Node.ReadAsString('AnimTRight', AnimTRight));
end;
{ @end $871B70 }

procedure TXTrackPointMoveInfo.SaveToStruct(Node: TOSWParserStruct);
begin
  if Node = nil then Exit;
  Node.WriteAsSingle('MoveStep', MinSpeed);
  Node.WriteAsSingle('TurnRadius', TurnRadius);
  Node.WriteAsSingle('IntervalMin', IntervalMin);
  Node.WriteAsSingle('IntervalMax', IntervalMax);
  Node.WriteAsSingle('AccelStart', AccelStart);
  Node.WriteAsSingle('AccelStop', AccelStop);
  Node.WriteAsSingle('MaxTurnAngle', MaxTurnAngle);
  Node.WriteAsString('AnimCycle', AnimCycle);
  Node.WriteAsString('AnimStart', AnimStart);
  Node.WriteAsString('AnimStop', AnimStop);
  Node.WriteAsString('AnimInc', AnimInc);
  Node.WriteAsString('AnimDec', AnimDec);
  Node.WriteAsString('AnimTLeft', AnimTLeft);
  Node.WriteAsString('AnimTRight', AnimTRight);
end;

{ @routine $871E24 TXTrackPointMoveInfo_SetAnimCycle }
procedure TXTrackPointMoveInfo.SetAnimCycle(const Value: AnsiString);
begin
  AnimCycle := Value;
  AnimCycleIndex := -1;
end;
{ @end $871E24 }

{ @routine $871E40 TXTrackPointMoveInfo_SetAnimDec }
procedure TXTrackPointMoveInfo.SetAnimDec(const Value: AnsiString);
begin
  AnimDec := Value;
  AnimDecIndex := -1;
end;
{ @end $871E40 }

{ @routine $871E5C TXTrackPointMoveInfo_SetAnimInc }
procedure TXTrackPointMoveInfo.SetAnimInc(const Value: AnsiString);
begin
  AnimInc := Value;
  AnimIncIndex := -1;
end;
{ @end $871E5C }

{ @routine $871E78 TXTrackPointMoveInfo_SetAnimStart }
procedure TXTrackPointMoveInfo.SetAnimStart(const Value: AnsiString);
begin
  AnimStart := Value;
  AnimStartIndex := -1;
end;
{ @end $871E78 }

{ @routine $871E94 TXTrackPointMoveInfo_SetAnimStop }
procedure TXTrackPointMoveInfo.SetAnimStop(const Value: AnsiString);
begin
  AnimStop := Value;
  AnimStopIndex := -1;
end;
{ @end $871E94 }

{ @routine $871EB0 TXTrackPointMoveInfo_SetAnimTLeft }
procedure TXTrackPointMoveInfo.SetAnimTLeft(const Value: AnsiString);
begin
  AnimTLeft := Value;
  AnimTLeftIndex := -1;
end;
{ @end $871EB0 }

{ @routine $871ECC TXTrackPointMoveInfo_SetAnimTRight }
procedure TXTrackPointMoveInfo.SetAnimTRight(const Value: AnsiString);
begin
  AnimTRight := Value;
  AnimTRightIndex := -1;
end;
{ @end $871ECC }

{ @routine $871EE8 TXTrackPointMoveInfo_GetAnimIndexCycle }
function TXTrackPointMoveInfo.GetAnimIndexCycle(GameObject: TOSWBaseSceneObject): Integer;
begin
  if (AnimCycleIndex < 0) and (AnimCycle <> '') then
    AnimCycleIndex := TXGameObject(GameObject).GetLODActor.Animations.FindIndex(AnimCycle);
  Result := AnimCycleIndex;
end;
{ @end $871EE8 }

{ @routine $871F18 TXTrackPointMoveInfo_GetAnimIndexDec }
function TXTrackPointMoveInfo.GetAnimIndexDec(GameObject: TOSWBaseSceneObject): Integer;
begin
  if (AnimDecIndex < 0) and (AnimDec <> '') then
    AnimDecIndex := TXGameObject(GameObject).GetLODActor.Animations.FindIndex(AnimDec);
  Result := AnimDecIndex;
end;
{ @end $871F18 }

{ @routine $871F48 TXTrackPointMoveInfo_GetAnimIndexInc }
function TXTrackPointMoveInfo.GetAnimIndexInc(GameObject: TOSWBaseSceneObject): Integer;
begin
  if (AnimIncIndex < 0) and (AnimInc <> '') then
    AnimIncIndex := TXGameObject(GameObject).GetLODActor.Animations.FindIndex(AnimInc);
  Result := AnimIncIndex;
end;
{ @end $871F48 }

{ @routine $871F78 TXTrackPointMoveInfo_GetAnimIndexStart }
function TXTrackPointMoveInfo.GetAnimIndexStart(GameObject: TOSWBaseSceneObject): Integer;
begin
  if (AnimStartIndex < 0) and (AnimStart <> '') then
    AnimStartIndex := TXGameObject(GameObject).GetLODActor.Animations.FindIndex(AnimStart);
  Result := AnimStartIndex;
end;
{ @end $871F78 }

{ @routine $871FA8 TXTrackPointMoveInfo_GetAnimIndexStop }
function TXTrackPointMoveInfo.GetAnimIndexStop(GameObject: TOSWBaseSceneObject): Integer;
begin
  if (AnimStopIndex < 0) and (AnimStop <> '') then
    AnimStopIndex := TXGameObject(GameObject).GetLODActor.Animations.FindIndex(AnimStop);
  Result := AnimStopIndex;
end;
{ @end $871FA8 }

{ @routine $871FD8 TXTrackPointMoveInfo_GetAnimIndexTLeft }
function TXTrackPointMoveInfo.GetAnimIndexTLeft(GameObject: TOSWBaseSceneObject): Integer;
begin
  if (AnimTLeftIndex < 0) and (AnimTLeft <> '') then
    AnimTLeftIndex := TXGameObject(GameObject).GetLODActor.Animations.FindIndex(AnimTLeft);
  Result := AnimTLeftIndex;
end;
{ @end $871FD8 }

{ @routine $872008 TXTrackPointMoveInfo_GetAnimIndexTRight }
function TXTrackPointMoveInfo.GetAnimIndexTRight(GameObject: TOSWBaseSceneObject): Integer;
begin
  if (AnimTRightIndex < 0) and (AnimTRight <> '') then
    AnimTRightIndex := TXGameObject(GameObject).GetLODActor.Animations.FindIndex(AnimTRight);
  Result := AnimTRightIndex;
end;
{ @end $872008 }

{ @routine $872038 TXTrackPointPreset_Create }
constructor TXTrackPointPreset.Create;
begin
  Moves := TPersistentObjectList.Create;
  Name := 'noname';
  MaxTurnAngle := 0;
  MaxStrafeDist := 0;
  MinSpeed := 0;
  MaxSpeed := 0;
  AnimIdleTurnLeftIndex := -1;
  AnimIdleTurnRightIndex := -1;
  AnimIdleIndex := -1;
  AnimForwardIndex := -1;
  AnimBackwardIndex := -1;
  AnimLeftIndex := -1;
  AnimRightIndex := -1;
end;
{ @end $872038 }

{ @routine $8720D8 TXTrackPointPreset_Destroy }
destructor TXTrackPointPreset.Destroy;
begin
  Clear;
  Moves.Free;
end;
{ @end $8720D8 }

procedure TXTrackPointPreset.Delete(Index: Integer);
begin
  if Cardinal(Index) < Moves.Count then Moves.DeleteAndFree(Index);
end;

{ @routine $872100 TXTrackPointPreset_Add }
function TXTrackPointPreset.Add: TXTrackPointMoveInfo;
begin
  Result := TXTrackPointMoveInfo.Create(Self);
  Moves.Add(Result);
end;
{ @end $872100 }

{ @routine $872124 TXTrackPointPreset_Clear }
procedure TXTrackPointPreset.Clear;
begin
  Moves.Clean;
end;
{ @end $872124 }

{ @routine $872130 TXTrackPointPreset_GetItemByIndex }
function TXTrackPointPreset.GetItemByIndex(Index: Integer): TXTrackPointMoveInfo;
begin
  if Cardinal(Index) < Moves.Count then Result := TXTrackPointMoveInfo(Moves.List^[Index])
  else Result := nil;
end;
{ @end $872130 }

{ @routine $872164 TXTrackPointPreset_IndexOf }
function TXTrackPointPreset.IndexOf(Value: TXTrackPointMoveInfo): Integer;
begin
  Result := Moves.IndexOf(Value);
end;
{ @end $872164 }

{ @routine $872170 TXTrackPointPreset_Resort }
procedure TXTrackPointPreset.Resort;
var I, J: Integer;
  A, B: TXTrackPointMoveInfo;
begin
  for I := GetCount - 1 downto 1 do
  begin
    A := TXTrackPointMoveInfo(Moves.List^[I]);
    for J := I - 1 downto 0 do
    begin
      B := TXTrackPointMoveInfo(Moves.List^[J]);
      if A.MinSpeed < B.MinSpeed then
      begin
        Moves.Exchange(I, J);
        A := B;
      end;
    end;
  end;
  for I := 0 to GetCount - 2 do
  begin
    A := TXTrackPointMoveInfo(Moves.List^[I]);
    B := TXTrackPointMoveInfo(Moves.List^[I + 1]);
    A.MaxSpeed := B.MinSpeed;
    A.Index := I;
  end;
  if GetCount > 0 then
  begin
    TXTrackPointMoveInfo(Moves.Last).MaxSpeed := Infinity;
    TXTrackPointMoveInfo(Moves.Last).Index := GetCount - 1;
  end;
end;
{ @end $872170 }

{ @routine $872228 TXTrackPointPreset_GetCount }
function TXTrackPointPreset.GetCount: Integer;
begin
  Result := Moves.Count;
end;
{ @end $872228 }

{ @routine $872230 TXTrackPointPreset_GetIsValid }
function TXTrackPointPreset.GetIsValid: Boolean;
begin
  Result := Moves.Count > 0;
end;
{ @end $872230 }

{ @routine $87223C TXTrackPointMoveInfo_GetNext }
function TXTrackPointMoveInfo.GetNext: TXTrackPointMoveInfo;
begin
  if (Owner <> nil) and (Index < Owner.GetCount - 1) then Result := Owner.GetItemByIndex(Index + 1)
  else Result := Self;
end;
{ @end $87223C }

{ @routine $872268 TXTrackPointMoveInfo_GetPrev }
function TXTrackPointMoveInfo.GetPrev: TXTrackPointMoveInfo;
begin
  if (Owner <> nil) and (Index > 0) then Result := Owner.GetItemByIndex(Index - 1)
  else Result := Self;
end;
{ @end $872268 }

{ @routine $872284 TXTrackPointPreset_LoadFromStruct }
procedure TXTrackPointPreset.LoadFromStruct(Node: TOSWParserStruct);
var I: Integer;
begin
  Clear;
  if Node = nil then Exit;
  Name := Node.ReadAsString('Name', Name);
  MaxTurnAngle := Node.ReadAsSingle('MaxTurnAngle', MaxTurnAngle);
  MaxStrafeDist := Node.ReadAsSingle('MaxStrafeDist', MaxStrafeDist);
  StrafeMoveStep := Node.ReadAsSingle('StrafeMoveStep', StrafeMoveStep);
  MinSpeed := Node.ReadAsSingle('MinMoveStep', MinSpeed);
  MaxSpeed := Node.ReadAsSingle('MaxMoveStep', MaxSpeed);
  ZeroStart := Node.ReadAsBoolean('ZeroStart', ZeroStart);
  SlowSpeedDist := Node.ReadAsSingle('SlowSpeedDist', SlowSpeedDist);
  SetAnimIdleTurnLeft(Node.ReadAsString('AnimIdleTurnLeft', AnimIdleTurnLeft));
  SetAnimIdleTurnRight(Node.ReadAsString('AnimIdleTurnRight', AnimIdleTurnRight));
  SetAnimIdle(Node.ReadAsString('AnimIdle', AnimIdle));
  SetAnimIdleStop(Node.ReadAsString('AnimIdleStop', AnimIdleStop));
  SetAnimForward(Node.ReadAsString('AnimForward', AnimForward));
  SetAnimBackward(Node.ReadAsString('AnimBackward', AnimBackward));
  SetAnimLeft(Node.ReadAsString('AnimLeft', AnimLeft));
  SetAnimRight(Node.ReadAsString('AnimRight', AnimRight));
  Node := Node.GetChild('Items');
  if Node <> nil then
    for I := 0 to Node.GetCount - 1 do Add.LoadFromStruct(Node.GetChildByIndex(I));
  Resort;
end;
{ @end $872284 }

procedure TXTrackPointPreset.SaveToStruct(Node: TOSWParserStruct);
var
  I: Integer;
begin
  if Node = nil then Exit;
  Node.WriteAsString('Name', Name);
  Node.WriteAsSingle('MaxTurnAngle', MaxTurnAngle);
  Node.WriteAsSingle('MaxStrafeDist', MaxStrafeDist);
  Node.WriteAsSingle('StrafeMoveStep', StrafeMoveStep);
  Node.WriteAsSingle('MinMoveStep', MinSpeed);
  Node.WriteAsSingle('MaxMoveStep', MaxSpeed);
  Node.WriteAsBoolean('ZeroStart', ZeroStart);
  Node.WriteAsSingle('SlowSpeedDist', SlowSpeedDist);
  Node.WriteAsString('AnimIdleTurnLeft', AnimIdleTurnLeft);
  Node.WriteAsString('AnimIdleTurnRight', AnimIdleTurnRight);
  Node.WriteAsString('AnimIdle', AnimIdle);
  Node.WriteAsString('AnimIdleStop', AnimIdleStop);
  Node.WriteAsString('AnimForward', AnimForward);
  Node.WriteAsString('AnimBackward', AnimBackward);
  Node.WriteAsString('AnimLeft', AnimLeft);
  Node.WriteAsString('AnimRight', AnimRight);
  Node := Node.AddChild('Items');
  for I := 0 to GetCount - 1 do
    GetItemByIndex(I).SaveToStruct(Node.AddChild('*'));
end;

{ @routine $87262C TXTrackPointLibrary_Create }
constructor TXTrackPointLibrary.Create;
begin
  Items := TPersistentObjectList.Create;
end;
{ @end $87262C }

{ @routine $872668 TXTrackPointLibrary_Destroy }
destructor TXTrackPointLibrary.Destroy;
begin
  Clear;
  Items.Free;
  inherited Destroy;
end;
{ @end $872668 }

{ @routine $87269C TXTrackPointLibrary_Add }
function TXTrackPointLibrary.Add: TXTrackPointPreset;
begin
  Result := TXTrackPointPreset.Create;
  Items.Add(Result);
end;
{ @end $87269C }

{ @routine $8726C0 TXTrackPointLibrary_Clear }
procedure TXTrackPointLibrary.Clear;
begin
  Items.Clean;
end;
{ @end $8726C0 }

procedure TXTrackPointLibrary.Delete(Index: Integer);
begin
  if Cardinal(Index) < Items.Count then Items.DeleteAndFree(Index);
end;

{ @routine $8726CC TXTrackPointLibrary_GetCount }
function TXTrackPointLibrary.GetCount: Integer;
begin
  Result := Items.Count;
end;
{ @end $8726CC }

{ @routine $8726D4 TXTrackPointLibrary_GetItemByIndex }
function TXTrackPointLibrary.GetItemByIndex(Index: Integer): TXTrackPointPreset;
begin
  if Cardinal(Index) < Items.Count then Result := TXTrackPointPreset(Items.List^[Index])
  else Result := nil;
end;
{ @end $8726D4 }

{ @routine $872708 TXTrackPointLibrary_GetItemByName }
function TXTrackPointLibrary.GetItemByName(const Name: AnsiString): TXTrackPointPreset;
var I: Integer;
begin
  for I := GetCount - 1 downto 0 do
  begin
    Result := GetItemByIndex(I);
    if SameText(Result.Name, Name) then Exit;
  end;
  Result := nil;
end;
{ @end $872708 }

function TXTrackPointLibrary.IndexOf(Preset: TXTrackPointPreset): Integer;
begin
  Result := Items.IndexOf(Preset);
end;

{ @routine $872748 TXTrackPointLibrary_LoadFromStruct }
procedure TXTrackPointLibrary.LoadFromStruct(Node: TOSWParserStruct);
var I: Integer;
begin
  Clear;
  if Node = nil then Exit;
  for I := 0 to Node.GetCount - 1 do Add.LoadFromStruct(Node.GetChildByIndex(I));
end;
{ @end $872748 }

procedure TXTrackPointLibrary.SaveToStruct(Node: TOSWParserStruct);
var
  I: Integer;
begin
  if Node = nil then Exit;
  for I := 0 to GetCount - 1 do
    GetItemByIndex(I).SaveToStruct(Node.AddChild('*'));
end;

{ @routine $87278C TXTrackPointLibrary_LoadFromFile }
procedure TXTrackPointLibrary.LoadFromFile(const Path: AnsiString);
var Parser: TOSWParserEx;
begin
  FileName := Path;
  Parser := TOSWParserEx.Create;
  Parser.LoadFromFile(Path);
  LoadFromStruct(Parser.GetSection(0));
  Parser.Free;
end;
{ @end $87278C }

procedure TXTrackPointLibrary.SaveToFile(const Path: AnsiString);
var
  Parser: TOSWParserEx;
begin
  FileName := Path;
  Parser := TOSWParserEx.Create;
  SaveToStruct(Parser.AddSection(nil, '', '', ''));
  Parser.SaveToFile(Path);
  Parser.Free;
end;

{ @routine $8727D4 TXTrackPointPreset_SetAnimIdle }
procedure TXTrackPointPreset.SetAnimIdle(const Value: AnsiString);
begin
  AnimIdle := Value;
  AnimIdleIndex := -1;
end;
{ @end $8727D4 }

{ @routine $8727F0 TXTrackPointPreset_SetAnimIdleStop }
procedure TXTrackPointPreset.SetAnimIdleStop(const Value: AnsiString);
begin
  AnimIdleStop := Value;
  AnimIdleStopIndex := -1;
end;
{ @end $8727F0 }

{ @routine $87280C TXTrackPointPreset_SetAnimIdleTurnLeft }
procedure TXTrackPointPreset.SetAnimIdleTurnLeft(const Value: AnsiString);
begin
  AnimIdleTurnLeft := Value;
  AnimIdleTurnLeftIndex := -1;
end;
{ @end $87280C }

{ @routine $872828 TXTrackPointPreset_SetAnimIdleTurnRight }
procedure TXTrackPointPreset.SetAnimIdleTurnRight(const Value: AnsiString);
begin
  AnimIdleTurnRight := Value;
  AnimIdleTurnRightIndex := -1;
end;
{ @end $872828 }

{ @routine $872844 TXTrackPointPreset_SetAnimForward }
procedure TXTrackPointPreset.SetAnimForward(const Value: AnsiString);
begin
  AnimForward := Value;
  AnimForwardIndex := -1;
end;
{ @end $872844 }

{ @routine $872860 TXTrackPointPreset_SetAnimBackward }
procedure TXTrackPointPreset.SetAnimBackward(const Value: AnsiString);
begin
  AnimBackward := Value;
  AnimBackwardIndex := -1;
end;
{ @end $872860 }

{ @routine $87287C TXTrackPointPreset_SetAnimLeft }
procedure TXTrackPointPreset.SetAnimLeft(const Value: AnsiString);
begin
  AnimLeft := Value;
  AnimLeftIndex := -1;
end;
{ @end $87287C }

{ @routine $872898 TXTrackPointPreset_SetAnimRight }
procedure TXTrackPointPreset.SetAnimRight(const Value: AnsiString);
begin
  AnimRight := Value;
  AnimRightIndex := -1;
end;
{ @end $872898 }

{ @routine $8728B4 TXTrackPointPreset_GetAnimIndexIdle }
function TXTrackPointPreset.GetAnimIndexIdle(GameObject: TOSWBaseSceneObject): Integer;
begin
  if (AnimIdleIndex < 0) and (AnimIdle <> '') then
    AnimIdleIndex := TXGameObject(GameObject).GetLODActor.Animations.FindIndex(AnimIdle);
  Result := AnimIdleIndex;
end;
{ @end $8728B4 }

{ @routine $8728E4 TXTrackPointPreset_GetAnimIndexIdleStop }
function TXTrackPointPreset.GetAnimIndexIdleStop(GameObject: TOSWBaseSceneObject): Integer;
begin
  if (AnimIdleStopIndex < 0) and (AnimIdleStop <> '') then
    AnimIdleStopIndex := TXGameObject(GameObject).GetLODActor.Animations.FindIndex(AnimIdleStop);
  Result := AnimIdleStopIndex;
end;
{ @end $8728E4 }

{ @routine $872914 TXTrackPointPreset_GetAnimIndexIdleTurnLeft }
function TXTrackPointPreset.GetAnimIndexIdleTurnLeft(GameObject: TOSWBaseSceneObject): Integer;
begin
  if (AnimIdleTurnLeftIndex < 0) and (AnimIdleTurnLeft <> '') then
    AnimIdleTurnLeftIndex := TXGameObject(GameObject).GetLODActor.Animations.FindIndex(AnimIdleTurnLeft);
  Result := AnimIdleTurnLeftIndex;
end;
{ @end $872914 }

{ @routine $872944 TXTrackPointPreset_GetAnimIndexIdleTurnRight }
function TXTrackPointPreset.GetAnimIndexIdleTurnRight(GameObject: TOSWBaseSceneObject): Integer;
begin
  if (AnimIdleTurnRightIndex < 0) and (AnimIdleTurnRight <> '') then
    AnimIdleTurnRightIndex := TXGameObject(GameObject).GetLODActor.Animations.FindIndex(AnimIdleTurnRight);
  Result := AnimIdleTurnRightIndex;
end;
{ @end $872944 }

{ @routine $872974 TXTrackPointPreset_GetAnimIndexForward }
function TXTrackPointPreset.GetAnimIndexForward(GameObject: TOSWBaseSceneObject): Integer;
begin
  if (AnimForwardIndex < 0) and (AnimForward <> '') then
    AnimForwardIndex := TXGameObject(GameObject).GetLODActor.Animations.FindIndex(AnimForward);
  Result := AnimForwardIndex;
end;
{ @end $872974 }

{ @routine $8729A4 TXTrackPointPreset_GetAnimIndexBackward }
function TXTrackPointPreset.GetAnimIndexBackward(GameObject: TOSWBaseSceneObject): Integer;
begin
  if (AnimBackwardIndex < 0) and (AnimBackward <> '') then
    AnimBackwardIndex := TXGameObject(GameObject).GetLODActor.Animations.FindIndex(AnimBackward);
  Result := AnimBackwardIndex;
end;
{ @end $8729A4 }

{ @routine $8729D4 TXTrackPointPreset_GetAnimIndexLeft }
function TXTrackPointPreset.GetAnimIndexLeft(GameObject: TOSWBaseSceneObject): Integer;
begin
  if (AnimLeftIndex < 0) and (AnimLeft <> '') then
    AnimLeftIndex := TXGameObject(GameObject).GetLODActor.Animations.FindIndex(AnimLeft);
  Result := AnimLeftIndex;
end;
{ @end $8729D4 }

{ @routine $872A04 TXTrackPointPreset_GetAnimIndexRight }
function TXTrackPointPreset.GetAnimIndexRight(GameObject: TOSWBaseSceneObject): Integer;
begin
  if (AnimRightIndex < 0) and (AnimRight <> '') then
    AnimRightIndex := TXGameObject(GameObject).GetLODActor.Animations.FindIndex(AnimRight);
  Result := AnimRightIndex;
end;
{ @end $872A04 }

// @unit-initialization $872A64
// @unit-finalization $872A34
initialization
finalization
end.
