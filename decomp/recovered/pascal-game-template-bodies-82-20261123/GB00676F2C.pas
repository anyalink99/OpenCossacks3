unit GB00676F2C;
interface
type
TE = (e0, e1, e2, e3, e4, e5, e6, e7);
TO1 = class(TObject)
  Pad: array[0..$170-5] of Byte;
  F170: set of TE;
end;
TS = class(TObject)
  function dep_007061C8(A: Integer): TO1;
end;
function dep_00705944: TS;
procedure sub_00676F2C(A1: Integer; A2: Byte); stdcall;
implementation
function TS.dep_007061C8(A: Integer): TO1; begin Result := nil; end;
function dep_00705944: TS; begin Result := nil; end;
procedure sub_00676F2C(A1: Integer; A2: Byte); stdcall;
var O: TO1;
begin
  O := dep_00705944.dep_007061C8(A1);
  if O <> nil then
    if A2 = 1 then O.F170 := O.F170 + [e3]
    else O.F170 := O.F170 - [e3];
end;
end.
