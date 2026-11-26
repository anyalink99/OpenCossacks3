unit GB00733CA0;
interface
type
TS = class(TObject)
  procedure dep_005B4620(const Buf; Count: Integer);
  procedure dep_005B479C(I: Integer);
  procedure dep_005B47B0(const S: AnsiString);
end;
T18 = class(TObject)
  function dep_008660B8(I: Integer): Byte;
end;
T11C = class(TObject)
  Pad0: array[0..$18-4-1] of Byte;
  F18: T18;
  function dep_00864210(I: Integer): AnsiString;
end;
TX = class(TObject)
  Pad0: array[0..$118-4-1] of Byte;
  F118: TS;
  F11C: T11C;
  procedure sub_00733CA0(I: Integer; Check: Boolean);
end;
implementation
procedure TS.dep_005B4620(const Buf; Count: Integer); begin end;
procedure TS.dep_005B479C(I: Integer); begin end;
procedure TS.dep_005B47B0(const S: AnsiString); begin end;
function T18.dep_008660B8(I: Integer): Byte; begin Result := 0; end;
function T11C.dep_00864210(I: Integer): AnsiString; begin end;
procedure TX.sub_00733CA0(I: Integer; Check: Boolean);
var B: Byte;
begin
  if F118 <> nil then
    if not Check or Boolean((F11C.F18.dep_008660B8(I) and 2) <> 0) then
    begin
      B := 4;
      F118.dep_005B4620(B, 1);
      F118.dep_005B479C(I);
      F118.dep_005B47B0(F11C.dep_00864210(I));
    end;
end;
end.
