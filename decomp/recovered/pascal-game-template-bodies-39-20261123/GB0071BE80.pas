unit GB0071BE80;
interface
type TD0089DD0C = class(TObject) constructor dep_0089DD0C; end; TD0089DD0CC = class of TD0089DD0C;
type
TV0071BE80 = class;
TP0071BE80 = class(TObject) constructor Create; end;
TV0071BE80 = class(TP0071BE80)
  Pad0: array[0..7] of Byte;
  FC: AnsiString;
  F10: TD0089DD0C;
  F14: Boolean;
  Pad1: array[0..2] of Byte;
  F18: Single;
  F1C: Single;
  F20: TD0089DD0C;
  constructor Create;
end;
var dep_0072D374: TD0089DD0CC;
var dep_0071BBEC: TD0089DD0CC;
implementation
constructor TD0089DD0C.dep_0089DD0C;
begin end;
constructor TP0071BE80.Create;
begin end;
constructor TV0071BE80.Create;
begin
  inherited Create;
  FC := '';
  F10 := dep_0072D374.dep_0089DD0C;
  F14 := True;
  F18 := 0;
  F1C := 0;
  F20 := dep_0071BBEC.dep_0089DD0C;
end;
end.
