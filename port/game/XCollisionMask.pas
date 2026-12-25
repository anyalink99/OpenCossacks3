unit XCollisionMask;
{$I oc3.inc}
{ Native unit XCollisionMask (code 0x849FCC..0x84E2BC). Classes from port/decl/XCollisionMask.pas (field layout
  proved by the RTTI). Method roles follow the Linux build's symbol names (TXCollisionMask.SetSize, GetItem, ...,
  TXCollisionInterface.TestPriorityWithWorld, TestMaskWithWorld, TraceLineQuadTree, ...); the methods keep their
  native Sub_<VA8> names because the other ported units call them that way.

  Streams: TXCollisionMask.Sub_0084A298/Sub_0084A348 (LoadFromBinStream/SaveToBinStream) and
  TXCollisionInterface.Sub_0084DC1C/Sub_0084DE08 keep the native byte layout and order (Integer = 4 bytes,
  Boolean = 1 byte).

  TPathDataThread: the Windows image only keeps the parts of the path thread that TXWorld calls (Calc, Clean,
  Terminate, Remove, Count, DoPriority, SafeRemove, SafeClean, IndexOf); its constructor and Execute are not in
  the image and nothing creates it (TXWorld.FField0586 stays nil), so the class has only those methods. }

interface

uses
  Classes, OSWVectorTypes, OSWPersistentClasses, XPath;

type
  TXCollisionTransformMaskOption = (tmoScale, tmoRotate, tmoIntervalRotate);
  TXCollisionTransformMaskOptions = set of TXCollisionTransformMaskOption;
  TXCollisionLayerOption = (cloTerrain, cloWater, cloSky);
  TXCollisionLayerOptions = set of TXCollisionLayerOption;
  TXCollisionOption = (coTest, coWrite);
  TXCollisionOptions = set of TXCollisionOption;
  TXCollisionTestTypeOption = (cttoNone, cttoPriority, cttoClassificationUnit, cttoBaseNameUnit);
  TXCollisionTestPriorityOption = (ctpoNever, ctpoAlways, ctpoLess, ctpoLequal, ctpoEqual, ctpoGequal, ctpoGreater,
    ctpoNotEqual);
  TXCollisionTestUnitOption = (ctuoAlways, ctuoNever, ctuoAlwaysWithList, ctuoNeverWithList);

  TXCollisionMask = class(TObject)
  public
    FMask: array of array of Boolean;                             { 04 }
    FWidth: Integer;                                              { 08 }
    FHeight: Integer;                                             { 0C }
    FReflect: Boolean;                                            { 10 }
    FOnChange: TNotifyEvent;                                      { 18 }
    constructor Create(AHeight, AWidth: Integer);                 { 0x849FCC }
    destructor Destroy; override;                                 { 0x84A028 }
    procedure Sub_0084A05C(Source: TXCollisionMask);              { Assign }
    procedure Sub_0084A0E0;                                       { PrepareMask }
    function Sub_0084A130(ARow, ACol: Integer): Boolean;          { GetItem }
    procedure Sub_0084A150(ARow, ACol: Integer; Value: Boolean);  { SetItem }
    procedure Sub_0084A188;                                       { Clear }
    procedure Sub_0084A1C8(AHeight, AWidth: Integer);             { SetSize }
    procedure SetOnChange(Value: TNotifyEvent);                   { 0x84A20C }
    procedure SetWidth(Value: Integer);                           { 0x84A220 }
    procedure SetHeight(Value: Integer);                          { 0x84A25C }
    procedure Sub_0084A298(Stream: TStream);                      { LoadFromBinStream }
    procedure Sub_0084A348(Stream: TStream);                      { SaveToBinStream }
    property Width: Integer read FWidth write SetWidth;
    property Height: Integer read FHeight write SetHeight;
    property Reflect: Boolean read FReflect write FReflect;
    property OnChange: TNotifyEvent read FOnChange write SetOnChange;
  end;

  TXCollisionInterface = class(TObject)
  public
    FWorld: TObject;                                              { 04 }
    FMask: TXCollisionMask;                                       { 08 }
    FPath: TXPath;                                                { 0C }
    FGameObject: TObject;                                         { 10 }
    FPriority: Integer;                                           { 14 }
    FNullPriority: Integer;                                       { 18 }
    FRotate: Integer;                                             { 1C }
    FScaleFactor: Single;                                         { 20 }
    FTransformMaskOptions: TXCollisionTransformMaskOptions;       { 24 }
    FLayerOptions: TXCollisionLayerOptions;                       { 25 }
    FOptions: TXCollisionOptions;                                 { 26 }
    FTestTypeOption: TXCollisionTestTypeOption;                   { 27 }
    FTestPriorityOption: TXCollisionTestPriorityOption;           { 28 }
    FTestUnitOption: TXCollisionTestUnitOption;                   { 29 }
    FIsStanding: Boolean;                                         { 2A }
    FFailed: Boolean;                                             { 2B }
    FOnFailed: TNotifyEvent;                                      { 30 }
    FStandX, FStandY: Integer;                                    { 38 }
    FStandScaleFactor: Single;                                    { 40 }
    FStandRotate: Integer;                                        { 44 }
    FStandTransformMaskOptions: TXCollisionTransformMaskOptions;  { 48 }
    FStandLayerOptions: TXCollisionLayerOptions;                  { 49 }
    FStandOptions: TXCollisionOptions;                            { 4A }
    FStandTestTypeOption: TXCollisionTestTypeOption;              { 4B }
    FStandTestPriorityOption: TXCollisionTestPriorityOption;      { 4C }
    FStandTestUnitOption: TXCollisionTestUnitOption;              { 4D }
    constructor Create;                                           { 0x84A3E8 }
    destructor Destroy; override;                                 { 0x84A448 }
    procedure Sub_0084A480(Source: TXCollisionInterface);         { Assign }
    procedure Sub_0084A4F8;                                       { Prepare }
    procedure Sub_0084A548(X, Y: Integer);                        { StandMaskToWorld }
    procedure Sub_0084A5A0(Sender: TObject);                      { OnMaskChanged }
    function Sub_0084A5A4(const P: TAffineVector; var R: TAffineVector; Radius: Integer): Boolean;
                                                                  { GetUncollidedPosition }
    function Sub_0084A7D8(X, Y: Integer): Boolean;                { TestPriorityWithWorld }
    function Sub_0084A930(const P: TAffineVector): Boolean;       { TestPositionWithWorld }
    function Sub_0084A958(X, Y: Integer): Boolean;                { TestMaskWithWorld }
    function Sub_0084B10C(const P, Dir: TAffineVector; Dist: Single; var NearP, FarP: TAffineVector): Byte;
    function Sub_0084B714(const P, Dir: TAffineVector; Dist: Single; var NearP, FarP: TAffineVector): Byte;
    function Sub_0084BC8C(const First, Last: TAffineVector; var Hit: TAffineVector): Byte;  { TraceLine }
    function Sub_0084C63C(AIndex: Integer; P2, P3: TAffineVector; AFlag: Boolean;
      var ANear, AFar: TAffineVector): Boolean;                   { TraceLineQuadTree }
    function Sub_0084D05C(AIndex: Integer; const P2, P3: TAffineVector): Boolean;  { TraceLineQuadTree }
    procedure Sub_0084D080;                                       { DeleteMaskFromWorld }
    procedure Sub_0084D648(X, Y: Integer);                        { WriteMaskToWorld }
    procedure SetWorld(Value: TObject);                           { 0x84DBF4 }
    procedure SetMask(Value: TXCollisionMask);                    { 0x84DC04 }
    procedure Sub_0084DC1C(Stream: TStream);                      { LoadFromBinStream }
    procedure Sub_0084DE08(Stream: TStream);                      { SaveToBinStream }
    function Sub_0084DF38: Boolean;                               { IsEnabled }
    property World: TObject read FWorld write SetWorld;
    property Mask: TXCollisionMask read FMask write SetMask;
  end;

  { Path request (native class TPathData, VMT 0x849DA8, size 0x34). }
  TPathData = class(TObject)
  public
    FCollision: TXCollisionInterface;                             { 04 }
    FTarget: TAffineVector;                                       { 08 }
    FOrigin: TAffineVector;                                       { 14 }
    FName: AnsiString;                                            { 20 }
    FFlag: Boolean;                                               { 24 }
    FA, FB, FC: Integer;                                          { 28 }
  end;

  { Path thread (TThread descendant; own fields start at 0x40 in the image). Runtime only, never streamed. }
  TPathDataThread = class(TThread)
  public
    FDataList: TPersistentObjectList;                             { 40 }
    FCurrent: TPathData;                                          { 44 }
    FRemoveTarget: TXCollisionInterface;                          { 50 }
    FDeltaPriority: Integer;                                      { 58 }
    FAdaptivePriority: Boolean;                                   { 5C }
    FFixedPriorityValue: TThreadPriority;                         { 5D }
    FPriorityFloor: TThreadPriority;                              { 5E }
    FPriorityCeiling: TThreadPriority;                            { 5F }
    FSleepLength: Integer;                                        { 60 }
    FSleepAmount: Integer;                                        { 64 }
    FDisabled: Boolean;                                           { 68 }
    procedure Sub_0084DF64;                                       { Clean }
    procedure Sub_0084DF84;                                       { SafeRemove }
    procedure Sub_0084DFE8;                                       { DoPriority }
    function Sub_0084E044(ACollision: TXCollisionInterface): Integer;  { IndexOf }
    procedure Sub_0084E074(ACollision: TXCollisionInterface);     { Remove }
    function Sub_0084E098: Integer;                               { Count }
    procedure Sub_0084E0A0(ACollision: TXCollisionInterface; const ATarget, AOrigin: TAffineVector;
      AFlag: Boolean; A, B, C: Integer; const AName: AnsiString; AUrgent: Boolean);  { Calc }
    procedure Sub_0084E1D0;                                       { PathDataThreadTerminate }
    procedure Sub_0084E1F8;                                       { SafeClean }
  end;

function Sub_0084B0DC(V: Single): Single;
function Sub_0084B66C(V: Single): Single;
function Sub_0084BC5C(V: Single): Single;

const
  { Names tables of the unit (typed constants 0x8FA7F0..0x8FA840, finalized by 0x84E204). }
  CollisionTransformMaskOptionNames: array[TXCollisionTransformMaskOption] of AnsiString =
    ('tmoScale', 'tmoRotate', 'tmoIntervalRotate');
  CollisionLayerOptionNames: array[TXCollisionLayerOption] of AnsiString = ('cloTerrain', 'cloWater', 'cloSky');
  CollisionOptionNames: array[TXCollisionOption] of AnsiString = ('coTest', 'coWrite');
  CollisionTestTypeOptionNames: array[TXCollisionTestTypeOption] of AnsiString =
    ('cttoNone', 'cttoPriority', 'cttoClassificationUnit', 'cttoBaseNameUnit');
  CollisionTestPriorityOptionNames: array[TXCollisionTestPriorityOption] of AnsiString =
    ('ctpoNever', 'ctpoAlways', 'ctpoLess', 'ctpoLequal', 'ctpoEqual', 'ctpoGequal', 'ctpoGreater', 'ctpoNotEqual');
  CollisionTestUnitOptionNames: array[TXCollisionTestUnitOption] of AnsiString =
    ('ctuoAlways', 'ctuoNever', 'ctuoAlwaysWithList', 'ctuoNeverWithList');

var
  G008FA820: array[TXCollisionTestPriorityOption] of AnsiString absolute CollisionTestPriorityOptionNames;

implementation

uses
  D7Compare, Types, OSWGeometry, XMath, XWorld, XGameObject;

const
  C1E6: Extended = 1E-6;

{ ---------------------------------------------------------------------------------------------- TXCollisionMask }

constructor TXCollisionMask.Create(AHeight, AWidth: Integer);
begin
  inherited Create;
  FMask := nil;
  FReflect := True;
  Sub_0084A1C8(AHeight, AWidth);
  Sub_0084A0E0;
end;

destructor TXCollisionMask.Destroy;
begin
  FMask := nil;
  inherited Destroy;
end;

procedure TXCollisionMask.Sub_0084A05C(Source: TXCollisionMask);
var
  I, J: Integer;
begin
  if Source <> nil then
  begin
    FReflect := Source.FReflect;
    Sub_0084A1C8(Source.FHeight, Source.FWidth);
    for I := 0 to FHeight - 1 do
      for J := 0 to FWidth - 1 do
        Sub_0084A150(I, J, Source.Sub_0084A130(I, J));
    SetOnChange(Source.FOnChange);
  end;
end;

procedure TXCollisionMask.Sub_0084A0E0;
var
  I, J: Integer;
begin
  Sub_0084A1C8(FHeight, FWidth);
  for I := 0 to FHeight - 1 do
    for J := 0 to FWidth - 1 do
      FMask[I][J] := False;
  if Assigned(FOnChange) then
    FOnChange(Self);
end;

function TXCollisionMask.Sub_0084A130(ARow, ACol: Integer): Boolean;
begin
  if (ARow >= 0) and (ARow < FHeight) and (ACol >= 0) and (ACol < FWidth) then
    Result := FMask[ARow][ACol]
  else
    Result := False;
end;

procedure TXCollisionMask.Sub_0084A150(ARow, ACol: Integer; Value: Boolean);
begin
  if FMask[ARow][ACol] <> Value then
  begin
    FMask[ARow][ACol] := Value;
    if Assigned(FOnChange) then
      FOnChange(Self);
  end;
end;

procedure TXCollisionMask.Sub_0084A188;
var
  I, J: Integer;
begin
  for I := 0 to FHeight - 1 do
    for J := 0 to FWidth - 1 do
      FMask[I][J] := False;
  if Assigned(FOnChange) then
    FOnChange(Self);
end;

procedure TXCollisionMask.Sub_0084A1C8(AHeight, AWidth: Integer);
begin
  if (AWidth <> FWidth) or (AHeight <> FHeight) then
  begin
    FWidth := AWidth;
    FHeight := AHeight;
    SetLength(FMask, AHeight, AWidth);
    if Assigned(FOnChange) then
      FOnChange(Self);
  end;
end;

procedure TXCollisionMask.SetOnChange(Value: TNotifyEvent);
begin
  FOnChange := Value;
end;

procedure TXCollisionMask.SetWidth(Value: Integer);
begin
  if Value <> FWidth then
  begin
    FWidth := Value;
    SetLength(FMask, FHeight, FWidth);
    if Assigned(FOnChange) then
      FOnChange(Self);
  end;
end;

procedure TXCollisionMask.SetHeight(Value: Integer);
begin
  if Value <> FHeight then
  begin
    FHeight := Value;
    SetLength(FMask, FHeight, FWidth);
    if Assigned(FOnChange) then
      FOnChange(Self);
  end;
end;

procedure TXCollisionMask.Sub_0084A298(Stream: TStream);
var
  Rows, Cols, Row, Col: Integer;
  Value: Boolean;
begin
  if Stream <> nil then
  begin
    Stream.Read(Rows, 4);
    Stream.Read(Cols, 4);
    Sub_0084A1C8(Rows, Cols);
    for Row := 0 to FHeight - 1 do
      for Col := 0 to FWidth - 1 do
      begin
        Stream.Read(Value, 1);
        Sub_0084A150(Row, Col, Value);
      end;
    Stream.Read(FReflect, 1);
  end;
end;

procedure TXCollisionMask.Sub_0084A348(Stream: TStream);
var
  Row, Col: Integer;
  Value: Boolean;
begin
  if Stream <> nil then
  begin
    Stream.Write(FHeight, 4);
    Stream.Write(FWidth, 4);
    for Row := 0 to FHeight - 1 do
      for Col := 0 to FWidth - 1 do
      begin
        Value := Sub_0084A130(Row, Col);
        Stream.Write(Value, 1);
      end;
    Stream.Write(FReflect, 1);
  end;
end;

{ ----------------------------------------------------------------------------------------- TXCollisionInterface }

constructor TXCollisionInterface.Create;
begin
  inherited Create;
  FWorld := nil;
  FMask := nil;
  FPath := TXPath.Create;
  FPath.FCollision := Self;
  FScaleFactor := 1.0;
  FIsStanding := False;
  Sub_0084A4F8;
end;

destructor TXCollisionInterface.Destroy;
begin
  FPath.Destroy;
  Sub_0084D080;
  inherited Destroy;
end;

procedure TXCollisionInterface.Sub_0084A480(Source: TXCollisionInterface);
begin
  if Source = nil then
    Exit;
  SetWorld(Source.FWorld);
  SetMask(Source.FMask);
  FMask.SetOnChange(Sub_0084A5A0);
  FRotate := Source.FRotate;
  FScaleFactor := Source.FScaleFactor;
  FPriority := Source.FPriority;
  FNullPriority := Source.FNullPriority;
  FTransformMaskOptions := Source.FTransformMaskOptions;
  FLayerOptions := Source.FLayerOptions;
  FOptions := Source.FOptions;
  FTestTypeOption := Source.FTestTypeOption;
  FTestPriorityOption := Source.FTestPriorityOption;
  FTestUnitOption := Source.FTestUnitOption;
  FOnFailed := Source.FOnFailed;
end;

procedure TXCollisionInterface.Sub_0084A4F8;
begin
  if FMask <> nil then
    FMask.Sub_0084A0E0;
  FRotate := 0;
  FScaleFactor := 1.0;
  FPriority := 0;
  FNullPriority := 0;
  FTransformMaskOptions := [];
  FLayerOptions := [];
  FOptions := [];
  FTestTypeOption := cttoNone;
  FTestPriorityOption := ctpoLequal;
  FTestUnitOption := ctuoAlways;
end;

procedure TXCollisionInterface.Sub_0084A548(X, Y: Integer);
begin
  Sub_0084D080;
  FStandX := X;
  FStandY := Y;
  FStandScaleFactor := FScaleFactor;
  FStandRotate := FRotate;
  FStandTransformMaskOptions := FTransformMaskOptions;
  FStandLayerOptions := FLayerOptions;
  FStandOptions := FOptions;
  FStandTestTypeOption := FTestTypeOption;
  FStandTestPriorityOption := FTestPriorityOption;
  FStandTestUnitOption := FTestUnitOption;
  Sub_0084D648(X, Y);
end;

procedure TXCollisionInterface.Sub_0084A5A0(Sender: TObject);
begin
end;

function TXCollisionInterface.Sub_0084A5A4(const P: TAffineVector; var R: TAffineVector; Radius: Integer): Boolean;
var
  Pt: TPoint;
  CX, CY, BestX, BestY, BestD, I, J, N, A: Integer;
  W: TXWorld;
begin
  R := P;
  Pt := TXWorld(FWorld).Sub_007D9374(P);
  if Sub_0084A7D8(Pt.X, Pt.Y) then
  begin
    Result := True;
    Exit;
  end;
  CX := Pt.X;
  CY := Pt.Y;
  BestX := -1;
  BestY := -1;
  BestD := MaxInt;
  if Radius > 0 then
    N := Radius
  else
  begin
    W := TXWorld(FWorld);
    A := Sub_004A6D18(W.FWidth - CX, CX);
    N := Sub_004A6D18(A, Sub_004A6D18(W.FHeight - CY, CY));
  end;
  for I := 1 to N - 1 do
    if (BestX < 0) or (BestY < 0) then
      for J := 0 to I * 2 do
      begin
        if Sub_0084A7D8(CX - I, CY - I + J) and (Abs(I - J) < BestD) then
        begin
          BestX := CX - I;
          BestY := CY - I + J;
          BestD := Abs(I - J);
        end;
        if Sub_0084A7D8(CX + I, CY - I + J) and (Abs(I - J) < BestD) then
        begin
          BestX := CX + I;
          BestY := CY - I + J;
          BestD := Abs(I - J);
        end;
        if Sub_0084A7D8(CX - I + J, CY - I) and (Abs(I - J) < BestD) then
        begin
          BestX := CX - I + J;
          BestY := CY - I;
          BestD := Abs(I - J);
        end;
        if Sub_0084A7D8(CX - I + J, CY + I) and (Abs(I - J) < BestD) then
        begin
          BestX := CX - I + J;
          BestY := CY + I;
          BestD := Abs(I - J);
        end;
      end;
  if (BestX >= 0) and (BestY >= 0) then
  begin
    R := TXWorld(FWorld).Sub_007D93CC(BestY, BestX);
    Result := True;
  end
  else
    Result := False;
end;

{ Priority test of one other collision object against Self (cases 2..7 of TXCollisionTestPriorityOption fail). }
function PriorityFails(Opt: TXCollisionTestPriorityOption; V, Prio: Integer): Boolean; inline;
begin
  case Opt of
    ctpoLess: Result := V <= Prio;
    ctpoLequal: Result := V < Prio;
    ctpoEqual: Result := V <> Prio;
    ctpoGequal: Result := V > Prio;
    ctpoGreater: Result := V >= Prio;
    ctpoNotEqual: Result := V = Prio;
  else
    Result := False;
  end;
end;

{ Cell test shared by 0x84A7D8 and 0x84A958 (same code inlined there). }
function CellFails(Self: TXCollisionInterface; Cell: TXCell): Boolean;
var
  K, V: Integer;
  List: PPointerObjectList;
begin
  Result := False;
  V := Cell.FTag;
  if V <> 1 then
  begin
    if PriorityFails(Self.FTestPriorityOption, V, Self.FPriority) then
    begin
      Result := True;
      Exit;
    end;
    List := Cell.List;
    for K := Cell.Count - 1 downto 0 do
      if Pointer(List^[K]) <> Pointer(Self) then
        if PriorityFails(Self.FTestPriorityOption, TXCollisionInterface(List^[K]).FPriority, Self.FPriority) then
        begin
          Result := True;
          Exit;
        end;
  end;
end;

function TXCollisionInterface.Sub_0084A7D8(X, Y: Integer): Boolean;
var
  W: TXWorld;
begin
  Result := False;
  W := TXWorld(FWorld);
  if (X >= 0) and (X < W.FWidth) and (Y >= 0) and (Y < W.FHeight) then
  begin
    if CellFails(Self, W.FCells[Y][X]) then
      Exit;
    Result := True;
  end;
end;

function TXCollisionInterface.Sub_0084A930(const P: TAffineVector): Boolean;
var
  Pt: TPoint;
begin
  Pt := TXWorld(FWorld).Sub_007D9374(P);
  Result := Sub_0084A7D8(Pt.X, Pt.Y);
end;

function TXCollisionInterface.Sub_0084A958(X, Y: Integer): Boolean;
var
  J, I, CX, CY, A, HX, HY, MinX, MaxX, MinY, MaxY: Integer;
  Scale, FX, FY, Ang: Single;
  P0, P1, P2, P3: TPoint;
  Cells: TXWorldCells;
  V: TAffineVector;
  W: TXWorld;
begin
  if (coTest in FOptions) and (FTestTypeOption <> cttoNone) then
  begin
    Result := False;
    W := TXWorld(FWorld);
    if (X < 0) or (X >= W.FWidth) or (Y < 0) or (Y >= W.FHeight) then
      Exit;
    Cells := W.FCells;
    if FTestTypeOption = cttoPriority then
    begin
      if FTestPriorityOption = ctpoNever then
      begin
        Result := False;
        Exit;
      end
      else if FTestPriorityOption = ctpoAlways then
      begin
        Result := True;
        Exit;
      end;
    end;
    if tmoScale in FTransformMaskOptions then
      Scale := FScaleFactor
    else
      Scale := 1;
    if (FMask.FWidth < 2) and (FMask.FHeight < 2) then
    begin
      if CellFails(Self, Cells[Y][X]) then
        Exit;
    end
    else
    begin
      if tmoRotate in FTransformMaskOptions then
        A := FRotate
      else
        A := 90;
      HX := FMask.FWidth div 2;
      HY := FMask.FHeight div 2;
      FX := Sub_004A6A5C(HX * Scale);
      FY := Sub_004A6A5C(HY * Scale);
      Ang := Sub_004A64E4(A);
      V := Sub_004A2188(-FX, 0, -FY);
      V := Sub_004A3C30(V, Ang);
      P0 := Point(Sub_004A6A5C(V[0]) + X, Sub_004A6A5C(V[2]) + Y);
      V := Sub_004A2188(FX, 0, -FY);
      V := Sub_004A3C30(V, Ang);
      P1 := Point(Sub_004A6A5C(V[0]) + X, Sub_004A6A5C(V[2]) + Y);
      V := Sub_004A2188(FX, 0, FY);
      V := Sub_004A3C30(V, Ang);
      P2 := Point(Sub_004A6A5C(V[0]) + X, Sub_004A6A5C(V[2]) + Y);
      V := Sub_004A2188(-FX, 0, FY);
      V := Sub_004A3C30(V, Ang);
      P3 := Point(Sub_004A6A5C(V[0]) + X, Sub_004A6A5C(V[2]) + Y);
      MinY := P0.Y;
      MaxY := P0.Y;
      if P1.Y < MinY then MinY := P1.Y;
      if P2.Y < MinY then MinY := P2.Y;
      if MinY > P3.Y then MinY := P3.Y;
      if MaxY < P1.Y then MaxY := P1.Y;
      if MaxY < P2.Y then MaxY := P2.Y;
      if MaxY < P3.Y then MaxY := P3.Y;
      MinX := P0.X;
      MaxX := P0.X;
      if MinX > P1.X then MinX := P1.X;
      if MinX > P2.X then MinX := P2.X;
      if MinX > P3.X then MinX := P3.X;
      if MaxX < P1.X then MaxX := P1.X;
      if MaxX < P2.X then MaxX := P2.X;
      if MaxX < P3.X then MaxX := P3.X;
      MinY := MinY - Sub_004A6A5C(Sqrt(FMask.FWidth));
      MaxY := MaxY + Sub_004A6A5C(Sqrt(FMask.FHeight));
      MinX := MinX - Sub_004A6A5C(Sqrt(FMask.FWidth));
      MaxX := MaxX + Sub_004A6A5C(Sqrt(FMask.FHeight));
      if MinY < 0 then MinY := 0;
      if MaxY > W.FHeight - 1 then MaxY := W.FHeight - 1;
      if MinX < 0 then MinX := 0;
      if MaxX > W.FWidth - 1 then MaxX := W.FWidth - 1;
      for J := MinY to MaxY do
        for I := MinX to MaxX do
        begin
          V := Sub_004A2188(J - Y, 0, I - X);
          V := Sub_004A3C30(V, -Ang);
          CX := Sub_004A6A5C(HY * Scale + V[2]);
          if FMask.FReflect then
            CY := Sub_004A6A5C(HX * Scale + V[0])
          else
            CY := Sub_004A6A5C(HX * Scale + -V[0]);
          if FMask.Sub_0084A130(CX, CY) then
            if CellFails(Self, Cells[J][I]) then
              Exit;
        end;
    end;
  end;
  Result := True;
end;

function Sub_0084B0DC(V: Single): Single;
begin
  if V >= 0 then
    Result := 1
  else                                      { NaN too }
    Result := -1;
end;

function TXCollisionInterface.Sub_0084B10C(const P, Dir: TAffineVector; Dist: Single;
  var NearP, FarP: TAffineVector): Byte;
var
  Pt, Pt2: TPoint;
  V24, V2C, V34, V3C, V44, V4C, V54, V5C, V64: TVector2f;
  F68, F6C, F74, F78: Single;
  B6D, B6E: Boolean;
  W, H, CS, J: Integer;
  M: TXWorld;
  V94, VA0, VAC, VB8, VC4: TAffineVector;
begin
  Result := 0;
  M := TXWorld(FWorld);
  W := M.FWidth;
  H := M.FHeight;
  V94 := Sub_004A2338(P, Sub_004A368C(Dir, Dist));
  VAC := P;
  NearP := P;
  FarP := P;
  VC4 := Sub_004A368C(Dir, 0.05);
  F74 := Sub_0084B0DC(Dir[0]);
  F78 := Sub_0084B0DC(Dir[2]);
  V3C[0] := -F74 * 0.25;
  V3C[1] := 0.25 * F78;
  V44[0] := 0.25 * F74;
  V44[1] := 0.25 * F78;
  V4C[0] := 0.25 * F74;
  V4C[1] := -F78 * 0.25;
  CS := M.FBlockSize;
  B6E := False;
  V54 := V3C;
  V5C := V44;
  V64 := V4C;
  Sub_0050FCA0(V54, CS);
  Sub_0050FCA0(V5C, CS);
  Sub_0050FCA0(V64, CS);
  F6C := Dist * Dist;
  CS := M.FBlockSize;
  while True do
  begin
    VA0 := VAC;
    F68 := 2 * VAC[0];
    if Abs(Sub_004A6A5C(F68) - F68) < 1E-6 then
      if NotTrue(Dir[0] >= 0) then VA0[0] := VA0[0] - 0.05 else VA0[0] := VA0[0] + 0.05;  { 84B313 }
    F68 := 2 * VAC[2];
    if Abs(Sub_004A6A5C(F68) - F68) < 1E-6 then
      if NotTrue(Dir[2] >= 0) then VA0[2] := VA0[2] - 0.05 else VA0[2] := VA0[2] + 0.05;  { 84B382 }
    Pt := M.Sub_007D9374(VA0);
    J := Pt.Y;
    if (J >= H) or (J < 0) or (Pt.X >= W) or (Pt.X < 0) then
    begin
      Result := 1;
      Break;
    end;
    if not Sub_0084A958(Pt.X, J) then
    begin
      Result := 2;
      B6E := True;
    end
    else if B6E then
      Break;
    if not M.Sub_007D7CA8(J, Pt.X) then
    begin
      Pt2.X := (Pt.X div CS) * CS + CS div 2;
      Pt2.Y := (J div CS) * CS + CS div 2;
      VB8 := M.Sub_007D9440(Pt2);
      VB8[0] := VB8[0] - 0.25;
      VB8[2] := VB8[2] - 0.25;
      V24[0] := VB8[0] + V54[0]; V24[1] := VB8[2] + V54[1];
      V2C[0] := VB8[0] + V5C[0]; V2C[1] := VB8[2] + V5C[1];
      V34[0] := VB8[0] + V64[0]; V34[1] := VB8[2] + V64[1];
    end
    else
    begin
      VB8 := M.Sub_007D9440(Pt);
      V24[0] := VB8[0] + V3C[0]; V24[1] := VB8[2] + V3C[1];
      V2C[0] := VB8[0] + V44[0]; V2C[1] := VB8[2] + V44[1];
      V34[0] := VB8[0] + V4C[0]; V34[1] := VB8[2] + V4C[1];
    end;
    if not B6E then
      NearP := FarP;
    B6D := not Sub_0050E43C(FarP[0], FarP[2], V24[0], V24[1], V2C[0], V2C[1], P[0], P[2], V94[0], V94[2]);
    if Sub_0050E43C(VA0[0], VA0[2], V2C[0], V2C[1], V34[0], V34[1], P[0], P[2], V94[0], V94[2]) then
      if B6D or (Sub_004A3988(VA0, P) < Sub_004A3988(FarP, P)) then
        FarP := VA0;
    if Result = 1 then
      Break;
    if Sub_004A3988(FarP, P) >= F6C then
      Break;
    VAC := Sub_004A2338(FarP, VC4);
  end;
end;

function Sub_0084B66C(V: Single): Single;
begin
  if V >= 0 then
    Result := 1
  else                                      { NaN too }
    Result := -1;
end;

function TXCollisionInterface.Sub_0084B714(const P, Dir: TAffineVector; Dist: Single;
  var NearP, FarP: TAffineVector): Byte;

  { 0x84B69C: CheckPosition }
  function CheckPosition(X, Y: Integer): Boolean;
  begin
    if Sub_0084A7D8(X, Y) then
      Result := True
    else if (Sub_0084A7D8(X + 1, Y) or Sub_0084A7D8(X - 1, Y)) and
      (Sub_0084A7D8(X, Y + 1) or Sub_0084A7D8(X, Y - 1)) then
      Result := True
    else
      Result := False;
  end;

var
  Pt, Pt2: TPoint;
  V24, V2C, V34, V3C, V44, V4C, V54, V5C, V64: TVector2f;
  F68, F6C, F74, F78: Single;
  B6D: Boolean;
  W, H, CS, J: Integer;
  M: TXWorld;
  V94, VA0, VAC, VB8, VC4: TAffineVector;
begin
  Result := 0;
  M := TXWorld(FWorld);
  W := M.FWidth;
  H := M.FHeight;
  V94 := Sub_004A2338(P, Sub_004A368C(Dir, Dist));
  VAC := P;
  NearP := P;
  FarP := P;
  VC4 := Sub_004A368C(Dir, 0.05);
  F74 := Sub_0084B66C(Dir[0]);
  F78 := Sub_0084B66C(Dir[2]);
  V3C[0] := -F74 * 0.25;
  V3C[1] := 0.25 * F78;
  V44[0] := 0.25 * F74;
  V44[1] := 0.25 * F78;
  V4C[0] := 0.25 * F74;
  V4C[1] := -F78 * 0.25;
  CS := M.FBlockSize;
  V54 := V3C;
  V5C := V44;
  V64 := V4C;
  Sub_0050FCA0(V54, CS);
  Sub_0050FCA0(V5C, CS);
  Sub_0050FCA0(V64, CS);
  F6C := Dist * Dist;
  CS := M.FBlockSize;
  while True do
  begin
    VA0 := VAC;
    F68 := 2 * VAC[0];
    if Abs(Sub_004A6A5C(F68) - F68) < 1E-6 then
      if NotTrue(Dir[0] >= 0) then VA0[0] := VA0[0] - 0.05 else VA0[0] := VA0[0] + 0.05;  { 84B917 }
    F68 := 2 * VAC[2];
    if Abs(Sub_004A6A5C(F68) - F68) < 1E-6 then
      if NotTrue(Dir[2] >= 0) then VA0[2] := VA0[2] - 0.05 else VA0[2] := VA0[2] + 0.05;  { 84B986 }
    Pt := M.Sub_007D9374(VA0);
    J := Pt.Y;
    if (J >= H) or (J < 0) or (Pt.X >= W) or (Pt.X < 0) then
    begin
      Result := 1;
      Break;
    end;
    if not CheckPosition(Pt.X, J) then
      Result := 2;
    if not M.Sub_007D7CA8(J, Pt.X) then
    begin
      Pt2.X := (Pt.X div CS) * CS + CS div 2;
      Pt2.Y := (J div CS) * CS + CS div 2;
      VB8 := M.Sub_007D9440(Pt2);
      VB8[0] := VB8[0] - 0.25;
      VB8[2] := VB8[2] - 0.25;
      V24[0] := VB8[0] + V54[0]; V24[1] := VB8[2] + V54[1];
      V2C[0] := VB8[0] + V5C[0]; V2C[1] := VB8[2] + V5C[1];
      V34[0] := VB8[0] + V64[0]; V34[1] := VB8[2] + V64[1];
    end
    else
    begin
      VB8 := M.Sub_007D9440(Pt);
      V24[0] := VB8[0] + V3C[0]; V24[1] := VB8[2] + V3C[1];
      V2C[0] := VB8[0] + V44[0]; V2C[1] := VB8[2] + V44[1];
      V34[0] := VB8[0] + V4C[0]; V34[1] := VB8[2] + V4C[1];
    end;
    NearP := FarP;
    B6D := not Sub_0050E43C(FarP[0], FarP[2], V24[0], V24[1], V2C[0], V2C[1], P[0], P[2], V94[0], V94[2]);
    if Sub_0050E43C(VA0[0], VA0[2], V2C[0], V2C[1], V34[0], V34[1], P[0], P[2], V94[0], V94[2]) then
      if B6D or (Sub_004A3988(VA0, P) < Sub_004A3988(FarP, P)) then
        FarP := VA0;
    if Result <> 0 then
      Break;
    if Sub_004A3988(FarP, P) >= F6C then
      Break;
    VAC := Sub_004A2338(FarP, VC4);
  end;
end;

function Sub_0084BC5C(V: Single): Single;
begin
  if V >= 0 then
    Result := 1
  else                                      { NaN too }
    Result := -1;
end;

function TXCollisionInterface.Sub_0084BC8C(const First, Last: TAffineVector; var Hit: TAffineVector): Byte;
var
  Cell, CenterCell: TPoint;
  Distance, Twice, Distance2, SignX, SignZ: Single;
  A, B, C, OffsetA, OffsetB, OffsetC, CornerA, CornerB, CornerC: TVector2f;
  HasFirst: Boolean;
  CellSize, Width, Height: Integer;
  G: TXWorld;
  Direction, Previous, Current, Center, Step: TAffineVector;
begin
  G := TXWorld(FWorld);
  Width := G.FWidth;
  Height := G.FHeight;
  Direction := Sub_004A2504(Last, First);
  Distance := Sub_004A31FC(Direction);
  if C1E6 > Distance then
  begin
    Hit := First;
    Cell := G.Sub_007D9374(Hit);
    if (Cell.Y >= Height) or (Cell.Y < 0) or (Cell.X >= Width) or (Cell.X < 0) then
    begin
      Result := 1;
      Exit;
    end;
    if not Sub_0084A958(Cell.X, Cell.Y) then
      Result := 2
    else
      Result := 0;
    Exit;
  end;
  Sub_004A35D4(Direction, 1 / Distance);
  Current := First;
  Previous := First;
  Sub_004A368C(Direction, 0.05, Step);
  SignX := Sub_0084BC5C(Direction[0]);
  SignZ := Sub_0084BC5C(Direction[2]);
  OffsetA[0] := -SignX * 0.25;
  OffsetA[1] := 0.25 * SignZ;
  OffsetB[0] := 0.25 * SignX;
  OffsetB[1] := 0.25 * SignZ;
  OffsetC[0] := 0.25 * SignX;
  OffsetC[1] := -SignZ * 0.25;
  CellSize := G.FBlockSize;
  CornerA := OffsetA;
  CornerB := OffsetB;
  CornerC := OffsetC;
  Sub_0050FCA0(CornerA, CellSize);
  Sub_0050FCA0(CornerB, CellSize);
  Sub_0050FCA0(CornerC, CellSize);
  Distance2 := Distance * Distance;
  repeat
    Hit := Current;
    Twice := 2 * Current[0];
    if Abs(Sub_004A6A5C(Twice) - Twice) < 0.000001 then
      if NotTrue(Direction[0] >= 0) then Hit[0] := Hit[0] - 0.05 else Hit[0] := Hit[0] + 0.05;  { 84BEE4 }
    Twice := 2 * Current[2];
    if Abs(Sub_004A6A5C(Twice) - Twice) < 0.000001 then
      if NotTrue(Direction[2] >= 0) then Hit[2] := Hit[2] - 0.05 else Hit[2] := Hit[2] + 0.05;  { 84BF43 }
    Cell := G.Sub_007D9374(Hit);
    if (Cell.Y >= Height) or (Cell.Y < 0) or (Cell.X >= Width) or (Cell.X < 0) then
    begin
      Result := 1;
      Hit := Previous;
      Exit;
    end;
    if not Sub_0084A958(Cell.X, Cell.Y) then
    begin
      Result := 2;
      Hit := Previous;
      Exit;
    end;
    if not G.Sub_007D7CA8(Cell.Y, Cell.X) then
    begin
      CenterCell.X := Cell.X div CellSize * CellSize + CellSize div 2;
      CenterCell.Y := Cell.Y div CellSize * CellSize + CellSize div 2;
      Center := G.Sub_007D9440(CenterCell);
      Center[0] := Center[0] - 0.25;
      Center[2] := Center[2] - 0.25;
      A[0] := Center[0] + CornerA[0]; A[1] := Center[2] + CornerA[1];
      B[0] := Center[0] + CornerB[0]; B[1] := Center[2] + CornerB[1];
      C[0] := Center[0] + CornerC[0]; C[1] := Center[2] + CornerC[1];
    end
    else
    begin
      Center := G.Sub_007D9440(Cell);
      A[0] := Center[0] + OffsetA[0]; A[1] := Center[2] + OffsetA[1];
      B[0] := Center[0] + OffsetB[0]; B[1] := Center[2] + OffsetB[1];
      C[0] := Center[0] + OffsetC[0]; C[1] := Center[2] + OffsetC[1];
    end;
    HasFirst := Sub_0050E43C(Previous[0], Previous[2], A[0], A[1], B[0], B[1], First[0], First[2],
      Last[0], Last[2]);
    if Sub_0050E43C(Hit[0], Hit[2], B[0], B[1], C[0], C[1], First[0], First[2], Last[0], Last[2]) then
    begin
      if (not HasFirst) or (Sub_004A3988(Hit, First) < Sub_004A3988(Previous, First)) then
        Previous := Hit;
    end
    else if not HasFirst then
    begin
      Hit := Current;
      Result := 0;
      Exit;
    end;
    if Sub_004A3988(Previous, First) >= Distance2 then
    begin
      Hit := Last;
      Break;
    end;
    Current := Sub_004A2338(Previous, Step);
  until False;
  Result := 0;
  Hit[1] := 0;
end;

function TXCollisionInterface.Sub_0084C63C(AIndex: Integer; P2, P3: TAffineVector; AFlag: Boolean;
  var ANear, AFar: TAffineVector): Boolean;
var
  L4: TXWorld;
  X0, X1, Y0, Y1: Single;
  IX1, IY1: Integer;
  DX, DY, CX, CY, F60, F64, F68, F6C: Single;
  IXV, IYV: Integer;
  SaveF14: Integer;
  SaveF28: TXCollisionTestPriorityOption;
  B7A, B7B, B7C, B7D: Boolean;
  L84, L88: Integer;
  IX0, IY0, Level, I, X2, Y2: Integer;
  Hit, T: Boolean;

  { 0x84C254: GetShiftedPosition }
  function GetShiftedPosition(A, B, E: Single): TAffineVector;
  var
    TA, TB, K, FracA, FracB, S, D1, D2, TT: Single;
    V3C, Dir, V58, R: TAffineVector;
  begin
    TA := (A - L4.FWidth / 2.0) / 2.0;
    TB := (B - L4.FHeight / 2.0) / 2.0;
    Sub_004A2144(V3C, TA, 0, TB);
    Sub_004A2504(V3C, P2, Dir);
    Dir[1] := 0;
    if C1E6 >= Sub_004A31FC(Dir) then
    begin
      Result := P2;
      Exit;
    end;
    FracA := A - Sub_004A6AD4(A);
    FracB := B - Sub_004A6AD4(B);
    K := 1.0;
    if FracA > 0 then
      if NotTrue(E * Dir[0] >= 0) then  { 84C322 }
        K := FracA
      else
        K := 1.0 - FracA;
    if FracB > 0 then
      if NotTrue(E * Dir[2] >= 0) then  { 84C356 }
        K := FracB
      else
        K := 1.0 - FracB;
    S := Sub_004A6AF8(E) * K / 4.0;
    if K / 2.0 < Abs(E) then
      E := S;
    D1 := Sub_005103E0(P2, P3);
    D2 := Sub_005103E0(P2, V3C);
    Sub_004A328C(Dir);
    TT := E + D2;
    TT := Sub_004A6E64(TT, 0, D1);
    Sub_004A368C(Dir, TT, V58);
    R := Sub_004A2338(P2, V58);
    if E <> S then
    begin
      TA := 2.0 * R[0];
      TB := 2.0 * R[2];
      if (not ((FracA < 0) or (FracA > 0)) and SameOrNaN(Abs(TA - Sub_004A6AD4(TA)), 0)) or  { 84C441, 84C45F }
        (not ((FracB < 0) or (FracB > 0)) and SameOrNaN(Abs(TB - Sub_004A6AD4(TB)), 0)) then  { 84C46D, 84C48B }
      begin
        TT := S + D2;
        TT := Sub_004A6E64(TT, 0, D1);
        Sub_004A368C(Dir, TT, V58);
        R := Sub_004A2338(P2, V58);
      end;
    end;
    Result := R;
  end;

  { 0x84C514: IsCollision }
  function IsCollision(L, X, Y: Integer): Boolean;
  var
    Q: ^TXQuadTree;
  begin
    if L = 0 then
      Result := not Sub_0084A7D8(X, Y)
    else
    begin
      Q := @L4.FField0641[AIndex];
      if (Y >= 0) and (Y <= High(Q^.Blocks[L - 1])) and (X >= 0) and (X <= High(Q^.Blocks[L - 1][Y])) then
        Result := Q^.Blocks[L - 1][Y][X] > 0
      else
        Result := True;
    end;
  end;

  { 0x84C5A4: IsFullCollision }
  function IsFullCollision(L, X, Y: Integer): Boolean;
  var
    Q: ^TXQuadTree;
  begin
    if L = 0 then
      Result := not Sub_0084A7D8(X, Y)
    else
    begin
      Q := @L4.FField0641[AIndex];
      if (Y >= 0) and (Y <= High(Q^.Blocks[L - 1])) and (X >= 0) and (X <= High(Q^.Blocks[L - 1][Y])) then
        Result := (1 shl (L * 2)) = Q^.Blocks[L - 1][Y][X]
      else
        Result := True;
    end;
  end;

begin
  if (FWorld <> nil) and (AIndex >= 0) and (High(TXWorld(FWorld).FField0641) >= AIndex) then
  begin
    L4 := TXWorld(FWorld);
    SaveF14 := FPriority;
    SaveF28 := FTestPriorityOption;
    FPriority := L4.FField0641[AIndex].Priority;
    FTestPriorityOption := TXCollisionTestPriorityOption(L4.FField0641[AIndex].Comparison);
    ANear := P2;
    AFar := P3;
    X0 := 2 * P2[0] + L4.FWidth / 2;
    Y0 := 2 * P2[2] + L4.FHeight / 2;
    X1 := 2 * P3[0] + L4.FWidth / 2;
    Y1 := 2 * P3[2] + L4.FHeight / 2;
    IX0 := Sub_004A6AD4(X0);
    IY0 := Sub_004A6AD4(Y0);
    IX1 := Sub_004A6AD4(X1);
    IY1 := Sub_004A6AD4(Y1);
    if (Abs(X0 - Sub_004A6A5C(X0)) < 1e-5) and NotTrue(X1 >= X0) then Dec(IX0);  { 84C7BB }
    if (Abs(X1 - Sub_004A6A5C(X1)) < 1e-5) and NotTrue(X0 >= X1) then Dec(IX1);  { 84C7ED }
    if (Abs(Y0 - Sub_004A6A5C(Y0)) < 1e-5) and NotTrue(Y1 >= Y0) then Dec(IY0);  { 84C821 }
    if (Abs(Y1 - Sub_004A6A5C(Y1)) < 1e-5) and NotTrue(Y0 >= Y1) then Dec(IY1);  { 84C853 }
    if (IX0 = IX1) and (IY0 = IY1) then
      Result := Sub_0084A7D8(IX0, IY0)
    else if not AFlag and (not Sub_0084A7D8(IX0, IY0) or not Sub_0084A7D8(IX1, IY1)) then
      Result := False
    else
    begin
      Result := True;
      B7C := False;
      B7D := False;
      IX1 := Sub_004A6AD4(X1);
      IY1 := Sub_004A6AD4(Y1);
      L84 := High(L4.FField0641[AIndex].Blocks) + 2;
      B7A := NotTrue(Abs(Y1 - Y0) <= 1e-6);  { 84C8FA }
      B7B := NotTrue(Abs(X1 - X0) <= 1e-6);  { 84C911 }
      if B7A then DX := (X1 - X0) / Abs(Y1 - Y0);
      if B7B then DY := (Y1 - Y0) / Abs(X1 - X0);
      CX := X0;
      CY := Y0;
      IXV := Sub_004A6AD4(CX);
      IYV := Sub_004A6AD4(CY);
      if not ((CX - IXV < 0) or (CX - IXV > 0)) and NotTrue(X1 >= X0) then Dec(IXV);  { 84C97A, 84C985 }
      if not ((CY - IYV < 0) or (CY - IYV > 0)) and NotTrue(Y1 >= Y0) then Dec(IYV);  { 84C999, 84C9A8 }
      while (not AFlag and Result) or (AFlag and (not B7C or not B7D)) do
      begin
        Level := -2;
        L88 := 0;
        if AFlag and B7C and not B7D then
        begin
          for I := 0 to L84 - 1 do
            if not IsFullCollision(I, IXV shr I, IYV shr I) then
            begin
              Level := I - 1;
              Break;
            end;
          if Level < 0 then Level := 0;
          L88 := 1 shl Level;
        end
        else
          for I := 0 to L84 - 1 do
            if IsCollision(I, IXV shr I, IYV shr I) then
            begin
              Level := I - 1;
              if I > 0 then L88 := 1 shl Level;
              Break;
            end;
        if Level < 0 then
        begin
          Result := Level = -2;
          if Result then Break;
          if AFlag and not B7C then
          begin
            ANear := GetShiftedPosition(CX, CY, -0.001);
            B7C := True;
          end;
          Continue;
        end;
        X2 := IXV shr Level;
        Y2 := IYV shr Level;
        if ((X2 = IX1 shr Level) or SameOrNaN((X2 + 1) shl Level, X1)) and  { 84CAFC }
          ((Y2 = IY1 shr Level) or SameOrNaN((Y2 + 1) shl Level, Y1)) then  { 84CB26 }
        begin
          if AFlag and B7C and not B7D and not IsCollision(Level, IXV shr Level, IYV shr Level) then
            AFar := GetShiftedPosition(CX, CY, 0.001);
          Break;
        end;
        IXV := X2 shl Level;
        IYV := Y2 shl Level;
        Hit := False;
        if B7B and not Hit then
        begin
          if X1 > X0 then
          begin
            F68 := IXV + L88;
            F64 := (F68 - X0) * DY + Y0;
          end
          else
          begin
            F68 := IXV;
            F64 := (X0 - F68) * DY + Y0;
          end;
          T := (IYV <= F64) and (IYV + L88 >= F64);
          if not B7A and not T then
          begin
            F64 := Sub_004A6A5C(F64);
            T := (IYV <= F64) and (IYV + L88 >= F64);
          end;
          if T then
          begin
            Hit := True;
            if AFlag and B7C and not B7D and Sub_0084A7D8(IXV, IYV) then
            begin
              AFar := GetShiftedPosition(CX, CY, 0.001);
              Break;
            end;
            CX := F68;
            CY := F64;
            IYV := Sub_004A6A5C(CY);
            if IYV > CY then Dec(IYV);
            if IYV + 1e-5 > CY then
            begin
              CY := IYV;
              if (Y1 < Y0) and (IYV > Y1) then Dec(IYV);
            end
            else if (IYV + 1) - 1e-5 < CY then
            begin
              CY := IYV + 1;
              if (Y1 > Y0) and (IYV + 1 < Y1) then Inc(IYV);
            end;
            if X1 > X0 then Inc(IXV, L88) else Dec(IXV);
            if not ((CX < X1) or (CX > X1)) and not ((CY < Y1) or (CY > Y1)) then Break;  { 84CDC0, 84CDCB }
          end;
        end;
        if B7A and not Hit then
        begin
          if Y1 > Y0 then
          begin
            F6C := IYV + L88;
            F60 := (F6C - Y0) * DX + X0;
          end
          else
          begin
            F6C := IYV;
            F60 := (Y0 - F6C) * DX + X0;
          end;
          T := (IXV <= F60) and (IXV + L88 >= F60);
          if not T then
          begin
            F60 := Sub_004A6A5C(F60);
            T := (IXV <= F60) and (IXV + L88 >= F60);
          end;
          if T then
          begin
            if AFlag and B7C and not B7D and Sub_0084A7D8(IXV, IYV) then
            begin
              AFar := GetShiftedPosition(CX, CY, 0.001);
              Break;
            end;
            CX := F60;
            CY := F6C;
            IXV := Sub_004A6A5C(CX);
            if IXV > CX then Dec(IXV);
            if IXV + 1e-5 > CX then
            begin
              CX := IXV;
              if (X1 < X0) and (IXV > X1) then Dec(IXV);
            end
            else if (IXV + 1) - 1e-5 < CX then
            begin
              CX := IXV + 1;
              if (X1 > X0) and (IXV + 1 < X1) then Inc(IXV);
            end;
            if Y1 > Y0 then Inc(IYV, L88) else Dec(IYV);
            if not ((CX < X1) or (CX > X1)) and not ((CY < Y1) or (CY > Y1)) then Break;  { 84CFE0, 84CFEB }
          end;
        end;
      end;
    end;
    FPriority := SaveF14;
    FTestPriorityOption := SaveF28;
  end
  else
    Result := False;
end;

function TXCollisionInterface.Sub_0084D05C(AIndex: Integer; const P2, P3: TAffineVector): Boolean;
var
  R1, R2: TAffineVector;
begin
  Result := Sub_0084C63C(AIndex, P2, P3, False, R1, R2);
end;

procedure TXCollisionInterface.Sub_0084D080;
var
  X, Y, I, J, Row, Col, Angle, Index, Value: Integer;
  Scale, SW, SH, A: Single;
  P1, P2, P3, P4: TPoint;
  MinY, MaxY, MinX, MaxX, HalfW, HalfH: Integer;
  Cell: TXCell;
  Cells: TXWorldCells;
  V: TAffineVector;
  W: TXWorld;
begin
  if FIsStanding then
  begin
    W := TXWorld(FWorld);
    Cells := W.FCells;
    if tmoScale in FStandTransformMaskOptions then
      Scale := FStandScaleFactor
    else
      Scale := 1;
    if tmoRotate in FStandTransformMaskOptions then
      Angle := FStandRotate
    else
      Angle := 90;
    X := FStandX;
    Y := FStandY;
    HalfW := FMask.FWidth div 2;
    HalfH := FMask.FHeight div 2;
    SW := Sub_004A6A5C(HalfW * Scale);
    SH := Sub_004A6A5C(HalfH * Scale);
    A := Sub_004A64E4(Angle - 90);
    Sub_004A2188(V, -SW, 0, -SH);
    V := Sub_004A3C30(V, A);
    P1 := Point(Sub_004A6A5C(V[0]) + X, Sub_004A6A5C(V[2]) + Y);
    Sub_004A2188(V, SW, 0, -SH);
    V := Sub_004A3C30(V, A);
    P2 := Point(Sub_004A6A5C(V[0]) + X, Sub_004A6A5C(V[2]) + Y);
    Sub_004A2188(V, SW, 0, SH);
    V := Sub_004A3C30(V, A);
    P3 := Point(Sub_004A6A5C(V[0]) + X, Sub_004A6A5C(V[2]) + Y);
    Sub_004A2188(V, -SW, 0, SH);
    V := Sub_004A3C30(V, A);
    P4 := Point(Sub_004A6A5C(V[0]) + X, Sub_004A6A5C(V[2]) + Y);
    MinY := P1.Y;
    MaxY := P1.Y;
    if MinY > P2.Y then MinY := P2.Y;
    if MinY > P3.Y then MinY := P3.Y;
    if MinY > P4.Y then MinY := P4.Y;
    if MaxY < P2.Y then MaxY := P2.Y;
    if MaxY < P3.Y then MaxY := P3.Y;
    if MaxY < P4.Y then MaxY := P4.Y;
    MinX := P1.X;
    MaxX := P1.X;
    if MinX > P2.X then MinX := P2.X;
    if MinX > P3.X then MinX := P3.X;
    if MinX > P4.X then MinX := P4.X;
    if MaxX < P2.X then MaxX := P2.X;
    if MaxX < P3.X then MaxX := P3.X;
    if MaxX < P4.X then MaxX := P4.X;
    Dec(MinY, Sub_004A6A5C(Sqrt(FMask.FWidth)));
    Inc(MaxY, Sub_004A6A5C(Sqrt(FMask.FHeight)));
    Dec(MinX, Sub_004A6A5C(Sqrt(FMask.FWidth)));
    Inc(MaxX, Sub_004A6A5C(Sqrt(FMask.FHeight)));
    if MinY < 0 then MinY := 0;
    if MaxY > W.FHeight - 1 then MaxY := W.FHeight - 1;
    if MinX < 0 then MinX := 0;
    if MaxX > W.FWidth - 1 then MaxX := W.FWidth - 1;
    for I := MinY to MaxY do
      for J := MinX to MaxX do
      begin
        Sub_004A2188(V, I - Y, 0, J - X);
        V := Sub_004A3C30(V, -A);
        Row := Sub_004A6A5C(HalfH * Scale + V[0]);
        if FMask.FReflect then
          Col := Sub_004A6A5C(HalfW * Scale + -V[2])
        else
          Col := Sub_004A6A5C(HalfW * Scale + V[2]);
        if FMask.Sub_0084A130(Row, Col) or (FNullPriority > 0) then
        begin
          Cell := Cells[I][J];
          Index := Cell.Sub_0089DF38(Self);
          if Index >= 0 then
          begin
            Cell.Sub_0089DE54(Index);
            if W.FField0954 then
              W.Sub_007D97C8(I, J, Self, False);
          end;
        end;
        if Sub_004A6B30(Row, 0, FMask.FHeight) and Sub_004A6B30(Col, 0, FMask.FWidth) then
        begin
          Value := FNullPriority;
          if (Value > 0) and (Value = Cells[I][J].FTag) then
          begin
            if W.FField0954 then
              W.Sub_007D9694(I, J, 0);
            Cells[I][J].FTag := 0;
          end;
        end;
      end;
    W.Sub_007D7C30(MinY, MaxY, MinX, MaxX);
    FIsStanding := False;
  end;
end;

{ PORT: the blocks of 16x16 cells of the world cover only whole blocks: a cell of the last, partial block has none.
  The original (0x84D648) marks its block "changed" anyway, past the end of the arrays of blocks (in the original's heap
  unnoticed, in the port it overwrote other memory); the port marks only blocks that exist. }
procedure TXCollisionInterface.Sub_0084D648(X, Y: Integer);
var
  Row, Col, I, J, Angle, MinY, MaxY, MinX, MaxX, HalfW, HalfH, Value, BS: Integer;
  Scale, SW, SH, A: Single;
  P1, P2, P3, P4: TPoint;
  Cells: TXWorldCells;
  Mask: PXPathCellChangedArray;
  V: TAffineVector;
  W: TXWorld;
begin
  if coWrite in FOptions then
  begin
    W := TXWorld(FWorld);
    Cells := W.FCells;
    if tmoScale in FTransformMaskOptions then
      Scale := FScaleFactor
    else
      Scale := 1;
    if tmoRotate in FTransformMaskOptions then
      Angle := FRotate
    else
      Angle := 90;
    HalfW := FMask.FWidth div 2;
    HalfH := FMask.FHeight div 2;
    SW := Sub_004A6A5C(HalfW * Scale);
    SH := Sub_004A6A5C(HalfH * Scale);
    A := Sub_004A64E4(Angle - 90);
    Sub_004A2188(V, -SW, 0, -SH);
    V := Sub_004A3C30(V, A);
    P1 := Point(Sub_004A6A5C(V[0]) + X, Sub_004A6A5C(V[2]) + Y);
    Sub_004A2188(V, SW, 0, -SH);
    V := Sub_004A3C30(V, A);
    P2 := Point(Sub_004A6A5C(V[0]) + X, Sub_004A6A5C(V[2]) + Y);
    Sub_004A2188(V, SW, 0, SH);
    V := Sub_004A3C30(V, A);
    P3 := Point(Sub_004A6A5C(V[0]) + X, Sub_004A6A5C(V[2]) + Y);
    Sub_004A2188(V, -SW, 0, SH);
    V := Sub_004A3C30(V, A);
    P4 := Point(Sub_004A6A5C(V[0]) + X, Sub_004A6A5C(V[2]) + Y);
    MinY := P1.Y;
    MaxY := P1.Y;
    if MinY > P2.Y then MinY := P2.Y;
    if MinY > P3.Y then MinY := P3.Y;
    if MinY > P4.Y then MinY := P4.Y;
    if MaxY < P2.Y then MaxY := P2.Y;
    if MaxY < P3.Y then MaxY := P3.Y;
    if MaxY < P4.Y then MaxY := P4.Y;
    MinX := P1.X;
    MaxX := P1.X;
    if MinX > P2.X then MinX := P2.X;
    if MinX > P3.X then MinX := P3.X;
    if MinX > P4.X then MinX := P4.X;
    if MaxX < P2.X then MaxX := P2.X;
    if MaxX < P3.X then MaxX := P3.X;
    if MaxX < P4.X then MaxX := P4.X;
    Dec(MinY, Sub_004A6A5C(Sqrt(FMask.FWidth)));
    Inc(MaxY, Sub_004A6A5C(Sqrt(FMask.FHeight)));
    Dec(MinX, Sub_004A6A5C(Sqrt(FMask.FWidth)));
    Inc(MaxX, Sub_004A6A5C(Sqrt(FMask.FHeight)));
    if MinY < 0 then MinY := 0;
    if MaxY > W.FHeight - 1 then MaxY := W.FHeight - 1;
    if MinX < 0 then MinX := 0;
    if MaxX > W.FWidth - 1 then MaxX := W.FWidth - 1;
    Mask := W.Sub_007D94A4;
    for I := MinY to MaxY do
      for J := MinX to MaxX do
      begin
        Sub_004A2188(V, I - Y, 0, J - X);
        V := Sub_004A3C30(V, -A);
        Row := Sub_004A6A5C(HalfH * Scale + V[0]);
        if FMask.FReflect then
          Col := Sub_004A6A5C(HalfW * Scale + -V[2])
        else
          Col := Sub_004A6A5C(HalfW * Scale + V[2]);
        if FMask.Sub_0084A130(Row, Col) then
        begin
          if W.FField0954 then
            W.Sub_007D97C8(I, J, Self, True);
          Cells[I][J].Sub_0089DD90(Self);
          if Cells[I][J].FTag <> 1 then
          begin
            BS := W.FBlockSize;
            if W.PortBlockExists(I div BS, J div BS) then  { PORT: see TXWorld.PortBlockExists }
              Mask^[I div BS][J div BS].Changed := True;
          end;
        end
        else if Sub_004A6B30(Row, 0, FMask.FHeight) and Sub_004A6B30(Col, 0, FMask.FWidth) then
        begin
          Value := FNullPriority;
          if (Value > 0) and (Cells[I][J].FTag = 0) then
          begin
            if W.FField0954 then
              W.Sub_007D9694(I, J, Value);
            Cells[I][J].FTag := FNullPriority;
            BS := W.FBlockSize;
            if W.PortBlockExists(I div BS, J div BS) then  { PORT: see above }
              Mask^[I div BS][J div BS].Changed := True;
          end;
        end;
      end;
    FIsStanding := True;
  end;
end;

procedure TXCollisionInterface.SetWorld(Value: TObject);
begin
  FWorld := Value;
  if FPath = nil then
    Exit;
  FPath.FWorld := FWorld;
end;

procedure TXCollisionInterface.SetMask(Value: TXCollisionMask);
begin
  FMask := Value;
  if FMask <> nil then
    FMask.SetOnChange(Sub_0084A5A0);
end;

procedure ReadOption(Stream: TStream; var S: Byte; Bit: Integer);
var
  Value: Boolean;
begin
  Stream.Read(Value, 1);
  if Value then
    S := S or (1 shl Bit)
  else
    S := S and not (1 shl Bit);
end;

procedure TXCollisionInterface.Sub_0084DC1C(Stream: TStream);
var
  B: Byte;
begin
  if Stream <> nil then
  begin
    Stream.Read(FRotate, 4);
    Stream.Read(FScaleFactor, 4);
    Stream.Read(FPriority, 4);
    B := PByte(@FTransformMaskOptions)^;
    ReadOption(Stream, B, Ord(tmoScale));
    ReadOption(Stream, B, Ord(tmoRotate));
    ReadOption(Stream, B, Ord(tmoIntervalRotate));
    PByte(@FTransformMaskOptions)^ := B;
    B := PByte(@FLayerOptions)^;
    ReadOption(Stream, B, Ord(cloTerrain));
    ReadOption(Stream, B, Ord(cloWater));
    ReadOption(Stream, B, Ord(cloSky));
    PByte(@FLayerOptions)^ := B;
    B := PByte(@FOptions)^;
    ReadOption(Stream, B, Ord(coTest));
    ReadOption(Stream, B, Ord(coWrite));
    PByte(@FOptions)^ := B;
    Stream.Read(FTestTypeOption, 1);
    Stream.Read(FTestPriorityOption, 1);
    Stream.Read(FTestUnitOption, 1);
  end;
end;

procedure TXCollisionInterface.Sub_0084DE08(Stream: TStream);
var
  Value: Boolean;
begin
  if Stream <> nil then
  begin
    Stream.Write(FRotate, 4);
    Stream.Write(FScaleFactor, 4);
    Stream.Write(FPriority, 4);
    Value := tmoScale in FTransformMaskOptions; Stream.Write(Value, 1);
    Value := tmoRotate in FTransformMaskOptions; Stream.Write(Value, 1);
    Value := tmoIntervalRotate in FTransformMaskOptions; Stream.Write(Value, 1);
    Value := cloTerrain in FLayerOptions; Stream.Write(Value, 1);
    Value := cloWater in FLayerOptions; Stream.Write(Value, 1);
    Value := cloSky in FLayerOptions; Stream.Write(Value, 1);
    Value := coTest in FOptions; Stream.Write(Value, 1);
    Value := coWrite in FOptions; Stream.Write(Value, 1);
    Stream.Write(FTestTypeOption, 1);
    Stream.Write(FTestPriorityOption, 1);
    Stream.Write(FTestUnitOption, 1);
  end;
end;

function TXCollisionInterface.Sub_0084DF38: Boolean;
var
  M: TXCollisionMask;
begin
  M := FMask;
  if (M = nil) or (M.FMask = nil) or (FOptions = []) then
    Result := False
  else
    Result := True;
end;

{ ---------------------------------------------------------------------------------------------- TPathDataThread }

{ Status word of the game object of a collision interface (TXGameObject +$1A4; 100 = path request queued). }
function PathStatus(C: TXCollisionInterface): PInteger; inline;
begin
  Result := @TXGameObject(C.FGameObject).FField0843;  { TXGameObject +1A4 (named: FPC layouts differ from Delphi 7) }
end;

procedure TPathDataThread.Sub_0084DF64;
begin
  FDataList.Clean;
  if FCurrent <> nil then
    TXWorld(FCurrent.FCollision.FWorld).FField0585 := False;
end;

procedure TPathDataThread.Sub_0084DF84;
var
  Target: TXCollisionInterface;
  I: Integer;
  Data: TPathData;
begin
  Target := FRemoveTarget;
  if not Terminated and not Suspended then
    Suspend;
  for I := FDataList.Count - 1 downto 0 do
  begin
    Data := TPathData(FDataList.List^[I]);
    if Pointer(Target) = Pointer(Data.FCollision) then
    begin
      FDataList.Sub_0089DE54(I);
      Data.Free;
    end;
  end;
  if not Terminated and Suspended then
    Resume;
end;

function Sub_004A6E54Prio(V, A, B: Integer): TThreadPriority; inline;
begin
  Result := TThreadPriority(Byte(Sub_004A6E54(V, A, B)));
end;

procedure TPathDataThread.Sub_0084DFE8;
var
  P: TThreadPriority;
begin
  if FAdaptivePriority then
  begin
    P := Sub_004A6E54Prio(FDataList.Count div FDeltaPriority, Ord(FPriorityFloor), Ord(FPriorityCeiling));
    if Priority <> P then
      Priority := P;
  end
  else if Priority <> FFixedPriorityValue then
    Priority := FFixedPriorityValue;
end;

function TPathDataThread.Sub_0084E044(ACollision: TXCollisionInterface): Integer;
var
  I: Integer;
begin
  Result := -1;
  for I := FDataList.Count - 1 downto 0 do
    if Pointer(ACollision) = Pointer(TPathData(FDataList.List^[I]).FCollision) then
    begin
      Result := I;
      Break;
    end;
end;

procedure TPathDataThread.Sub_0084E074(ACollision: TXCollisionInterface);
begin
  if (FDataList.Count > 0) and (PathStatus(ACollision)^ = 100) then
  begin
    FRemoveTarget := ACollision;
    Synchronize(Sub_0084DF84);
  end;
end;

function TPathDataThread.Sub_0084E098: Integer;
begin
  Result := FDataList.Count;
end;

procedure TPathDataThread.Sub_0084E0A0(ACollision: TXCollisionInterface; const ATarget, AOrigin: TAffineVector;
  AFlag: Boolean; A, B, C: Integer; const AName: AnsiString; AUrgent: Boolean);
var
  Index: Integer;
  Data: TPathData;
begin
  if not Terminated and not FDisabled then
  begin
    if PathStatus(ACollision)^ = 100 then
      Index := Sub_0084E044(ACollision)
    else
      Index := -1;
    if Index = -1 then
      Data := TPathData.Create
    else
      Data := TPathData(FDataList.List^[Index]);
    Data.FCollision := ACollision;
    Data.FTarget := ATarget;
    Data.FOrigin := AOrigin;
    Data.FName := AName;
    Data.FFlag := AFlag;
    Data.FA := A;
    Data.FB := B;
    Data.FC := C;
    if Index = -1 then
      Index := FDataList.Sub_0089DD90(Data);
    if AUrgent and (Index > 0) then
    begin
      FDataList.List^[Index] := FDataList.List^[0];
      FDataList.List^[0] := Data;
    end;
    PathStatus(ACollision)^ := 100;
    Sub_0084DFE8;
  end;
end;

procedure TPathDataThread.Sub_0084E1D0;
begin
  if not Terminated then
  begin
    Terminate;
    if Suspended then
      Resume;
    WaitFor;
  end;
end;

procedure TPathDataThread.Sub_0084E1F8;
begin
  Synchronize(Sub_0084DF64);
end;

end.
