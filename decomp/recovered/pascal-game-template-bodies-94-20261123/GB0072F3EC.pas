unit GB0072F3EC;
interface
type
TCol = class(TObject)
  function dep_00425DDC: Integer;
end;
TP = class(TObject)
  constructor Create(Collection: TCol);
end;
TX = class(TP)
  Pad0: array[0..$C-5] of Byte;
  FC: AnsiString;
  F10, F14, F18, F1C, F20, F24, F28: Single;
  F2C: Integer;
  F30: Single;
  F34, F38, F3C: Integer;
  constructor Create(Collection: TCol);
end;
function dep_0040C758(V: Integer): AnsiString;
implementation
function TCol.dep_00425DDC: Integer; begin Result := 0; end;
function dep_0040C758(V: Integer): AnsiString; begin end;
constructor TP.Create(Collection: TCol); begin end;
constructor TX.Create(Collection: TCol);
begin
  inherited Create(Collection);
  FC := 'Local' + dep_0040C758(Collection.dep_00425DDC - 1);
  F10 := 0.0008;
  F14 := 20;
  F18 := 1;
  F1C := 0.3;
  F20 := 0.7;
  F24 := 16;
  F28 := 0.008;
  F2C := 4;
  F30 := 1;
  F34 := 0;
  F38 := 0;
  F3C := 0;
end;
end.
