unit GB007B1D38;
interface
type
TV007B1D38 = class;
TV007B1D38 = class(TObject)
  Pad0: array[0..175] of Byte;
  FB4: Integer;
  Pad1: array[0..207] of Byte;
  F188: Integer;
  F18C: Integer;
  procedure sub_007B1D38(A: Integer);
end;
implementation
procedure TV007B1D38.sub_007B1D38(A: Integer);
begin
  if A = FB4 then Exit;
  F188 := 0;
  F18C := 0;
  FB4 := A;
end;
end.
