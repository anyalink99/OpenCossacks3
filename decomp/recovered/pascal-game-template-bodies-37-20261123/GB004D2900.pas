unit GB004D2900;
interface
type
TV004D2900 = class;
TV004D2900 = class(TObject)
  Pad0: array[0..307] of Byte;
  F138: Byte;
  procedure dep_004D2938;
  procedure sub_004D2900(A: Byte);
end;
implementation
procedure TV004D2900.dep_004D2938;
begin end;
procedure TV004D2900.sub_004D2900(A: Byte);
begin
  if A = F138 then Exit;
  F138 := A;
  dep_004D2938;
end;
end.
