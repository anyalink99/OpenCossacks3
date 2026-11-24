unit GB0057A24C;
interface
type TMP0057A24C_220 = procedure(P0: TObject) of object;
type
TV0057A24C = class;
TV0057A24C = class(TObject)
  Pad0: array[0..539] of Byte;
  F220: TMP0057A24C_220;
  F228: Byte;
  procedure dep_0048D880;
  procedure sub_0057A24C;
end;
implementation
procedure TV0057A24C.dep_0048D880;
begin end;
procedure TV0057A24C.sub_0057A24C;
begin
  dep_0048D880;
  F228 := 0;
  if not Assigned(F220) then Exit;
  F220(Self);
end;
end.
