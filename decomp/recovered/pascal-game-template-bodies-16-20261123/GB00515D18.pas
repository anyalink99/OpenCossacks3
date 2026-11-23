unit GB00515D18;
interface
type
TV00515D18 = class;
TV00515D18 = class(TObject)
  Pad0: array[0..39] of Byte;
  F2C: Integer;
  procedure sub_00515D18(A: Integer);
end;
implementation
procedure TV00515D18.sub_00515D18(A: Integer);
begin
  if A = F2C then Exit;
  if A < 11025 then begin
F2C := 11025;
end else begin
F2C := A;
end;
end;
end.
