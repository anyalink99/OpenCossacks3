unit GB006EBC44;
interface
type
TA = class(TObject)
  Pad0: array[0..$18-5] of Byte;
  F18: Boolean;
end;
TD0089DD0C = class(TA) constructor dep_0089DD0C; end;
TD0089DD0CC = class of TD0089DD0C;
TP = class(TObject)
  constructor Create(AOwner: TObject);
end;
TX = class(TP)
  Pad0: array[0..$48-5] of Byte;
  F48: TA;
  constructor Create(AOwner: TObject);
end;
var
  dep_0089D1DC: TD0089DD0CC;
implementation
constructor TD0089DD0C.dep_0089DD0C; begin end;
constructor TP.Create(AOwner: TObject); begin end;
constructor TX.Create(AOwner: TObject);
begin
  inherited Create(AOwner);
  F48 := dep_0089D1DC.dep_0089DD0C;
  F48.F18 := False;
end;
end.
