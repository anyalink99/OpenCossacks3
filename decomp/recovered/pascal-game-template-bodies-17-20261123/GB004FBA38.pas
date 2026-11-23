unit GB004FBA38;
interface
type
TV004FBA38 = class;
TV004FBA38 = class(TObject)
  Pad0: array[0..99] of Byte;
  F68: Integer;
  F6C: Integer;
  Pad1: array[0..3] of Byte;
  F74: Integer;
  procedure dep_004FBA60(P0: Integer);
  procedure sub_004FBA38(A: Integer);
end;
implementation
procedure TV004FBA38.dep_004FBA60(P0: Integer);
begin end;
procedure TV004FBA38.sub_004FBA38(A: Integer);
begin
  if A = F68 then Exit;
  F68 := A;
  if F68 > F6C then begin
dep_004FBA60((F68 + 16));
end;
  F74 := F68;
end;
end.
