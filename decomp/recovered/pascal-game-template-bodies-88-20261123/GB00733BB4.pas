unit GB00733BB4;
interface
type
TS8 = set of 0..7;
T18 = class(TObject)
  function dep_008660B8(A: Integer): TS8;
end;
T11C = class(TObject)
  Pad0: array[0..$18-5] of Byte;
  F18: T18;
  function dep_008642F8(A: Integer): Integer;
end;
T118 = class(TObject)
  procedure dep_005B4620(var L: Byte; C: Integer);
  procedure dep_005B479C(A: Integer);
  procedure dep_005B4774(A: Integer);
end;
TX = class(TObject)
  Pad0: array[0..$118-5] of Byte;
  F118: T118;
  F11C: T11C;
  procedure sub_00733BB4(A: Integer; B: Boolean);
end;
implementation
function T18.dep_008660B8(A: Integer): TS8; begin Result := []; end;
function T11C.dep_008642F8(A: Integer): Integer; begin Result := 0; end;
procedure T118.dep_005B4620(var L: Byte; C: Integer); begin end;
procedure T118.dep_005B479C(A: Integer); begin end;
procedure T118.dep_005B4774(A: Integer); begin end;
procedure TX.sub_00733BB4(A: Integer; B: Boolean);
var L: Byte;
begin
  if (F118 <> nil) and (not B or ((1 in F11C.F18.dep_008660B8(A)) <> False)) then begin
    L := 2;
    F118.dep_005B4620(L, 1);
    F118.dep_005B479C(A);
    F118.dep_005B4774(F11C.dep_008642F8(A));
  end;
end;
end.
