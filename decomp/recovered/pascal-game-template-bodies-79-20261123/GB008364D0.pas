unit GB008364D0;
interface
type
T28 = class(TObject)
  Pad0: array[0..$14-$4-1] of Byte;
  F14: Single;
end;
T8 = class(TObject)
  function dep_00834E0C(A: Integer): T28;
end;
TC = class(TObject)
  procedure dep_00516B70(A, B: Boolean; V: Single);
end;
{$A1}
TX = class(TObject)
  Pad0: array[0..$8-$4-1] of Byte;
  F8: T8;
  FC: TC;
  F10: Boolean;
  Pad1: array[0..$20-$11-1] of Byte;
  F20: Double;
  F28: T28;
  Pad2: array[0..$3A-$2C-1] of Byte;
  F3A: Boolean;
  Pad3: array[0..$3C-$3B-1] of Byte;
  F3C: Single;
  function dep_00835ED0: Integer;
  procedure dep_00835F28(N: Integer);
  procedure dep_00835DCC;
  procedure sub_008364D0(A, B: Boolean; V: Single);
end;
{$A8}
implementation
function T8.dep_00834E0C(A: Integer): T28; begin Result := nil; end;
procedure TC.dep_00516B70(A, B: Boolean; V: Single); begin end;
function TX.dep_00835ED0: Integer; begin Result := 0; end;
procedure TX.dep_00835F28(N: Integer); begin end;
procedure TX.dep_00835DCC; begin end;
procedure TX.sub_008364D0(A, B: Boolean; V: Single);
begin
  if A <> F10 then
  begin
    F20 := -1;
    F3C := 0;
    F3A := False;
    F10 := A;
    if V <= 0 then
    begin
      V := 0;
      B := False;
    end;
    if F10 then
    begin
      if F28 = nil then F28 := F8.dep_00834E0C(0);
      if (F28 <> nil) and (F28.F14 > 0) then F20 := F28.F14;
      F3A := B;
      F3C := V;
    end;
    if FC <> nil then
      if not F10 or (F20 <= 0) then FC.dep_00516B70(F10, B, V);
    if not F10 then
    begin
      dep_00835F28(dep_00835ED0 + 1);
      if F28 = nil then F28 := F8.dep_00834E0C(0);
    end;
    dep_00835DCC;
  end;
end;
end.
