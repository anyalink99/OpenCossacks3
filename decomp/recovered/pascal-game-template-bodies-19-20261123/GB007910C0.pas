unit GB007910C0;
interface
type
TV007910C0 = class;
TP007910C0 = class(TObject) constructor Create(P0: Integer); end;
TV007910C0 = class(TP007910C0)
  Pad0: array[0..10] of Byte;
  FF: Byte;
  Pad1: array[0..47] of Byte;
  F40: Integer;
  procedure dep_0042E0D4(P0: Byte);
  constructor Create(A: Integer);
end;
implementation
procedure TV007910C0.dep_0042E0D4(P0: Byte);
begin end;
constructor TP007910C0.Create(P0: Integer);
begin end;
constructor TV007910C0.Create(A: Integer);
begin
  F40 := A;
  FF := 0;
  inherited Create(0);
  dep_0042E0D4(4);
end;
end.
