unit GB0075D050;
interface
type TD0089DD0C = class(TObject) constructor dep_0089DD0C; end; TD0089DD0CC = class of TD0089DD0C;
type
TV0075D050 = class;
TP0075D050 = class(TObject) constructor Create; end;
TV0075D050 = class(TP0075D050)
  F4: TD0089DD0C;
  Pad0: array[0..27] of Byte;
  F24: AnsiString;
  F28: AnsiString;
  constructor Create;
end;
var dep_0089D1DC: TD0089DD0CC;
var dep_008FA524: AnsiString;
var dep_008FA528: AnsiString;
implementation
constructor TD0089DD0C.dep_0089DD0C;
begin end;
constructor TP0075D050.Create;
begin end;
constructor TV0075D050.Create;
begin
  inherited Create;
  F4 := dep_0089D1DC.dep_0089DD0C;
  F24 := dep_008FA524;
  F28 := dep_008FA528;
end;
end.
