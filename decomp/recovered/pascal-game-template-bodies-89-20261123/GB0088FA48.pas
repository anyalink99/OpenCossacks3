//@TS.sub_0088FA48
unit GB0088FA48;
interface
type
TSet = set of 0..7;
TS = class(TObject)
  Pad: array[0..$108-5] of Byte;
  F108: TSet;
  procedure sub_0088FA48(E: Byte);
end;
implementation
procedure TS.sub_0088FA48(E: Byte);
begin
  if not (E in F108) then Include(F108, E);
end;
end.
