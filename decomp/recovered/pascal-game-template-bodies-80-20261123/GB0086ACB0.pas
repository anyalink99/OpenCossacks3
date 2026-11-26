unit GB0086ACB0;
{$G+}
interface
uses GC0086ACB0;
type
TP0086ACB0 = class(TObject)
  constructor Create;
end;
TOSWBaseGuiTextControl = class(TP0086ACB0)
  Pad0: array[0..$19C-5] of Byte;
  F19C: TV4;
  F1AC: TV4;
  Pad1: array[0..$1C9-$1BC-1] of Byte;
  F1C9: Boolean;
  Pad2: array[0..$1CC-$1CA-1] of Byte;
  F1CC: TV4;
  F1DC: TV4;
  F1EC: TV4;
  F1FC: TV4;
  constructor Create;
end;
implementation
constructor TP0086ACB0.Create; begin end;
constructor TOSWBaseGuiTextControl.Create;
begin
  inherited Create;
  F19C := dep_008F590C;
  F1AC := dep_008F58CC;
  F1C9 := False;
  F1CC := dep_008F590C;
  F1DC := dep_008F590C;
  F1EC := dep_008F590C;
  F1FC := dep_008F590C;
end;
end.
