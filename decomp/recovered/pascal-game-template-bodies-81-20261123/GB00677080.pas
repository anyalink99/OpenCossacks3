unit GB00677080;
interface
type
TS = set of 0..7;
TQ = class(TObject)
  Pad0: array[0..$171-5] of Byte;
  F171: TS;
end;
TG = class(TObject)
  function dep_007061C8(A: Integer): TQ;
end;
function dep_00705944: TG;
procedure sub_00677080(A: Integer; B1, B2, B3: Boolean); stdcall;
implementation
function TG.dep_007061C8(A: Integer): TQ; begin Result := nil; end;
function dep_00705944: TG; begin Result := nil; end;
procedure sub_00677080(A: Integer; B1, B2, B3: Boolean); stdcall;
var O: TQ;
begin
  O := dep_00705944.dep_007061C8(A);
  if O <> nil then begin
    O.F171 := [];
    if B1 then O.F171 := O.F171 + [0];
    if B2 then O.F171 := O.F171 + [1];
    if B3 then O.F171 := O.F171 + [2];
  end;
end;
end.
