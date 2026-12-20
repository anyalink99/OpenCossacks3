unit XFOWRender;
{$I oc3.inc}

{ The fog-of-war renderer (native unit XFOWRender, 0x761D44..0x7645BB): the line-of-sight grid TLOSData
  (TLOSInfo cells), the fade grid TFOWLerpData (TFOWLerpInfo cells) and the scene object TOSWFOWRender that
  propagates sight over the grid while the game progresses and draws the fog as a coloured mesh.
  Translated from this repository's decomp/ recovery and the disassembly of the game binary.
  The FOW state is visual only (not saved, not sent): the layouts are kept as in the game anyway. }

interface

uses
  Classes, OSWPersistentClasses, OSWScene, OSWVectorLists, OSWVectorTypes, OSWMisc, OSWTexture, dsBase;

type
  TLOSInfo = class;
  TLOSData = class;
  TFOWLerpInfo = class;
  TFOWLerpData = class;
  TOSWFOWRender = class;

  { One cell of the line-of-sight grid (VMT 0x761D90, size $20). }
  TLOSInfo = class(TObject)
  public
    FChangeTime: Double;                         { 08 }
    FSight: Integer;                             { 10 }
    FSightSource: Integer;                       { 14 }
    FAppliedSight: Integer;                      { 18 }
    FRunEnd: Integer;                            { 1C }
    function Sub_00761FE4: Single;               { visibility: 0 when seen, else 1 }
  end;

  TLOSInfoArray = array[0..$0FFFFFF] of TLOSInfo;
  PLOSInfoArray = ^TLOSInfoArray;

  { The line-of-sight grid (VMT 0x761DE8, size $64). }
  TLOSData = class(TObject)
  public
    FCount: Integer;                             { 04 }
    FWidth: Integer;                             { 08 }
    FHeight: Integer;                            { 0C }
    FCells: PLOSInfoArray;                       { 10 }
    FPhase: Integer;                             { 14 }
    FUnknown18: Integer;                         { 18 no access in the game }
    FUnknown1C: Integer;                         { 1C }
    FUnknown20: Integer;                         { 20 }
    FUnknown24: Integer;                         { 24 }
    FElapsed: Double;                            { 28 }
    FMeasureTime: Boolean;                       { 30 }
    FUnknown34: Integer;                         { 34 }
    FSetting38: Integer;                         { 38 }
    FSetting3C: Integer;                         { 3C }
    FGroups: TPersistentObjectList;              { 40 players whose objects give sight }
    FObjects: TPersistentObjectList;             { 44 single objects that give sight }
    FScript: TDSBaseObject;                      { 48 script function (+04 name, +14 code) }
    FDefaultRadius: Integer;                     { 4C }
    FCurrentTime: Double;                        { 50 }
    FGroupCursor: Integer;                       { 58 }
    FObjectCursor: Integer;                      { 5C }
    FBudget: Integer;                            { 60 }
    constructor Create;                                          { 0x762150 }
    destructor Destroy; override;                                { 0x7621C8 }
    function GetRadius(AObject: TObject): Integer;               { 0x762024 }
    function Sub_00762024(AObject: TObject): Integer;
    function Sub_007620C4: AnsiString;                           { GetScriptName }
    procedure Sub_007620EC(const Value: AnsiString);             { SetScriptName }
    procedure Sub_00762110;                                      { FreeCells }
    procedure Sub_00762130(Value: Integer);                      { SetCount }
    procedure Sub_00762210(Src: TLOSData);                       { Assign }
    procedure Sub_007622C4(W, H: Integer);                       { Resize }
    function Sub_00762324(X, Z: Single): TLOSInfo;               { CellAt }
    procedure Sub_007623F0(X, Y: Integer);                       { SpreadVertical }
    procedure Sub_00762590(Budget: Integer);                     { Collect }
    procedure Sub_007628E4(X, Y: Integer);                       { PropagateHorizontal }
    procedure Sub_00762A14(X, Y: Integer);                       { PropagateVertical }
    procedure Sub_00762B48;                                      { UpdateAll }
    function Sub_00762C10: Boolean;                              { UpdateStep }
    property Field40: TPersistentObjectList read FGroups;
    property Field44: TPersistentObjectList read FObjects;
    property Field4C: Integer read FDefaultRadius write FDefaultRadius;
    property Field60: Integer read FBudget write FBudget;
  end;

  { One cell of the fade grid (VMT 0x761E40, size $1C). }
  TFOWLerpInfo = class(TObject)
  public
    FStartTime: Double;                          { 08 }
    FValue: Single;                              { 10 }
    FStartValue: Single;                         { 14 }
    FTargetValue: Single;                        { 18 }
  end;

  TFOWLerpInfoArray = array[0..$0FFFFFF] of TFOWLerpInfo;
  PFOWLerpInfoArray = ^TFOWLerpInfoArray;

  { The fade grid (VMT 0x761E9C, size $14). }
  TFOWLerpData = class(TObject)
  public
    FCount: Integer;                             { 04 }
    FWidth: Integer;                             { 08 }
    FHeight: Integer;                            { 0C }
    FItems: PFOWLerpInfoArray;                   { 10 }
    destructor Destroy; override;                                { 0x762D50 }
    procedure Sub_00762D10;                                      { FreeCells }
    procedure Sub_00762D30(Value: Integer);                      { SetCount }
    procedure Sub_00762D88(Src: TFOWLerpData);                   { Assign }
    procedure Sub_00762DF8(W, H: Integer);                       { Resize }
  end;

  TFOWViewQuad = array[0..3] of TAffineVector;

  { The fog-of-war scene object (VMT 0x761EF8, size $120). }
  TOSWFOWRender = class(TOSWBaseSceneObject)
  public   { PORT: fields read by other units }
    FCurrentTime: Double;                        { A0 }
    FField0316: Single;                          { A8 fade speed }
    FField0314: Single;                          { AC height of the fog mesh }
    FField0317: Boolean;                         { B0 textured }
    FField0311: TVector;                         { B4 colour }
    FField0145: Boolean;                         { C4 LOS prepared }
    FField0426: TLOSData;                        { C8 }
    FLerpData: TFOWLerpData;                     { CC }
    FVertices: TAffineVectorList;                { D0 }
    FTexCoords: TTexPointList;                   { D4 }
    FColors: TVectorList;                        { D8 }
    FIndices: TIntegerList;                      { DC }
    FField1009: TFOWViewQuad;                    { E0 view quad on the ground }
    FField0312: Boolean;                         { 110 scale the fade by the game speed }
    FPCFSmooth: Boolean;                         { 111 }
    FPCFFactor: Single;                          { 114 }
    FAASmooth: Boolean;                          { 118 }
    FAAFactor: Single;                           { 11C }
    constructor Create(AOwner: TComponent); override;            { 0x762E58 }
    destructor Destroy; override;                                { 0x762F1C }
    procedure Assign(Source: TPersistent); override;             { 0x763044 }
    procedure Sub_00890850(const ProgressTime: TProgressTimes); override; { 0x76441C DoProgress }
    procedure Sub_004C9A0C(var rci: TRenderContextInfo); override;        { 0x764144 BuildList }
    procedure Sub_00762F84(Source: TPersistent);                 { AssignFOW }
    procedure Sub_00763070;                                      { Reset }
    procedure Sub_00763080;                                      { BuildMesh }
    procedure Sub_00764498(AWidth, AHeight: Integer);            { SetSize }
    procedure Sub_007644CC;                                      { PrepareLOS }
  end;

  TXFOWRender = TOSWFOWRender;

{ plain forms used by the script units }
function Sub_007620C4(Obj: TObject): AnsiString;
procedure Sub_007620EC(Obj: TObject; const S: AnsiString);
procedure Sub_00763070(R: TOSWFOWRender);

implementation

uses
  SysUtils, OSWGeometry, OSWOpenGL, OSWState, OSWCrossPlatform, XProject, XPlayer, XGameObject, XDMScript,
  XViewFrustum, XDateTimeManager;

const
  cHalf: Single = 0.5;
  cQuarter: Single = 0.25;

{ ------------------------------------------------------------------ TLOSInfo }

{ 0x761FE4 }
function TLOSInfo.Sub_00761FE4: Single;
begin
  if FAppliedSight > 0 then
    Result := 0
  else
    Result := 1;
end;

{ ------------------------------------------------------------------ TLOSData }

{ 0x762150 }
constructor TLOSData.Create;
begin
  inherited Create;
  FDefaultRadius := 1;
  FGroups := TPersistentObjectList.Create;
  FGroups.OwnsItems := False;
  FObjects := TPersistentObjectList.Create;
  FObjects.OwnsItems := False;
  FBudget := 1000;
  Sub_007622C4(32, 32);
end;

{ 0x7621C8 }
destructor TLOSData.Destroy;
begin
  Sub_00762110;
  Sub_00762130(0);
  FGroups.Free;
  FObjects.Free;
  inherited Destroy;
end;

{ 0x762024: the sight radius of an object: the script function if one is set, else the default }
function TLOSData.GetRadius(AObject: TObject): Integer;
begin
  if (FScript <> nil) and (FScript.FAddress <> nil) then
    XDMScript.Sub_007059F0(FScript.FAddress, [@Result, Pointer(AObject)])
  else
    Result := FDefaultRadius;
end;

function TLOSData.Sub_00762024(AObject: TObject): Integer;
begin
  Result := GetRadius(AObject);
end;

{ 0x7620C4 }
function TLOSData.Sub_007620C4: AnsiString;
begin
  if FScript <> nil then
    Result := FScript.FName
  else
    Result := '';
end;

{ 0x7620EC }
procedure TLOSData.Sub_007620EC(const Value: AnsiString);
begin
  if Value <> '' then
    FScript := TDSBaseObject(XDMScript.Sub_00705944.Sub_0070E9FC(Value))
  else
    FScript := nil;
end;

{ 0x762110 }
procedure TLOSData.Sub_00762110;
var
  I: Integer;
begin
  for I := FCount - 1 downto 0 do
    FCells^[I].Free;
end;

{ 0x762130 }
procedure TLOSData.Sub_00762130(Value: Integer);
begin
  if Value <> FCount then
  begin
    ReallocMem(FCells, Value * SizeOf(Pointer));
    FCount := Value;
  end;
end;

{ 0x762210 }
procedure TLOSData.Sub_00762210(Src: TLOSData);
var
  I: Integer;
  D, S: TLOSInfo;
begin
  if Src = nil then Exit;
  Sub_007622C4(Src.FWidth, Src.FHeight);
  for I := 0 to Src.FCount - 1 do
  begin
    D := FCells^[I];
    S := Src.FCells^[I];
    D.FChangeTime := S.FChangeTime;
    D.FSight := Src.FCells^[I].FSight;
    D.FSightSource := Src.FCells^[I].FSightSource;
    D.FAppliedSight := Src.FCells^[I].FAppliedSight;
    D.FRunEnd := Src.FCells^[I].FRunEnd;
  end;
  FSetting38 := Src.FSetting38;
  FSetting3C := Src.FSetting3C;
  FScript := Src.FScript;
  FDefaultRadius := Src.FDefaultRadius;
  FBudget := Src.FBudget;
  FGroups.Assign(Src.FGroups);
  FObjects.Assign(Src.FObjects);
end;

{ 0x7622C4 }
procedure TLOSData.Sub_007622C4(W, H: Integer);
var
  I: Integer;
begin
  if (W <> FWidth) or (H <> FHeight) then
  begin
    Sub_00762110;
    Sub_00762130(W * H);
    for I := 0 to FCount - 1 do
      FCells^[I] := TLOSInfo.Create;
    FWidth := W;
    FHeight := H;
  end;
end;

{ 0x762324 }
function TLOSData.Sub_00762324(X, Z: Single): TLOSInfo;
var
  HalfWidth, HalfHeight, I, J: Integer;
  CellWidth, CellHeight: Single;
begin
  HalfWidth := GProject.GetMapWidth div 2;
  HalfHeight := GProject.GetMapHeight div 2;
  CellWidth := GProject.GetMapWidth / FWidth;
  CellHeight := GProject.GetMapHeight / FHeight;
  I := OSWGeometry.Sub_004A6AA0((HalfWidth + X) / CellWidth);
  J := OSWGeometry.Sub_004A6AA0((HalfHeight + Z) / CellHeight);
  if (I >= 0) and (I < FWidth) and (J >= 0) and (J < FHeight) then
    Result := FCells^[I + FWidth * J]
  else
    Result := nil;
end;

{ the sight left at cell K when it comes from cell Src (shared by the spread routines) }
function LOSStrength(Data: TLOSData; Src, K: Integer): Integer;
var
  W: Integer;
begin
  W := Data.FWidth;
  Result := OSWGeometry.Sub_004A6D18(0, Data.FCells^[Src].FSight -
    OSWGeometry.Sub_004A6A5C(Sqrt(Sqr(Src mod W - K mod W) + Sqr(Src div W - K div W))));
end;

{ 0x7623F0 }
procedure TLOSData.Sub_007623F0(X, Y: Integer);
var
  I, J, K: Integer;
  Center, Source, Dest: TLOSInfo;
begin
  Center := FCells^[FWidth * Y + X];
  for I := Y to OSWGeometry.Sub_004A6D10(FHeight - 2, Center.FSight + Y) do
  begin
    J := FWidth * I + X;
    K := FWidth * (I + 1) + X;
    Source := FCells^[J];
    Dest := FCells^[K];
    if Source.FSight <= Dest.FSight then Break;
    Dest.FSightSource := Source.FSightSource;
    Dest.FSight := LOSStrength(Self, Dest.FSightSource, K);
  end;
  for I := Y downto OSWGeometry.Sub_004A6D18(1, Y - Center.FSight) do
  begin
    J := FWidth * I + X;
    K := FWidth * (I - 1) + X;
    Source := FCells^[J];
    Dest := FCells^[K];
    if Source.FSight <= Dest.FSight then Break;
    Dest.FSightSource := Source.FSightSource;
    Dest.FSight := LOSStrength(Self, Dest.FSightSource, K);
  end;
end;

{ 0x762590: applies the sight changes of the last pass and collects the sight sources, at most Budget objects
  per call (continues at the group/object cursors) }
procedure TLOSData.Sub_00762590(Budget: Integer);
var
  B: Boolean;
  Player: TXPlayer;
  Obj: TXGameObject;
  SX, SY: Single;
  HX, HY, Cnt, V, I, J, K, X, Y: Integer;
  C: TLOSInfo;
begin
  if (FGroupCursor = 0) and (FObjectCursor = 0) then
  begin
    K := 0;
    B := FCells^[K].FSight > 0;
    for I := 0 to FCount - 1 do
    begin
      C := FCells^[I];
      if C.FSight <> C.FAppliedSight then
      begin
        C.FAppliedSight := C.FSight;
        C.FChangeTime := FCurrentTime;
      end;
      if C.FSight <> 0 then
      begin
        C.FSight := 0;
        C.FSightSource := 0;
      end;
      if ((C.FAppliedSight > 0) <> B) or (I div FWidth > K div FWidth) then
      begin
        FCells^[K].FRunEnd := I - 1;
        K := I;
        B := FCells^[K].FAppliedSight > 0;
      end;
    end;
    FCells^[K].FRunEnd := FCount - 1;
  end;
  Cnt := 0;
  HX := GProject.GetMapWidth div 2;
  HY := GProject.GetMapHeight div 2;
  SX := GProject.GetMapWidth / FWidth;
  SY := GProject.GetMapHeight / FHeight;
  for I := FGroupCursor to FGroups.Count - 1 do
  begin
    Player := TXPlayer(FGroups.List^[I]);
    for J := FObjectCursor to Player.Sub_0078EDEC - 1 do
    begin
      Inc(Cnt);
      if Cnt > Budget then
      begin
        FObjectCursor := J;
        FGroupCursor := I;
        Exit;
      end;
      Obj := Player.Sub_0078E3E8(J);
      X := OSWGeometry.Sub_004A6AA0((HX + Obj.FPosition.FCoords[0]) / SX);
      Y := OSWGeometry.Sub_004A6AA0((HY + Obj.FPosition.FCoords[2]) / SY);
      if (X >= 0) and (X < FWidth) and (Y >= 0) and (Y < FHeight) then
      begin
        V := GetRadius(Obj);
        K := FWidth * Y + X;
        C := FCells^[K];
        if C.FSight < V then
        begin
          C.FSight := V;
          C.FSightSource := K;
          Sub_007623F0(X, Y);
        end;
      end;
    end;
    FObjectCursor := 0;
  end;
  for I := FObjectCursor to FObjects.Count - 1 do
  begin
    Inc(Cnt);
    if Cnt > Budget then
    begin
      FObjectCursor := I;
      FGroupCursor := FGroups.Count;
      Exit;
    end;
    Obj := TXGameObject(FObjects.List^[I]);
    X := OSWGeometry.Sub_004A6AA0((HX + Obj.FPosition.FCoords[0]) / SX);
    Y := OSWGeometry.Sub_004A6AA0((HY + Obj.FPosition.FCoords[2]) / SY);
    if (X >= 0) and (X < FWidth) and (Y >= 0) and (Y < FHeight) then
    begin
      V := GetRadius(Obj);
      K := FWidth * Y + X;
      C := FCells^[K];
      if C.FSight < V then
      begin
        C.FSight := V;
        C.FSightSource := K;
        Sub_007623F0(X, Y);
      end;
    end;
  end;
  FGroupCursor := 0;
  FObjectCursor := 0;
end;

{ 0x7628E4 }
procedure TLOSData.Sub_007628E4(X, Y: Integer);
var
  I, J: Integer;
  Source, Dest: TLOSInfo;
begin
  if X <= FWidth - 2 then
  begin
    I := FWidth * Y + X;
    J := FWidth * Y + X + 1;
    Source := FCells^[I];
    Dest := FCells^[J];
    if Source.FSight > Dest.FSight then
    begin
      Dest.FSightSource := Source.FSightSource;
      Dest.FSight := LOSStrength(Self, Dest.FSightSource, J);
    end;
    I := FWidth * Y + (FWidth - X - 1);
    J := FWidth * Y + (FWidth - X - 2);
    Source := FCells^[I];
    Dest := FCells^[J];
    if Source.FSight > Dest.FSight then
    begin
      Dest.FSightSource := Source.FSightSource;
      Dest.FSight := LOSStrength(Self, Dest.FSightSource, J);
    end;
  end;
end;

{ 0x762A14 }
procedure TLOSData.Sub_00762A14(X, Y: Integer);
var
  I, J: Integer;
  Source, Dest: TLOSInfo;
begin
  if Y <= FHeight - 2 then
  begin
    I := FWidth * Y + X;
    J := FWidth * (Y + 1) + X;
    Source := FCells^[I];
    Dest := FCells^[J];
    if Source.FSight > Dest.FSight then
    begin
      Dest.FSightSource := Source.FSightSource;
      Dest.FSight := LOSStrength(Self, Dest.FSightSource, J);
    end;
    I := FWidth * (FHeight - Y - 1) + X;
    J := FWidth * (FHeight - Y - 2) + X;
    Source := FCells^[I];
    Dest := FCells^[J];
    if Source.FSight > Dest.FSight then
    begin
      Dest.FSightSource := Source.FSightSource;
      Dest.FSight := LOSStrength(Self, Dest.FSightSource, J);
    end;
  end;
end;

{ 0x762B48 }
procedure TLOSData.Sub_00762B48;
var
  X, Y: Integer;
  StartTick, EndTick, Frequency: Int64;
begin
  if FMeasureTime then
  begin
    OSWCrossPlatform.Sub_00891638(Frequency);
    OSWCrossPlatform.Sub_00891630(StartTick);
  end;
  Sub_00762590(MaxInt);
  for Y := 0 to FHeight - 1 do
    for X := 0 to FWidth - 1 do
      Sub_007628E4(X, Y);
  for Y := 0 to FHeight - 1 do
    for X := 0 to FWidth - 1 do
      Sub_00762A14(X, Y);
  if FMeasureTime then
  begin
    OSWCrossPlatform.Sub_00891630(EndTick);
    FElapsed := (EndTick - StartTick) / Frequency;
  end;
end;

{ 0x762C10 }
function TLOSData.Sub_00762C10: Boolean;
var
  X, Y: Integer;
  StartTick, EndTick, Frequency: Int64;
begin
  if FMeasureTime then
  begin
    OSWCrossPlatform.Sub_00891638(Frequency);
    OSWCrossPlatform.Sub_00891630(StartTick);
  end;
  if FPhase > 2 then
    FPhase := 0;
  case FPhase of
    0: Sub_00762590(FBudget);
    1: for Y := 0 to FHeight - 1 do
         for X := 0 to FWidth - 1 do
           Sub_007628E4(X, Y);
    2: for Y := 0 to FHeight - 1 do
         for X := 0 to FWidth - 1 do
           Sub_00762A14(X, Y);
  end;
  if (FPhase > 0) or ((FGroupCursor = 0) and (FObjectCursor = 0)) then
    Inc(FPhase);
  if FMeasureTime then
  begin
    OSWCrossPlatform.Sub_00891630(EndTick);
    FElapsed := (EndTick - StartTick) / Frequency;
  end;
  Result := FPhase > 2;
end;

{ ------------------------------------------------------------------ TFOWLerpData }

{ 0x762D50 }
destructor TFOWLerpData.Destroy;
begin
  Sub_00762D10;
  Sub_00762D30(0);
  inherited Destroy;
end;

{ 0x762D10 }
procedure TFOWLerpData.Sub_00762D10;
var
  I: Integer;
begin
  for I := FCount - 1 downto 0 do
    FItems^[I].Free;
end;

{ 0x762D30 }
procedure TFOWLerpData.Sub_00762D30(Value: Integer);
begin
  if Value <> FCount then
  begin
    ReallocMem(FItems, Value * SizeOf(Pointer));
    FCount := Value;
  end;
end;

{ 0x762D88 }
procedure TFOWLerpData.Sub_00762D88(Src: TFOWLerpData);
var
  I: Integer;
begin
  if Src <> nil then
  begin
    Sub_00762DF8(Src.FWidth, Src.FHeight);
    for I := 0 to Src.FCount - 1 do
    begin
      FItems^[I].FStartTime := Src.FItems^[I].FStartTime;
      FItems^[I].FValue := Src.FItems^[I].FValue;
      FItems^[I].FStartValue := Src.FItems^[I].FStartValue;
      FItems^[I].FTargetValue := Src.FItems^[I].FTargetValue;
    end;
  end;
end;

{ 0x762DF8 }
procedure TFOWLerpData.Sub_00762DF8(W, H: Integer);
var
  I: Integer;
begin
  if (W <> FWidth) or (H <> FHeight) then
  begin
    Sub_00762D10;
    Sub_00762D30(W * H);
    for I := 0 to FCount - 1 do
      FItems^[I] := TFOWLerpInfo.Create;
    FWidth := W;
    FHeight := H;
  end;
end;

{ ------------------------------------------------------------------ TOSWFOWRender }

{ 0x762E58 }
constructor TOSWFOWRender.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  FObjectStyle := [osDirectDraw, osNoVisibilityCulling];       { byte $09 at 0x762F18 }
  FField0426 := TLOSData.Create;
  FLerpData := TFOWLerpData.Create;
  FField0316 := 1;
  FField0311 := clrBlack;                                      { OSWTexture 0x8F58CC }
  FField0317 := False;
  FField0145 := False;
  FField0312 := False;
  FPCFSmooth := False;
  FPCFFactor := 0.75;
  FAASmooth := False;
  FAAFactor := 1;
  SetVisible(False);
end;

{ 0x762F1C }
destructor TOSWFOWRender.Destroy;
begin
  FField0426.Free;
  FLerpData.Free;
  FVertices.Free;
  FTexCoords.Free;
  FColors.Free;
  FIndices.Free;
  inherited Destroy;
end;

{ 0x762F84 }
procedure TOSWFOWRender.Sub_00762F84(Source: TPersistent);
var
  Src: TOSWFOWRender;
  P: PByte;
begin
  if not (Source is TOSWFOWRender) then Exit;
  Src := TOSWFOWRender(Source);
  FField0426.Sub_00762210(Src.FField0426);
  FLerpData.Sub_00762D88(Src.FLerpData);
  FField0314 := Src.FField0314;
  FField0316 := Src.FField0316;
  FField0311 := Src.FField0311;
  { PORT: quirk of the game: the colour copy (rep movsd) leaves EDI = @Self.FField0311 + 16 = Self + $C4, and the
    remaining fields are then read relative to that register (0x762FF0..0x763032), i.e. from Self + $C4 + offset,
    past the end of the instance (size $120). Reproduced literally. }
  P := PByte(Self) + $C4;
  FField0317 := PBoolean(P + $B0)^;
  FField0312 := PBoolean(P + $110)^;
  FPCFSmooth := PBoolean(P + $111)^;
  FPCFFactor := PSingle(P + $114)^;
  FAASmooth := PBoolean(P + $118)^;
  FAAFactor := PSingle(P + $11C)^;
  FField0145 := False;
end;

{ 0x763044 }
procedure TOSWFOWRender.Assign(Source: TPersistent);
begin
  if Source is TOSWFOWRender then
    Sub_00762F84(Source);
  inherited Assign(Source);
end;

{ 0x763070 }
procedure TOSWFOWRender.Sub_00763070;
begin
  FField0145 := False;
  Sub_007644CC;
end;

{ 0x763080: builds the fog mesh over the visible part of the grid (9 vertices / 8 triangles per cell) }
procedure TOSWFOWRender.Sub_00763080;
var
  CW, CH, HX, HY, Avg, Scale: Single;
  NW, NH, XR, XL, YB, YM: Integer;
  J24, K, Idx, I, J, X0, Y0, X1, Y1, HW, HH: Integer;
  N0, N1, N2, N3, N4, N5, N6, N7, Cn: Integer;
  B, X, Y, M: Integer;
  PC: TFOWLerpInfo;
  A, BV, P, S1, S2: TAffineVector;
  Corn: array[0..3] of TAffineVector;
  LOS: TLOSData;
  Lerp: TFOWLerpData;
begin
  if FField0312 then
    Scale := GProject.GetDateTimeManager.GetCurrentIntervalFactor * FField0316
  else
    Scale := FField0316;
  if FVertices = nil then
  begin
    FVertices := TAffineVectorList.Create;
    FVertices.FClearReleasesMemory := False;
    FVertices.Sub_004A96A4(False);
    FTexCoords := TTexPointList.Create;
    FTexCoords.FClearReleasesMemory := False;
    FTexCoords.Sub_004A96A4(False);
    FColors := TVectorList.Create;
    FColors.FClearReleasesMemory := False;
    FColors.Sub_004A96A4(False);
    FIndices := TIntegerList.Create;
    FIndices.FClearReleasesMemory := False;
    FIndices.Sub_004A96A4(False);
  end;
  LOS := FField0426;
  Lerp := FLerpData;
  XViewFrustum.Sub_00828E3C(FField1009, A, BV);
  HX := -GProject.GetMapWidth * cHalf;
  HY := -GProject.GetMapHeight * cHalf;
  HW := GProject.GetMapWidth div 2;
  HH := GProject.GetMapHeight div 2;
  CW := GProject.GetMapWidth / LOS.FWidth;
  CH := GProject.GetMapHeight / LOS.FHeight;
  X0 := OSWGeometry.Sub_004A6E54(OSWGeometry.Sub_004A6AA0((HW + A[0]) / CW), 0, LOS.FWidth - 1);
  Y0 := OSWGeometry.Sub_004A6E54(OSWGeometry.Sub_004A6AA0((HH + A[2]) / CH), 0, LOS.FHeight - 1);
  X1 := OSWGeometry.Sub_004A6E54(OSWGeometry.Sub_004A6AA0((HW + BV[0]) / CW), 0, LOS.FWidth - 1);
  Y1 := OSWGeometry.Sub_004A6E54(OSWGeometry.Sub_004A6AA0((HH + BV[2]) / CH), 0, LOS.FHeight - 1);
  S2 := OSWGeometry.Sub_004A368C(XVector, CW * cHalf);
  S1 := OSWGeometry.Sub_004A368C(ZVector, CH * cHalf);
  Corn[0] := OSWGeometry.Sub_004A2504(S1, S2);
  Corn[1] := OSWGeometry.Sub_004A2338(S1, S2);
  Corn[2] := OSWGeometry.Sub_004A2338(OSWGeometry.Sub_004A3564(S1), S2);
  Corn[3] := OSWGeometry.Sub_004A2504(OSWGeometry.Sub_004A3564(S1), S2);
  K := (X1 - X0 + 1) * (Y1 - Y0 + 1);
  FVertices.Count := K * 9;
  FTexCoords.Count := FVertices.Count;
  FColors.Count := FVertices.Count;
  FIndices.Count := K * 24;
  K := 0;
  for J := Y0 to Y1 do
    for I := X0 to X1 do
    begin
      Idx := LOS.FWidth * J + I;
      P := OSWGeometry.Sub_004A2144((Idx mod LOS.FWidth + cHalf) * CW + HX, FField0314,
        (Idx div LOS.FWidth + cHalf) * CH + HY);
      J24 := K * 24;
      B := K * 9;
      if FField0317 then
        with FTexCoords do
        begin
          List^[B].S := 0.5;     List^[B].T := 0.5;
          List^[B + 1].S := 0;   List^[B + 1].T := 0;
          List^[B + 2].S := 0;   List^[B + 2].T := 0.5;
          List^[B + 3].S := 0;   List^[B + 3].T := 1;
          List^[B + 4].S := 0.5; List^[B + 4].T := 1;
          List^[B + 5].S := 1;   List^[B + 5].T := 1;
          List^[B + 6].S := 1;   List^[B + 6].T := 0.5;
          List^[B + 7].S := 1;   List^[B + 7].T := 0;
          List^[B + 8].S := 0.5; List^[B + 8].T := 0;
        end;
      with FVertices do
      begin
        List^[B][0] := P[0];               List^[B][1] := P[1]; List^[B][2] := P[2];
        List^[B + 1][0] := P[0] + Corn[0][0]; List^[B + 1][1] := P[1]; List^[B + 1][2] := P[2] + Corn[0][2];
        List^[B + 2][0] := P[0];               List^[B + 2][1] := P[1]; List^[B + 2][2] := P[2] + Corn[1][2];
        List^[B + 3][0] := P[0] + Corn[1][0]; List^[B + 3][1] := P[1]; List^[B + 3][2] := P[2] + Corn[1][2];
        List^[B + 4][0] := P[0] + Corn[2][0]; List^[B + 4][1] := P[1]; List^[B + 4][2] := P[2];
        List^[B + 5][0] := P[0] + Corn[2][0]; List^[B + 5][1] := P[1]; List^[B + 5][2] := P[2] + Corn[2][2];
        List^[B + 6][0] := P[0];               List^[B + 6][1] := P[1]; List^[B + 6][2] := P[2] + Corn[3][2];
        List^[B + 7][0] := P[0] + Corn[3][0]; List^[B + 7][1] := P[1]; List^[B + 7][2] := P[2] + Corn[3][2];
        List^[B + 8][0] := P[0] + Corn[0][0]; List^[B + 8][1] := P[1]; List^[B + 8][2] := P[2];
      end;
      for M := 0 to 8 do
        FColors.List^[B + M] := FField0311;
      with FIndices do
      begin
        List^[J24] := B + 0;      List^[J24 + 1] := B + 1;  List^[J24 + 2] := B + 2;
        List^[J24 + 3] := B + 0;  List^[J24 + 4] := B + 2;  List^[J24 + 5] := B + 3;
        List^[J24 + 6] := B + 0;  List^[J24 + 7] := B + 3;  List^[J24 + 8] := B + 4;
        List^[J24 + 9] := B + 0;  List^[J24 + 10] := B + 4; List^[J24 + 11] := B + 5;
        List^[J24 + 12] := B + 0; List^[J24 + 13] := B + 5; List^[J24 + 14] := B + 6;
        List^[J24 + 15] := B + 0; List^[J24 + 16] := B + 6; List^[J24 + 17] := B + 7;
        List^[J24 + 18] := B + 0; List^[J24 + 19] := B + 7; List^[J24 + 20] := B + 8;
        List^[J24 + 21] := B + 0; List^[J24 + 22] := B + 8; List^[J24 + 23] := B + 1;
      end;
      PC := Lerp.FItems^[Idx];
      if LOS.FCells^[Idx].Sub_00761FE4 <> PC.FTargetValue then
      begin
        PC.FStartValue := PC.FValue;
        PC.FStartTime := LOS.FCells^[Idx].FChangeTime;
        PC.FTargetValue := LOS.FCells^[Idx].Sub_00761FE4;
      end;
      if PC.FValue <> PC.FTargetValue then
      begin
        PC.FValue := OSWGeometry.Sub_004A2B6C(PC.FStartValue, PC.FTargetValue,
          OSWGeometry.Sub_004A6E64((FCurrentTime - PC.FStartTime) * Scale, 0, 1));
        PC.FValue := OSWGeometry.Sub_004A6E64(PC.FValue, OSWGeometry.Sub_004A6B7C(PC.FStartValue, PC.FTargetValue),
          OSWGeometry.Sub_004A6BEC(PC.FStartValue, PC.FTargetValue));
      end;
      X := I;
      Y := J;
      XR := X + 1;
      if LOS.FWidth <= XR then XR := LOS.FWidth - 1;
      YM := Y - 1;
      if YM < 0 then YM := 0;
      XL := X - 1;
      if XL < 0 then XL := 0;
      YB := Y + 1;
      if LOS.FHeight <= YB then YB := LOS.FHeight - 1;
      N0 := LOS.FWidth * YM + XR;
      N1 := LOS.FWidth * YM + X;
      N2 := LOS.FWidth * YM + XL;
      N3 := LOS.FWidth * Y + XR;
      Cn := LOS.FWidth * Y + X;
      N4 := LOS.FWidth * Y + XL;
      N5 := LOS.FWidth * YB + XR;
      N6 := LOS.FWidth * YB + X;
      N7 := LOS.FWidth * YB + XL;
      with Lerp do
      begin
        FColors.List^[B][3] := FItems^[Cn].FValue;
        FColors.List^[B + 1][3] := (FItems^[Cn].FValue + FItems^[N4].FValue + FItems^[N7].FValue + FItems^[N6].FValue) * cQuarter;
        FColors.List^[B + 2][3] := (FItems^[Cn].FValue + FItems^[N6].FValue) * cHalf;
        FColors.List^[B + 3][3] := (FItems^[Cn].FValue + FItems^[N3].FValue + FItems^[N5].FValue + FItems^[N6].FValue) * cQuarter;
        FColors.List^[B + 4][3] := (FItems^[Cn].FValue + FItems^[N3].FValue) * cHalf;
        FColors.List^[B + 5][3] := (FItems^[Cn].FValue + FItems^[N3].FValue + FItems^[N0].FValue + FItems^[N1].FValue) * cQuarter;
        FColors.List^[B + 6][3] := (FItems^[Cn].FValue + FItems^[N1].FValue) * cHalf;
        FColors.List^[B + 7][3] := (FItems^[Cn].FValue + FItems^[N1].FValue + FItems^[N2].FValue + FItems^[N4].FValue) * cQuarter;
        FColors.List^[B + 8][3] := (FItems^[Cn].FValue + FItems^[N4].FValue) * cHalf;
      end;
      if FPCFSmooth then
        with FColors do
        begin
          Avg := 0;
          for M := 0 to 8 do
            Avg := Avg + List^[B + M][3];
          Avg := Avg / 9;
          if Avg < 1 then
          begin
            Avg := Avg * FPCFFactor;
            for M := 0 to 8 do
              List^[B + M][3] := List^[B + M][3] * Avg;
          end;
        end;
      Inc(K);
    end;
  if FAASmooth then
  begin
    NW := X1 - X0 + 1;
    NH := Y1 - Y0 + 1;
    for Idx := 0 to FColors.Count - 1 do
    begin
      X := Idx mod NW;
      Y := Idx div NH;                     { sic: the game divides by the row count }
      XR := X + 1;
      XL := X - 1;
      YB := Y + 1;
      N3 := (Y * NW + XR) * 9;
      Cn := (Y * NW + X) * 9;
      N4 := (Y * NW + XL) * 9;
      N6 := (YB * NW + X) * 9;
      N7 := (YB * NW + XL) * 9;
      if (N3 + 8 >= 0) and (N3 + 8 < FColors.Count) and (Cn + 4 >= 0) and (Cn + 4 < FColors.Count) and
        (N4 + 3 >= 0) and (N4 + 3 < FColors.Count) and (N6 + 7 >= 0) and (N6 + 7 < FColors.Count) and
        (N7 + 5 >= 0) and (N7 + 5 < FColors.Count) then
        with FColors do
        begin
          Avg := (List^[Cn + 1][3] + List^[N7 + 5][3] + List^[N6 + 7][3] + List^[N4 + 3][3]) * cQuarter;
          if Avg < 1 then
          begin
            Avg := Avg * FAAFactor;
            List^[Cn + 1][3] := Avg;
            List^[N7 + 5][3] := Avg;
            List^[N6 + 7][3] := Avg;
            List^[N4 + 3][3] := Avg;
          end;
          Avg := (List^[Cn + 2][3] + List^[N6 + 6][3]) * cHalf;
          if Avg < 1 then
          begin
            Avg := Avg * FAAFactor;
            List^[Cn + 2][3] := Avg;
            List^[N6 + 6][3] := Avg;
          end;
          Avg := (List^[Cn + 4][3] + List^[N3 + 8][3]) * cHalf;
          if Avg < 1 then
          begin
            Avg := Avg * FAAFactor;
            List^[Cn + 4][3] := Avg;
            List^[N3 + 8][3] := Avg;
          end;
          Avg := List^[Cn][3];
          if Avg < 1 then
          begin
            Avg := Avg * FAAFactor;
            List^[Cn][3] := Avg;
          end;
        end;
    end;
  end;
end;

{ 0x764144: BuildList }
procedure TOSWFOWRender.Sub_004C9A0C(var rci: TRenderContextInfo);
var
  BlendSrc, BlendDst: TBlendFunction;
  CMFace, CMMode: LongWord;
  Sa, Sb, Sc, Sd, Se, Sf, DW: Boolean;
  Color: TVector;
  St: TOSWStateCache;
begin
  if FVisible and not rci.ignoreMaterials and (FField0426.FCount <> 0) then
  begin
    Sub_00763080;
    glGetFloatv(GL_CURRENT_COLOR, @Color);
    St := rci.GLStates;
    DW := St.DepthWriteMask;
    Sa := TOSWState(5) in St.States;
    Sb := TOSWState(20) in St.States;
    Sc := TOSWState(8) in St.States;
    Sd := TOSWState(2) in St.States;
    Se := TOSWState(0) in St.States;
    BlendSrc := St.BlendSrcAlpha;
    BlendDst := St.BlendDstAlpha;
    Sf := TOSWState(3) in St.States;
    CMFace := St.ColorMaterialFace;
    CMMode := St.ColorMaterialMode;
    St.Sub_0088FAF8(False);
    St.Sub_0088EFE8(5);
    if FField0317 then
      St.Sub_0088EF90(20)
    else
      St.Sub_0088EFE8(20);
    St.Sub_0088EFE8(8);
    St.Sub_0088EF90(2);
    St.Sub_0088EF90(0);
    St.Sub_0088FB78(6, 7);
    St.Sub_0088FC8C($408, $1602);
    St.Sub_0088EF90(3);
    glEnableClientState(GL_VERTEX_ARRAY);
    glVertexPointer(3, GL_FLOAT, 0, FVertices.List);
    glEnableClientState(GL_COLOR_ARRAY);
    glColorPointer(4, GL_FLOAT, 0, FColors.List);
    if FField0317 then
    begin
      glEnableClientState(GL_TEXTURE_COORD_ARRAY);
      glTexCoordPointer(2, GL_FLOAT, 0, FTexCoords.List);
    end
    else
      glDisableClientState(GL_TEXTURE_COORD_ARRAY);
    glDisableClientState(GL_NORMAL_ARRAY);
    if GL_EXT_compiled_vertex_array then
      glLockArraysEXT(0, FVertices.Count);
    glDrawElements(GL_TRIANGLES, FIndices.Count, GL_UNSIGNED_INT, FIndices.List);
    if GL_EXT_compiled_vertex_array then
      glUnlockArraysEXT;
    if FField0317 then
      glDisableClientState(GL_TEXTURE_COORD_ARRAY);
    glDisableClientState(GL_COLOR_ARRAY);
    glDisableClientState(GL_VERTEX_ARRAY);
    St.Sub_0088F0E0(3, Sf);
    St.Sub_0088FC8C(CMFace, CMMode);
    St.Sub_0088FB78(BlendSrc, BlendDst);
    St.Sub_0088F0E0(0, Se);
    St.Sub_0088F0E0(2, Sd);
    St.Sub_0088F0E0(8, Sc);
    St.Sub_0088F0E0(20, Sb);
    St.Sub_0088F0E0(5, Sa);
    St.Sub_0088FAF8(DW);
    glColor4fv(@Color);
  end;
end;

{ 0x76441C: DoProgress }
procedure TOSWFOWRender.Sub_00890850(const ProgressTime: TProgressTimes);
begin
  if FVisible and (FField0426.FCount > 0) and
    (FField0426.FGroups.Count + FField0426.FObjects.Count > 0) then
  begin
    FCurrentTime := ProgressTime.newTime;
    FField0426.FCurrentTime := ProgressTime.newTime;
    if not FField0145 then
      Sub_007644CC;
    FField0426.Sub_00762C10;
  end;
  inherited Sub_00890850(ProgressTime);
end;

{ 0x764498 }
procedure TOSWFOWRender.Sub_00764498(AWidth, AHeight: Integer);
begin
  FField0426.Sub_007622C4(AWidth, AHeight);
  FLerpData.Sub_00762DF8(AWidth, AHeight);
  FField0145 := False;
end;

{ 0x7644CC }
procedure TOSWFOWRender.Sub_007644CC;
var
  I: Integer;
  C: TLOSInfo;
  L: TFOWLerpInfo;
begin
  if FField0145 or (FField0426.FCount = 0) then Exit;
  FField0426.Sub_00762B48;
  for I := 0 to FField0426.FCount - 1 do
  begin
    C := FField0426.FCells^[I];
    C.FAppliedSight := C.FSight;
    C.FChangeTime := FCurrentTime;
    C.FRunEnd := I;
    L := FLerpData.FItems^[I];
    L.FStartTime := FCurrentTime;
    L.FValue := FField0426.FCells^[I].Sub_00761FE4;
    L.FStartValue := L.FValue;
    L.FTargetValue := L.FValue;
  end;
  FField0145 := True;
end;

{ ------------------------------------------------------------------ plain forms }

function Sub_007620C4(Obj: TObject): AnsiString;
begin
  Result := TLOSData(Obj).Sub_007620C4;
end;

procedure Sub_007620EC(Obj: TObject; const S: AnsiString);
begin
  TLOSData(Obj).Sub_007620EC(S);
end;

procedure Sub_00763070(R: TOSWFOWRender);
begin
  R.Sub_00763070;
end;

end.
