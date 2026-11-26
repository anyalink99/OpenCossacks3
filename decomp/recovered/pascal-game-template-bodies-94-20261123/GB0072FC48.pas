unit GB0072FC48;
interface
type
TK = class(TObject)
  function dep_00425DDC: Integer;
end;
TD0072FB90 = class(TObject)
  constructor dep_0072FB90;
end;
TD0072FB90C = class of TD0072FB90;
TP = class(TObject)
  constructor Create(Collection: TK);
end;
TX = class(TP)
  Pad0: array[0..$C-5] of Byte;
  FC: AnsiString;
  F10: Integer;
  F14: Integer;
  F18: TD0072FB90;
  constructor Create(Collection: TK);
end;
function dep_0040C758(V: Integer): AnsiString;
var
  dep_0072E3EC: TD0072FB90C;
implementation
function TK.dep_00425DDC: Integer; begin Result := 0; end;
constructor TD0072FB90.dep_0072FB90; begin end;
constructor TP.Create(Collection: TK); begin end;
function dep_0040C758(V: Integer): AnsiString; begin end;
constructor TX.Create(Collection: TK);
begin
  inherited Create(Collection);
  FC := 'HeightZone' + dep_0040C758(Collection.dep_00425DDC - 1);
  F10 := 0;
  F14 := 0;
  F18 := dep_0072E3EC.dep_0072FB90;
end;
end.
