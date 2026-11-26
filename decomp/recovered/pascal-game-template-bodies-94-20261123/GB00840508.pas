unit GB00840508;
{$G+}
interface
uses GC00840508;
type
TP = class(TObject)
  constructor Create;
end;
TX = class(TP)
  Pad: array[0..$18-5] of Byte;
  F18: TVec3;
  constructor Create;
end;
implementation
constructor TP.Create; begin end;
constructor TX.Create;
begin
  inherited Create;
  F18 := dep_008F4A74;
end;
end.
