unit GB004FBA70;
interface
type
TV004FBA70 = class;
TV004FBA70 = class(TObject)
  Pad0: array[0..107] of Byte;
  F70: Integer;
  procedure dep_004FBA80;
  procedure sub_004FBA70(A: Integer);
end;
implementation
procedure TV004FBA70.dep_004FBA80;
begin end;
procedure TV004FBA70.sub_004FBA70(A: Integer);
begin
  if A = F70 then Exit;
  F70 := A;
  dep_004FBA80;
end;
end.
