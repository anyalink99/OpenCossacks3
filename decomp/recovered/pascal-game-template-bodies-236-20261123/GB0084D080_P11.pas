//sym TXStamp.Remove
//extra GC0084D648_P11.pas
unit GB0084D080_P11;
{ _Unit332: TXStamp.Remove takes an applied stamp off the world grid again: with the
  position, scale and angle it was applied with, it walks the covered cells, removes the
  stamp from every cell it was added to and clears the stamp value it set, then lets the
  world update the region. }
interface
uses Types, GC0084D648_P11;
type
  TAffineVector = array[0..2] of Single;
  TXStampImage = class(TObject)
  public
    F4: array[$4..$7] of Byte;
    FWidth: Integer;
    FHeight: Integer;
    FFlipped: Boolean;
    function dep_0084A130(Row, Col: Integer): Boolean;      { image covers the pixel }
  end;
  TXStamp = class(TObject)
  public
    FWorld: TXWorld;
    FImage: TXStampImage;
    FC: array[$C..$17] of Byte;
    FValue: Integer;
    FAngle: Integer;
    FScale: Single;
    FOptions: set of 0..7;
    F25: Byte;
    FFlags: set of 0..7;
    F27: array[$27..$29] of Byte;
    FApplied: Boolean;
    F2B: array[$2B..$37] of Byte;
    FAppliedX: Integer;
    FAppliedY: Integer;
    FAppliedScale: Single;
    FAppliedAngle: Integer;
    FAppliedOptions: set of 0..7;
    procedure Remove;
  end;
function dep_004A6A5C(X: Single): Integer;                                    { Round }
function dep_004A64E4(X: Single): Single;                                     { DegToRad }
function dep_004A6B30(X, Lo, Hi: Single): Boolean;                            { in range }
procedure dep_004A2188(var V: TAffineVector; X, Y, Z: Single);                { SetVector }
function dep_004A3C30(const V: TAffineVector; Alpha: Single): TAffineVector;  { VectorRotateAroundY }
function dep_00407E5C(AX, AY: Integer): TPoint;                               { Types.Point }
implementation
function TXStampImage.dep_0084A130(Row, Col: Integer): Boolean; begin Result := False; end;
function dep_004A6A5C(X: Single): Integer; begin Result := 0; end;
function dep_004A64E4(X: Single): Single; begin Result := 0; end;
function dep_004A6B30(X, Lo, Hi: Single): Boolean; begin Result := False; end;
procedure dep_004A2188(var V: TAffineVector; X, Y, Z: Single); begin end;
function dep_004A3C30(const V: TAffineVector; Alpha: Single): TAffineVector; begin end;
function dep_00407E5C(AX, AY: Integer): TPoint; begin end;
procedure TXStamp.Remove;
var
  X, Y: Integer;
  I: Integer;
  Row: Integer;
  Scale: Single;
  P1, P2, P3, P4: TPoint;
  MinY, MaxY, MinX, MaxX: Integer;
  HalfW, HalfH: Integer;
  SW, SH: Single;
  A: Single;
  Cell: TXCell;
  Cells: TXWorldCells;
  J: Integer;
  V: TAffineVector;
  Col, Angle, Index, Value: Integer;
begin
  if FApplied then
  begin
    Cells := FWorld.FCells;
    if 0 in FAppliedOptions then
      Scale := FAppliedScale
    else
      Scale := 1;
    if 1 in FAppliedOptions then
      Angle := FAppliedAngle
    else
      Angle := 90;
    X := FAppliedX;
    Y := FAppliedY;
    HalfW := FImage.FWidth div 2;
    HalfH := FImage.FHeight div 2;
    SW := dep_004A6A5C(HalfW * Scale);
    SH := dep_004A6A5C(HalfH * Scale);
    A := dep_004A64E4(Angle - 90);
    dep_004A2188(V, -SW, 0, -SH);
    V := dep_004A3C30(V, A);
    P1 := dep_00407E5C(dep_004A6A5C(V[0]) + X, dep_004A6A5C(V[2]) + Y);
    dep_004A2188(V, SW, 0, -SH);
    V := dep_004A3C30(V, A);
    P2 := dep_00407E5C(dep_004A6A5C(V[0]) + X, dep_004A6A5C(V[2]) + Y);
    dep_004A2188(V, SW, 0, SH);
    V := dep_004A3C30(V, A);
    P3 := dep_00407E5C(dep_004A6A5C(V[0]) + X, dep_004A6A5C(V[2]) + Y);
    dep_004A2188(V, -SW, 0, SH);
    V := dep_004A3C30(V, A);
    P4 := dep_00407E5C(dep_004A6A5C(V[0]) + X, dep_004A6A5C(V[2]) + Y);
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
    Dec(MinY, dep_004A6A5C(Sqrt(FImage.FWidth)));
    Inc(MaxY, dep_004A6A5C(Sqrt(FImage.FHeight)));
    Dec(MinX, dep_004A6A5C(Sqrt(FImage.FWidth)));
    Inc(MaxX, dep_004A6A5C(Sqrt(FImage.FHeight)));
    if MinY < 0 then MinY := 0;
    if MaxY > FWorld.FSizeY - 1 then MaxY := FWorld.FSizeY - 1;
    if MinX < 0 then MinX := 0;
    if MaxX > FWorld.FSizeX - 1 then MaxX := FWorld.FSizeX - 1;
    for I := MinY to MaxY do
      for J := MinX to MaxX do
      begin
        dep_004A2188(V, I - Y, 0, J - X);
        V := dep_004A3C30(V, -A);
        Row := dep_004A6A5C(HalfH * Scale + V[0]);
        if FImage.FFlipped then
          Col := dep_004A6A5C(HalfW * Scale + -V[2])
        else
          Col := dep_004A6A5C(HalfW * Scale + V[2]);
        if FImage.dep_0084A130(Row, Col) or (FValue > 0) then
        begin
          Cell := Cells[I][J];
          Index := Cell.dep_0089DF38(Self);
          if Index >= 0 then
          begin
            Cell.dep_0089DE54(Index);
            if FWorld.FTrackChanges then
              FWorld.dep_007D97C8(I, J, Self, False);
          end;
        end;
        if dep_004A6B30(Row, 0, FImage.FHeight) and dep_004A6B30(Col, 0, FImage.FWidth) then
        begin
          Value := FValue;
          if (Value > 0) and (Value = Cells[I][J].FValue) then
          begin
            if FWorld.FTrackChanges then
              FWorld.dep_007D9694(I, J, 0);
            Cells[I][J].FValue := 0;
          end;
        end;
      end;
    FWorld.dep_007D7C30(MinY, MaxY, MinX, MaxX);
    FApplied := False;
  end;
end;
end.
