unit GB00771524;
interface
type
TV00771524 = class;
TP00771524 = class(TObject) constructor Create(P0: Integer); end;
TV00771524 = class(TP00771524)
  Pad0: array[0..10] of Byte;
  FF: Byte;
  Pad1: array[0..47] of Byte;
  F40: Integer;
  procedure dep_0042E0D4(P0: Byte);
  constructor Create(A: Integer);
end;
implementation
procedure TV00771524.dep_0042E0D4(P0: Byte);
begin end;
constructor TP00771524.Create(P0: Integer);
begin end;
constructor TV00771524.Create(A: Integer);
begin
  F40 := A;
  FF := 0;
  inherited Create(0);
  dep_0042E0D4(4);
end;
end.
