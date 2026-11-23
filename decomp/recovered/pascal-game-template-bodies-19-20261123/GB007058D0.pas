unit GB007058D0;
interface
type
TV007058D0 = class;
TP007058D0 = class(TObject) constructor Create(P0: Integer); end;
TV007058D0 = class(TP007058D0)
  Pad0: array[0..10] of Byte;
  FF: Byte;
  Pad1: array[0..47] of Byte;
  F40: Integer;
  constructor Create(A: Integer);
end;
implementation
constructor TP007058D0.Create(P0: Integer);
begin end;
constructor TV007058D0.Create(A: Integer);
begin
  F40 := A;
  FF := 1;
  inherited Create(0);
end;
end.
