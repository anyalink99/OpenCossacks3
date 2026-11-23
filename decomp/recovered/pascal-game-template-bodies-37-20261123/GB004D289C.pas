unit GB004D289C;
interface
type
TV004D289C = class;
TV004D289C = class(TObject)
  Pad0: array[0..299] of Byte;
  F130: Integer;
  procedure dep_004D2938;
  procedure sub_004D289C(A: Integer);
end;
implementation
procedure TV004D289C.dep_004D2938;
begin end;
procedure TV004D289C.sub_004D289C(A: Integer);
begin
  if A = F130 then Exit;
  F130 := A;
  dep_004D2938;
end;
end.
