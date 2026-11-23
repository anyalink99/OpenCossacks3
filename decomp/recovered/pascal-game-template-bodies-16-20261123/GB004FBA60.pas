unit GB004FBA60;
interface
type
TV004FBA60 = class;
TV004FBA60 = class(TObject)
  Pad0: array[0..103] of Byte;
  F6C: Integer;
  procedure dep_004FBA80;
  procedure sub_004FBA60(A: Integer);
end;
implementation
procedure TV004FBA60.dep_004FBA80;
begin end;
procedure TV004FBA60.sub_004FBA60(A: Integer);
begin
  if A = F6C then Exit;
  F6C := A;
  dep_004FBA80;
end;
end.
