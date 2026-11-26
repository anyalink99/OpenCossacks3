//@TS.sub_00868768
unit GB00868768;
interface
type
TE = (e0, e1, e2, e3, e4, e5, e6, e7);
TES = set of TE;
TS = class(TObject)
  Pad: array[0..$D4-5] of Byte;
  FD4: TES;
  procedure sub_00868768(B: TE);
end;
implementation
procedure TS.sub_00868768(B: TE);
begin
  if B in [e0..e1] then
    FD4 := FD4 - [e0, e1] + [B];
end;
end.
