unit GB006FAEB4;
interface
type
TS = class(TObject)
  Pad0: array[0..$2A0-4-1] of Byte;
  F2A0: Int64;
  Pad1: array[0..$2C0-$2A8-1] of Byte;
  F2C0: Byte;
  function dep_007047AC: Boolean;
  procedure dep_007047DC(A: Boolean; V: Int64);
  procedure dep_00704E80;
end;
function dep_00703BE8: Boolean;
function dep_00703BFC: TS;
procedure dep_00703C04(A: Integer);
function sub_006FAEB4(A: Boolean; B: Byte): Boolean; stdcall;
implementation
function TS.dep_007047AC: Boolean; begin end;
procedure TS.dep_007047DC(A: Boolean; V: Int64); begin end;
procedure TS.dep_00704E80; begin end;
function dep_00703BE8: Boolean; begin end;
function dep_00703BFC: TS; begin end;
procedure dep_00703C04(A: Integer); begin end;
function sub_006FAEB4(A: Boolean; B: Byte): Boolean; stdcall;
begin
  if dep_00703BE8 then
  begin
    if dep_00703BFC = nil then
      dep_00703C04(0);
    if dep_00703BFC <> nil then
    begin
      if not dep_00703BFC.dep_007047AC then
        dep_00703BFC.dep_007047DC(A, dep_00703BFC.F2A0)
      else if A then
        dep_00703BFC.dep_00704E80;
      dep_00703BFC.F2C0 := B;
    end;
  end;
  Result := (dep_00703BFC <> nil) and dep_00703BFC.dep_007047AC;
end;
end.
