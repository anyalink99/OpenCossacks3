unit XEditorBrushes;
{$I oc3.inc}

{ The map editor's transform gizmo (unit XEditorBrushes, 0x742C94..0x744C87): TXEditorBrush holds the target
  scene objects (TXBrushSceneObject entries), casts the mouse ray, finds the gizmo handle under the cursor
  (move axes/planes/centre, rotate rings, scale boxes) and applies moves and rotations to the targets.
  Written from the disassembly of the game image; field offsets are the native ones (InstanceSize 0x21C). }

interface

uses
  Classes, SysUtils, OSWVectorTypes, OSWGeometry, OSWMisc, OSWPersistentClasses, OSWScene, OSWTexture;

type
  { a target of the brush (class 0x742AF8, InstanceSize 0x38) }
  TXBrushSceneObject = class(TObject)
  public
    FObject: TOSWBaseSceneObject;                { 04 }
    FOffset: TAffineVector;                      { 08 absolute position - gizmo centre at drag start }
    FAbsPosition: TAffineVector;                 { 14 }
    FAbsDirection: TAffineVector;                { 20 }
    FAbsUp: TAffineVector;                       { 2C }
  end;

  { the handle under the cursor (TXEditorBrush +14C, 0xC4 bytes); the edit manager keeps a copy of it }
  TXEditorBrushHit = packed record
    Mode: Byte;                                  { 00: 0 none, 1 move, 2 rotate, 3 scale }
    Axes: Byte;                                  { 01: bits 1/2/4 = axis B/C/D, 7 = centre }
    Pad: Word;                                   { 02 }
    Item: TXBrushSceneObject;                    { 04: nil for the group gizmo }
    Box: THmgBoundingBox;                        { 08 }
    Center: TAffineVector;                       { 88 }
    AxisB: TAffineVector;                        { 94 }
    AxisC: TAffineVector;                        { A0 }
    AxisD: TAffineVector;                        { AC }
    Point: TAffineVector;                        { B8 }
  end;

  { VMT 0x742BA4, parent TOSWBaseSceneObject }
  TXEditorBrush = class(TOSWBaseSceneObject)
  public
    FTargets: TPersistentObjectList;             { A0 }
    FPlaneColor1: TVector;                       { A4 }
    FPlaneColor2: TVector;                       { B4 }
    FPlaneColor3: TVector;                       { C4 }
    FPlaneSize: Single;                          { D4 }
    FCenterSize: Single;                         { D8 }
    FAxisColorB: TVector;                        { DC }
    FAxisColorC: TVector;                        { EC }
    FAxisColorD: TVector;                        { FC }
    FAxisLength: Single;                         { 10C }
    FMoveTolerance: Single;                      { 110 }
    F114: Single;                                { 114 }
    F118: Single;                                { 118 }
    FScaleBoxSize: Single;                       { 11C }
    FSelectedColor: TVector;                     { 120 }
    FMode: Byte;                                 { 130 }
    FShowGroupTransform: Boolean;                { 131 }
    FShowWorldTransform: Boolean;                { 132 }
    FRayStart: TAffineVector;                    { 134 }
    FRayDirection: TAffineVector;                { 140 }
    FHit: TXEditorBrushHit;                      { 14C }
    FShowBoundingBox: Boolean;                   { 210 }
    FShowCustAABBinSP: Boolean;                  { 211 }
    F214: Integer;                               { 214 }
    FShowTerrainBrush: Boolean;                  { 218 }
    FShowTrackPoints: Boolean;                   { 219 }
  protected
    procedure Notification(AComponent: TComponent; Operation: TOperation); override;   { 0x743EA0 }
  public
    constructor Create(AOwner: TComponent); override;                   { 0x742C94 }
    destructor Destroy; override;                                       { 0x742E64 }
    procedure Sub_004C9A0C(var rci: TRenderContextInfo); override;      { 0x742E9C BuildList (empty) }
    function Sub_00742EA0(X, Y: Integer): Boolean;                      { pick the handle at the mouse }
    procedure Sub_00742EC8;                                             { hit test of the gizmo handles }
    procedure Sub_00743D9C;                                             { clear the targets }
    procedure Sub_00743DA8(Obj: TComponent);                            { add a target }
    function Sub_00743DE8(Obj: TComponent): Integer;                    { index of a target }
    function Sub_00743E24(Index: Cardinal): TXBrushSceneObject;         { target entry (nil out of range) }
    function Sub_00743E60: Integer;                                     { target count }
    procedure Sub_00743E6C(Obj: TComponent);                            { remove a target }
    function Sub_00743ED8(var Cnt: Cardinal; var M: THmgBoundingBox;
      var A, B, C, D: TAffineVector): Boolean;                          { next gizmo frame (box, centre, axes) }
    procedure Sub_007444F4(const A, Axis: TAffineVector; var R: TAffineVector);   { A + Axis * AxisLength }
    procedure Sub_0074452C(const A, Axis: TAffineVector; var R: TAffineVector);   { same }
    procedure Sub_00744564(const V: TAffineVector; var R: TAffineVector);         { a unit perpendicular }
    procedure Sub_007445E8(X, Y: Integer);                              { mouse ray }
    function Sub_007446FC(const P: TAffineVector; var Hit: TAffineVector): Boolean;  { scale box }
    function Sub_0074476C(const P: TAffineVector; var Hit: TAffineVector): Boolean;  { move axis end }
    function Sub_007447C8(const Perp, Axis, Center: TAffineVector; var Hit: TAffineVector): Boolean; { ring }
    function Sub_00744904(const Center, AxisA, AxisB: TAffineVector; var Hit: TAffineVector): Boolean; { plane }
    function Sub_007449B0(const P: TAffineVector; var Hit: TAffineVector): Boolean;  { centre }
    procedure Sub_00744A0C(var AHit: TXEditorBrushHit);                 { start a drag }
    procedure Sub_00744B50(const AHit: TXEditorBrushHit; const ADelta: TAffineVector);   { move }
    procedure Sub_00744BFC(const AHit: TXEditorBrushHit; const AAxis: TAffineVector; Angle: Single); { rotate }
  end;

procedure Sub_00744AF8;                                                 { empty routine of the unit }

implementation

uses XMath, XGameObject, XSpacePartition;

type
  TExt10 = array[0..9] of Byte;

const
  { extended constants of the image (0x743D74, 0x744760, 0x7445DC, 0x7448F8) }
  c1_01: TExt10 = ($AE, $47, $E1, $7A, $14, $AE, $47, $81, $FF, $3F);
  c1_1: TExt10 = ($CD, $CC, $CC, $CC, $CC, $CC, $CC, $8C, $FF, $3F);
  c0_1: TExt10 = ($CD, $CC, $CC, $CC, $CC, $CC, $CC, $CC, $FB, $3F);
  c0_02: TExt10 = ($0A, $D7, $A3, $70, $3D, $0A, $D7, $A3, $F9, $3F);
  { Single $7F7FC99E (initial best distance) }
  cBigDistance: LongWord = $7F7FC99E;

function X10(const B: TExt10; Fallback: Double): Extended; inline;
begin
{$IFDEF CPU386}
  Result := PExtended(@B)^;
{$ELSE}
  Result := Fallback;
{$ENDIF}
end;

{ 0x744AF8 }
procedure Sub_00744AF8;
begin
end;

{ TXEditorBrush }

{ 0x742C94 }
constructor TXEditorBrush.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  FObjectStyle := FObjectStyle + [TOSWObjectStyle(0), TOSWObjectStyle(2), TOSWObjectStyle(3)];  { or $0D }
  FMode := 1;
  FShowBoundingBox := True;
  FShowCustAABBinSP := False;
  FPlaneColor1 := clrYellow;
  FPlaneColor1[3] := 0.2;
  FPlaneColor2 := clrYellow;
  FPlaneColor2[3] := 0.2;
  FPlaneColor3 := clrYellow;
  FPlaneColor3[3] := 0.2;
  FPlaneSize := 0.1;
  FCenterSize := FPlaneSize / 3;
  FAxisColorB := clrRed;
  FAxisColorC := clrLime;
  FAxisColorD := clrBlue;
  FAxisLength := 0.4;
  FMoveTolerance := 0.1;
  F114 := 0.01;
  F118 := 0.015;
  FScaleBoxSize := 0.03;
  FSelectedColor := clrWhite;
  FSelectedColor[3] := 0.5;
  FShowGroupTransform := True;
  FShowWorldTransform := False;
  FTargets := TPersistentObjectList.Create;
  FRayStart := NullVector;
  FRayDirection := XVector;
  F214 := 0;
  FShowTerrainBrush := True;
  FShowTrackPoints := False;
end;

{ 0x742E64 }
destructor TXEditorBrush.Destroy;
begin
  Sub_00743D9C;
  FTargets.Free;
  inherited Destroy;
end;

{ 0x742E9C }
procedure TXEditorBrush.Sub_004C9A0C(var rci: TRenderContextInfo);
begin
end;

{ 0x742EA0 }
function TXEditorBrush.Sub_00742EA0(X, Y: Integer): Boolean;
begin
  Result := False;
  if FMode <> 0 then
  begin
    Sub_007445E8(X, Y);
    Sub_00742EC8;
    Result := FHit.Mode <> 0;
  end;
end;

{ 0x742EC8 }
procedure TXEditorBrush.Sub_00742EC8;
var
  Cnt: Cardinal;
  Dist, Best: Single;
  A, B, C, D, Hit, Tmp: TAffineVector;
  M: THmgBoundingBox;

  procedure Check(AFound: Boolean; AMode, AAxes: Byte);
  begin
    if AFound then
    begin
      Dist := Sub_004A3950(A, Hit);
      if Best > Dist then
      begin
        Best := Dist;
        FHit.Item := Sub_00743E24(Cardinal(Cnt - 1));   { PORT: 32-bit Cardinal arithmetic as Delphi 7 }
        FHit.Mode := AMode;
        FHit.Axes := AAxes;
        FHit.Box := M;
        FHit.Center := A;
        FHit.AxisB := B;
        FHit.AxisC := C;
        FHit.AxisD := D;
        FHit.Point := Hit;
      end;
    end;
  end;

begin
  FHit.Mode := 0;
  FHit.Axes := 0;
  FHit.Item := nil;
  Best := PSingle(@cBigDistance)^;
  Cnt := 0;
  while Sub_00743ED8(Cnt, M, A, B, C, D) do
  begin
    if X10(c1_01, 1.01) * FAxisLength < Sub_004A59E8(A, FRayStart, FRayDirection) then
      Continue;
    case FMode of
      3:
        begin
          Sub_007444F4(A, B, Tmp);
          Check(Sub_007446FC(Tmp, Hit), 3, 1);
          Sub_007444F4(A, C, Tmp);
          Check(Sub_007446FC(Tmp, Hit), 3, 2);
          Sub_007444F4(A, D, Tmp);
          Check(Sub_007446FC(Tmp, Hit), 3, 4);
        end;
      1:
        begin
          Sub_0074452C(A, B, Tmp);
          Check(Sub_0074476C(Tmp, Hit), 1, 1);
          Sub_0074452C(A, C, Tmp);
          Check(Sub_0074476C(Tmp, Hit), 1, 2);
          Sub_0074452C(A, D, Tmp);
          Check(Sub_0074476C(Tmp, Hit), 1, 4);
          Check(Sub_00744904(A, B, C, Hit), 1, 3);
          Check(Sub_00744904(A, C, D, Hit), 1, 6);
          Check(Sub_00744904(A, D, B, Hit), 1, 5);
          Check(Sub_007449B0(A, Hit), 1, 7);
        end;
      2:
        begin
          Sub_00744564(B, Tmp);
          Check(Sub_007447C8(Tmp, B, A, Hit), 2, 1);
          Sub_00744564(C, Tmp);
          Check(Sub_007447C8(Tmp, C, A, Hit), 2, 2);
          Sub_00744564(D, Tmp);
          Check(Sub_007447C8(Tmp, D, A, Hit), 2, 4);
        end;
    end;
  end;
  if FShowGroupTransform then
    FHit.Item := nil;
end;

{ 0x743D9C }
procedure TXEditorBrush.Sub_00743D9C;
begin
  FTargets.Clean;
end;

{ 0x743DA8 }
procedure TXEditorBrush.Sub_00743DA8(Obj: TComponent);
var
  Item: TXBrushSceneObject;
begin
  if Obj = nil then
    Exit;
  if Sub_00743DE8(Obj) >= 0 then
    Exit;
  Obj.FreeNotification(Self);
  Item := TXBrushSceneObject.Create;
  Item.FObject := TOSWBaseSceneObject(Obj);
  FTargets.Sub_0089DD90(Item);
end;

{ 0x743DE8 }
function TXEditorBrush.Sub_00743DE8(Obj: TComponent): Integer;
var
  I: Integer;
begin
  for I := 0 to Sub_00743E60 - 1 do
    if TObject(Obj) = TXBrushSceneObject(FTargets.Sub_0089DF30(I)).FObject then
    begin
      Result := I;
      Exit;
    end;
  Result := -1;
end;

{ 0x743E24 }
function TXEditorBrush.Sub_00743E24(Index: Cardinal): TXBrushSceneObject;
begin
  if Int64(Index) < FTargets.FCount then
    Result := TXBrushSceneObject(FTargets.Sub_0089DF30(Integer(Index)))
  else
    Result := nil;
end;

{ 0x743E60 }
function TXEditorBrush.Sub_00743E60: Integer;
begin
  Result := FTargets.FCount;
end;

{ 0x743E6C }
procedure TXEditorBrush.Sub_00743E6C(Obj: TComponent);
var
  I: Integer;
begin
  I := Sub_00743DE8(Obj);
  if I < 0 then
    Exit;
  Sub_00890844(Sub_00743E24(I).FObject, Self);
  FTargets.Sub_0089E128(I);
end;

{ 0x743EA0 }
procedure TXEditorBrush.Notification(AComponent: TComponent; Operation: TOperation);
var
  I: Integer;
begin
  if Operation = opRemove then
  begin
    I := Sub_00743DE8(AComponent);
    if I >= 0 then
      FTargets.Sub_0089E128(I);
  end;
  inherited Notification(AComponent, Operation);
end;

{ 0x743ED8 }
function TXEditorBrush.Sub_00743ED8(var Cnt: Cardinal; var M: THmgBoundingBox;
  var A, B, C, D: TAffineVector): Boolean;
var
  I, K: Integer;
  BB: THmgBoundingBox;
  Box: TAABB;
  Obj: TOSWBaseSceneObject;
  Item: TXBrushSceneObject;
begin
  if FShowGroupTransform then
  begin
    Result := Cnt = 0;
    Inc(Cnt);
    if Result then
    begin
      Sub_004C4E40(BB, NullHmgVector);
      B := NullVector;
      C := NullVector;
      D := NullVector;
      A := NullVector;
      for I := Sub_00743E60 - 1 downto 0 do
      begin
        Item := Sub_00743E24(I);
        Obj := Item.FObject;
        if FShowCustAABBinSP and (Obj is TXGameObject) and (Obj.FTagObject is TXSpaceChild)
          and TXSpaceChild(Obj.FTagObject).CustomBox then
          M := THmgBoundingBox(TXSpaceChild(Obj.FTagObject).Cube)
        else
        begin
          M := Obj.Sub_004CA7B8;
          for K := 0 to 7 do
            M[K] := Sub_004A4814(M[K], Obj.Sub_004CA134);
        end;
        if FTargets.FCount - 1 = I then
          BB := M
        else
        begin
          Box := Sub_004C5304(BB);
          Sub_004C4DD8(Box, Sub_004C5304(M));
          BB := Sub_004C5390(Box);
        end;
        Sub_004A2414(B, Obj.FUp.FCoords);
        Sub_004A2414(C, Obj.FDirection.FCoords);
        Sub_004A2414(D, Obj.Sub_004CA558);
        Sub_004A2414(A, Obj.Sub_004CA428);
      end;
      A := Sub_004A368C(A, 1 / FTargets.FCount);
      B := Sub_004A368C(B, 1 / FTargets.FCount);
      C := Sub_004A368C(C, 1 / FTargets.FCount);
      D := Sub_004A368C(D, 1 / FTargets.FCount);
      if FShowWorldTransform or (FTargets.FCount <> 1) then
      begin
        B := XVector;
        C := YVector;
        D := ZVector;
      end;
      M := BB;
    end;
  end
  else
  begin
    Result := False;
    if Int64(Cnt) >= FTargets.FCount then
      Exit;
    Item := Sub_00743E24(Cnt);
    Obj := Item.FObject;
    M := Obj.Sub_004CA7B8;
    for K := 0 to 7 do
      M[K] := Sub_004A4814(M[K], Obj.Sub_004CA134);
    if FShowWorldTransform then
    begin
      B := XVector;
      C := YVector;
      D := ZVector;
    end
    else
    begin
      B := Obj.FUp.Sub_00890D28;
      C := Obj.FDirection.Sub_00890D28;
      D := Sub_004A215C(Obj.Sub_004CA558);
    end;
    A := Sub_004A215C(Obj.Sub_004CA428);
    Inc(Cnt);
    Result := Int64(Cnt) <= FTargets.FCount;
  end;
end;

{ 0x7444F4 }
procedure TXEditorBrush.Sub_007444F4(const A, Axis: TAffineVector; var R: TAffineVector);
var
  T: TAffineVector;
begin
  T := Sub_004A368C(Axis, FAxisLength);
  R := Sub_004A2338(A, T);
end;

{ 0x74452C }
procedure TXEditorBrush.Sub_0074452C(const A, Axis: TAffineVector; var R: TAffineVector);
var
  T: TAffineVector;
begin
  T := Sub_004A368C(Axis, FAxisLength);
  R := Sub_004A2338(A, T);
end;

{ 0x744564 (the second test repeats the first one, as in the game) }
procedure TXEditorBrush.Sub_00744564(const V: TAffineVector; var R: TAffineVector);
var
  L: TAffineVector;
begin
  L := V;
  R := Sub_004A2A60(L, XVector);
  if Sub_004A3264(R) < X10(c0_1, 0.1) then
    R := Sub_004A2A60(L, YVector)
  else if Sub_004A3264(R) < X10(c0_1, 0.1) then
    R := Sub_004A2A60(L, ZVector);
  Sub_004A328C(R);
end;

{ 0x7445E8 }
procedure TXEditorBrush.Sub_007445E8(X, Y: Integer);
var
  Buffer: TOSWSceneBuffer;
begin
  if (FScene <> nil) and (FScene.FCurrentBuffer <> nil) then
  begin
    Buffer := FScene.FCurrentBuffer;
    FRayDirection := Sub_004A215C(Buffer.Sub_004D1B60(Sub_004A21E8(X, Buffer.Sub_004D1868 - Y, 0, 0)));
    FRayStart := Sub_004A215C(FScene.FCurrentBuffer.FCameraAbsolutePosition);
    FRayDirection := Sub_004A3308(Sub_004A2504(FRayDirection, FRayStart));
  end;
end;

{ 0x7446FC }
function TXEditorBrush.Sub_007446FC(const P: TAffineVector; var Hit: TAffineVector): Boolean;
var
  S: Single;
begin
  Hit := Sub_004A597C(P, FRayStart, FRayDirection);
  S := Sub_004A3910(P, Hit);
  Result := X10(c1_1, 1.1) * FScaleBoxSize >= S;
end;

{ 0x74476C }
function TXEditorBrush.Sub_0074476C(const P: TAffineVector; var Hit: TAffineVector): Boolean;
var
  S: Single;
begin
  Hit := Sub_004A597C(P, FRayStart, FRayDirection);
  S := Sub_004A3910(P, Hit);
  Result := S <= FMoveTolerance;
end;

{ 0x7447C8 }
function TXEditorBrush.Sub_007447C8(const Perp, Axis, Center: TAffineVector; var Hit: TAffineVector): Boolean;
var
  I: Integer;
  D, Angle: Single;
  Far, Prev, Cur, P0, P1, T: TAffineVector;
  E: Extended;
begin
  Result := False;
  T := Sub_004A368C(FRayDirection, 10000);
  Far := Sub_004A2338(FRayStart, T);
  for I := 32 downto 0 do
  begin
    E := c2PI / 32;
    Angle := E * I;
    Cur := Sub_004A3B34(Perp, Axis, Angle);
    Cur := Sub_004A368C(Cur, FAxisLength);
    Cur := Sub_004A2338(Cur, Center);
    if I <> 32 then
    begin
      Sub_004A5B0C(Prev, Cur, FRayStart, Far, P0, P1);
      D := Sub_004A3910(P0, P1);
      if X10(c0_02, 0.02) > D then
      begin
        Result := True;
        Hit := P0;
        Exit;
      end;
    end;
    Prev := Cur;
  end;
end;

{ 0x744904 }
function TXEditorBrush.Sub_00744904(const Center, AxisA, AxisB: TAffineVector; var Hit: TAffineVector): Boolean;
var
  PA, PB, DA, DB: TAffineVector;
  Plane: THmgPlane;
begin
  Result := False;
  Sub_004A27A4(Center, AxisA, PA, FPlaneSize);
  Sub_004A27A4(Center, AxisB, PB, FPlaneSize);
  Plane := Sub_004A5784(Center, PA, PB);
  if Sub_004A7C6C(FRayStart, FRayDirection, Plane, @Hit) = 1 then
  begin
    DB := Sub_00510528(Hit, PB);
    DA := Sub_00510528(Hit, PA);
    Result := Sub_004A29D0(DA, DB) <= 0;
  end;
end;

{ 0x7449B0 }
function TXEditorBrush.Sub_007449B0(const P: TAffineVector; var Hit: TAffineVector): Boolean;
var
  S: Single;
begin
  Hit := Sub_004A597C(P, FRayStart, FRayDirection);
  S := Sub_004A3910(P, Hit);
  Result := S <= FCenterSize;
end;

{ 0x744A0C }
procedure TXEditorBrush.Sub_00744A0C(var AHit: TXEditorBrushHit);
var
  I: Integer;
  Item: TXBrushSceneObject;
begin
  for I := 0 to Sub_00743E60 - 1 do
  begin
    Item := Sub_00743E24(I);
    Item.FAbsPosition := Item.FObject.Sub_004CA538(NullVector);
    Item.FAbsDirection := Sub_004A215C(Item.FObject.Sub_004CA360);
    Item.FAbsUp := Sub_004A215C(Item.FObject.Sub_004CA3B8);
    Item.FOffset := Sub_004A2504(Item.FAbsPosition, AHit.Center);
  end;
end;

{ 0x744B50, nested 0x744AFC }
procedure TXEditorBrush.Sub_00744B50(const AHit: TXEditorBrushHit; const ADelta: TAffineVector);
var
  Delta: TAffineVector;
  I: Integer;

  procedure MoveItem(Item: TXBrushSceneObject);
  var
    P: TAffineVector;
    Obj: TOSWBaseSceneObject;
  begin
    P := Sub_004A2338(Delta, Item.FOffset);
    Obj := Item.FObject;
    if Obj.FParent = nil then
      Obj.FPosition.Sub_00890D00(P)
    else
      Obj.FPosition.Sub_00890D00(Obj.FParent.Sub_004CA4F8(P));
  end;

begin
  Delta := ADelta;
  if AHit.Item <> nil then
    MoveItem(AHit.Item)
  else
    for I := 0 to Sub_00743E60 - 1 do
      MoveItem(Sub_00743E24(I));
end;

{ 0x744BFC, nested 0x744BA0 }
procedure TXEditorBrush.Sub_00744BFC(const AHit: TXEditorBrushHit; const AAxis: TAffineVector; Angle: Single);
var
  Axis: TAffineVector;
  I: Integer;

  procedure RotateItem(Item: TXBrushSceneObject);
  var
    M: TMatrix;
    V: TAffineVector;
  begin
    M := Sub_004A3F34(Axis, Angle);
    V := Sub_004A4910(Item.FAbsUp, M);
    Item.FObject.FUp.Sub_00890C7C(V);
    V := Sub_004A4910(Item.FAbsDirection, M);
    Item.FObject.FDirection.Sub_00890D00(V);
  end;

begin
  Axis := AAxis;
  if AHit.Item <> nil then
    RotateItem(AHit.Item)
  else
    for I := 0 to Sub_00743E60 - 1 do
      RotateItem(Sub_00743E24(I));
end;

end.
