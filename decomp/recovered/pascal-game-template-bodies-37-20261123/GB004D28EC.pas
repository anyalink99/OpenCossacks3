unit GB004D28EC;
interface
type
TV004D28EC = class;
TV004D28EC = class(TObject)
  Pad0: array[0..306] of Byte;
  F137: Byte;
  procedure dep_004D2938;
  procedure sub_004D28EC(A: Byte);
end;
implementation
procedure TV004D28EC.dep_004D2938;
begin end;
procedure TV004D28EC.sub_004D28EC(A: Byte);
begin
  if A = F137 then Exit;
  F137 := A;
  dep_004D2938;
end;
end.
