unit GB00764F38;
interface
type
TVec3 = record X, Y, Z: Single; end;
TVA = record AX, AY, AZ: Single; end;
TVB = record BX, BY, BZ: Single; end;
TPt = record X, Y: Integer; end;
TByteArr = array[0..100000] of Byte;
PByteArr = ^TByteArr;
TRows = array[0..100000] of PByteArr;
PRows = ^TRows;
TX = class(TObject)
  Pad0: array[0..$A0-$4-1] of Byte;
  FA0: Integer;
  FA4: Integer;
  FA8: PRows;
  FAC: TVec3;
  FB8: TVec3;
  procedure dep_00765B30(var P: TPt; S1, S2: Single);
  procedure dep_00765AF0(const V; var P: TPt);
  procedure dep_00764E34(Y, X, Y1, X1, Y2, X2: Integer);
  procedure sub_00764F38(S1, S2: Single);
end;
function dep_004A6AA0(X: Single): Integer;
implementation
procedure TX.dep_00765B30(var P: TPt; S1, S2: Single); begin end;
procedure TX.dep_00765AF0(const V; var P: TPt); begin end;
procedure TX.dep_00764E34(Y, X, Y1, X1, Y2, X2: Integer); begin end;
function dep_004A6AA0(X: Single): Integer; begin end;
procedure TX.sub_00764F38(S1, S2: Single);
var Pt, Q1, Q2: TPt; A: TVA; B: TVB;
begin
  with A do
  with B do
  begin
    AX := FAC.X;
    AY := FAC.Y;
    AZ := FAC.Z;
    AZ := -AZ;
    BX := FB8.X;
    BY := FB8.Y;
    BZ := FB8.Z;
    BZ := -BZ;
    if AX > BX then
    begin
      AX := AX + BX;
      BX := AX - BX;
      AX := AX - BX;
    end;
    if AZ > BZ then
    begin
      AZ := AZ + BZ;
      BZ := AZ - BZ;
      AZ := AZ - BZ;
    end;
    AX := dep_004A6AA0(AX);
    BX := dep_004A6AA0(BX);
    AZ := dep_004A6AA0(AZ);
    BZ := dep_004A6AA0(BZ);
    dep_00765B30(Pt, S1, S2);
    dep_00765AF0(AX, Q1);
    dep_00765AF0(BX, Q2);
  end;
  if (Pt.X >= 0) and (Pt.X < FA0) then
    if (Pt.Y >= 0) and (Pt.Y < FA4) then
      if (Pt.X >= Q1.X) and (Pt.X <= Q2.X) then
        if (Pt.Y >= Q1.Y) and (Pt.Y <= Q2.Y) then if FA8^[Pt.Y]^[Pt.X] = 0 then
            dep_00764E34(Pt.Y, Pt.X, Q1.Y, Q1.X, Q2.Y, Q2.X);
end;
end.
