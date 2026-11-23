unit GB004D2834;
interface
type
TV004D2834 = class;
TV004D2834 = class(TObject)
  Pad0: array[0..284] of Byte;
  F121: Byte;
  procedure dep_004D2938;
  procedure sub_004D2834(A: Byte);
end;
implementation
procedure TV004D2834.dep_004D2938;
begin end;
procedure TV004D2834.sub_004D2834(A: Byte);
begin
  if A = F121 then Exit;
  F121 := A;
  dep_004D2938;
end;
end.
