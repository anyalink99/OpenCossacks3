unit GB0057A220;
interface
type TMP0057A220_218 = procedure(P0: TObject) of object;
type
TV0057A220 = class;
TV0057A220 = class(TObject)
  Pad0: array[0..531] of Byte;
  F218: TMP0057A220_218;
  Pad1: array[0..7] of Byte;
  F228: Byte;
  procedure dep_0048D868;
  procedure sub_0057A220;
end;
implementation
procedure TV0057A220.dep_0048D868;
begin end;
procedure TV0057A220.sub_0057A220;
begin
  dep_0048D868;
  F228 := 1;
  if not Assigned(F218) then Exit;
  F218(Self);
end;
end.
