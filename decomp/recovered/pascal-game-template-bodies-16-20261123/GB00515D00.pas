unit GB00515D00;
interface
type
TV00515D00 = class;
TV00515D00 = class(TObject)
  Pad0: array[0..35] of Byte;
  F28: Integer;
  procedure sub_00515D00(A: Integer);
end;
implementation
procedure TV00515D00.sub_00515D00(A: Integer);
begin
  if A = F28 then Exit;
  if A < 1 then begin
F28 := 1;
end else begin
F28 := A;
end;
end;
end.
