unit GB004F8444;
{$G+}
interface
uses GC004F8444;
type
TP = class(TObject)
  Pad0: array[0..$20-5] of Byte;
  constructor Create;
end;
TX = class(TP)
  F20: TM;
  constructor Create;
end;
implementation
constructor TP.Create; begin end;
constructor TX.Create;
begin
  inherited Create;
  F20 := dep_008F4B44;
end;
end.
