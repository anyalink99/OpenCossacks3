unit GB007229AC;
interface
type
TVec3 = array[0..2] of Single;
PBytes = ^TBytes;
TBytes = array[0..65535] of Boolean;
PRows = ^TRows;
TRows = array[0..65535] of PBytes;
{$A1}
TOb = class(TObject)
  Pad0: array[0..$1C-$4-1] of Byte;
  F1C: Integer;
  F20: Integer;
  function dep_00755B88(A, B: Integer): Boolean;
end;
TX = class(TObject)
  Pad0: array[0..$20-$4-1] of Byte;
  F20: Integer;
  F24: Integer;
  Pad1: array[0..$B4-$28-1] of Byte;
  FB4: PRows;
  FB8: PRows;
  procedure sub_007229AC(CX, CY: Integer; Obj: TOb; Flag: Boolean; Ang: Single);
end;
{$A8}
function dep_004A2188(X, Y, Z: Single): TVec3;
procedure dep_004A3B9C(var V: TVec3; A: Single);
function dep_004A6A5C(A: Single): Integer;
function dep_004A6B30(V, Lo, Hi: Single): Boolean;
implementation
function TOb.dep_00755B88(A, B: Integer): Boolean; begin Result := False; end;
function dep_004A2188(X, Y, Z: Single): TVec3; begin end;
procedure dep_004A3B9C(var V: TVec3; A: Single); begin end;
function dep_004A6A5C(A: Single): Integer; begin Result := 0; end;
function dep_004A6B30(V, Lo, Hi: Single): Boolean; begin Result := False; end;
procedure TX.sub_007229AC(CX, CY: Integer; Obj: TOb; Flag: Boolean; Ang: Single);
var
  X, I, J: Integer;
  V: TVec3;
  Y: Integer;
begin
  for X := CX - Obj.F1C div 2 to CX + Obj.F1C div 2 do
    for Y := CY - Obj.F20 div 2 to CY + Obj.F20 div 2 do
    begin
      V := dep_004A2188(X - CX, 0, Y - CY);
      dep_004A3B9C(V, -Ang);
      I := dep_004A6A5C(CX + V[0]);
      J := dep_004A6A5C(CY + V[2]);
      if dep_004A6B30(I, 0, F20 - 1) and dep_004A6B30(J, 0, F24 - 1) then
        if not Obj.dep_00755B88(Y - CY + Obj.F20 div 2, X - CX + Obj.F1C div 2) then
        begin
          FB8^[I]^[J] := True;
          if Flag then
            FB4^[I]^[J] := True;
        end;
    end;
end;
end.
