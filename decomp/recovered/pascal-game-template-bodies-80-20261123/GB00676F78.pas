unit GB00676F78;
interface
type
TE = (e0, e1, e2, e3, e4, e5, e6, e7);
TS = set of TE;
TO1 = class(TObject)
  Pad0: array[0..$170-4-1] of Byte;
  F170: TS;
end;
TO2 = class(TObject)
  function dep_007061C8(A: Integer): TO1;
end;
function dep_00705944: TO2;
procedure sub_00676F78(A, B, C: Integer; S1, S2, S3: Byte; S4: Integer);
implementation
function TO2.dep_007061C8(A: Integer): TO1; begin end;
function dep_00705944: TO2; begin end;
procedure sub_00676F78(A, B, C: Integer; S1, S2, S3: Byte; S4: Integer);
var O: TO1;
begin
  O := dep_00705944.dep_007061C8(S4);
  if O <> nil then
  begin
    if S3 = 1 then O.F170 := O.F170 + [e0] else O.F170 := O.F170 - [e0];
    if S2 = 1 then O.F170 := O.F170 + [e1] else O.F170 := O.F170 - [e1];
    if S1 = 1 then O.F170 := O.F170 + [e2] else O.F170 := O.F170 - [e2];
  end;
end;
end.
