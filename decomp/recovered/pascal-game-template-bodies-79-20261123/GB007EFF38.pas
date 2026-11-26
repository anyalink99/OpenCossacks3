unit GB007EFF38;
interface
type
TD0089DD0C = class(TObject)
  Pad0: array[0..19] of Byte;
  F18: Boolean;
  constructor dep_0089DD0C;
end;
TD0089DD0CC = class of TD0089DD0C;
TP007EFF38 = class(TObject)
  constructor Create(AOwner: TObject);
end;
TV007EFF38 = class(TP007EFF38)
  Pad0: array[0..43] of Byte;
  F30: TD0089DD0C;
  F34: Integer;
  F38: Integer;
  F3C: AnsiString;
  F40: Integer;
  F44: TD0089DD0C;
  F48: Double;
  F50: Double;
  F58: Double;
  F60: Double;
  F68: Boolean;
  F6C: Integer;
  F70: Boolean;
  procedure dep_0089072C;
  constructor Create(AOwner: TObject);
end;
var
  dep_0089D1DC: TD0089DD0CC;
implementation
constructor TD0089DD0C.dep_0089DD0C; begin end;
constructor TP007EFF38.Create(AOwner: TObject); begin end;
procedure TV007EFF38.dep_0089072C; begin end;
constructor TV007EFF38.Create(AOwner: TObject);
begin
  inherited Create(AOwner);
  F30 := dep_0089D1DC.dep_0089DD0C;
  F30.F18 := False;
  dep_0089072C;
  F34 := 0;
  F38 := 0;
  F3C := '';
  F40 := 0;
  F48 := 0;
  F50 := 0;
  F58 := 0;
  F60 := 0;
  F68 := False;
  F44 := dep_0089D1DC.dep_0089DD0C;
  F44.F18 := False;
  F6C := -2;
  F70 := False;
end;
end.
