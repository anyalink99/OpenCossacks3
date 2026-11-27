unit GB0061DB88;
{$G+}
interface
uses GC0061DB88;
type
TP = class(TObject)
  constructor Create(AOwner: TObject);
end;
TX = class(TP)
  Pad: array[4..$B] of Byte;
  FC: Single;
  F10: TVec3;
  F1C: TVec3;
  F28: Single;
  F2C: Single;
  constructor Create(AOwner: TObject);
end;
implementation
constructor TP.Create(AOwner: TObject); begin end;
constructor TX.Create(AOwner: TObject);
begin
  F10 := dep_008F4A80;
  F1C := dep_008F4A74;
  F28 := Pi;
  F2C := Pi;
  FC := 0.005;
  inherited Create(AOwner);
end;
end.
