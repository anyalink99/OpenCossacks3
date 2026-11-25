unit GB007227EC;
interface
type
TVec3 = record X, Y, Z: Single; end;
TBoolArr = array[0..100000] of Boolean;
PBoolArr = ^TBoolArr;
TRowArr = array[0..100000] of PBoolArr;
PRowArr = ^TRowArr;
TObj = class(TObject)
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
  FB4: PRowArr;
  FB8: PRowArr;
  function sub_007227EC(X, Y: Integer; Obj: TObj; Flag: Boolean; Ang: Single): Boolean;
end;
function dep_004A2188(X, Y, Z: Single): TVec3;
procedure dep_004A3B9C(var V: TVec3; A: Single);
function dep_004A6A5C(S: Single): Integer;
function dep_004A6B30(V, Lo, Hi: Single): Boolean;
implementation
function TObj.dep_00755B88(A, B: Integer): Boolean; begin end;
function dep_004A2188(X, Y, Z: Single): TVec3; begin end;
procedure dep_004A3B9C(var V: TVec3; A: Single); begin end;
function dep_004A6A5C(S: Single): Integer; begin end;
function dep_004A6B30(V, Lo, Hi: Single): Boolean; begin end;
function TX.sub_007227EC(X, Y: Integer; Obj: TObj; Flag: Boolean; Ang: Single): Boolean;
var
  I, A, B, J: Integer;
  V: TVec3;
begin
  Result := True;
  if Obj <> nil then
    for I := X - Obj.F1C div 2 to X + Obj.F1C div 2 do
      for J := Y - Obj.F20 div 2 to Y + Obj.F20 div 2 do
      begin
        V := dep_004A2188(I - X, 0, J - Y);
        dep_004A3B9C(V, -Ang);
        A := dep_004A6A5C(X + V.X);
        B := dep_004A6A5C(Y + V.Z);
        if dep_004A6B30(A, 0, F20 - 1) and dep_004A6B30(B, 0, F24 - 1) then
          if not Obj.dep_00755B88(J - Y + Obj.F20 div 2, I - X + Obj.F1C div 2) then
            if Flag then
            begin
              if FB8^[A]^[B] then
              begin
                Result := False;
                Exit;
              end;
            end
            else if FB4^[A]^[B] then
            begin
              Result := False;
              Exit;
            end;
      end;
end;
end.
