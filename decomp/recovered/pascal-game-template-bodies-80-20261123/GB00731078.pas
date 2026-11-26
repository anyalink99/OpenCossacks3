//731078 158 XMapCover.TXClimaticZoneItem.Create TV00731078.Create
//binds {"GB00731078.TP00731078.Create": 4348400}
unit GB00731078;
interface
type
TD0072FE14 = class(TObject) constructor dep_0072FE14; end; TD0072FE14C = class of TD0072FE14;
TD00730054 = class(TObject) constructor dep_00730054; end; TD00730054C = class of TD00730054;
TD007308E0 = class(TObject) constructor dep_007308E0; end; TD007308E0C = class of TD007308E0;
TD00730D04 = class(TObject) constructor dep_00730D04; end; TD00730D04C = class of TD00730D04;
TD0089DD0C = class(TObject) constructor dep_0089DD0C; end; TD0089DD0CC = class of TD0089DD0C;
TP00731078 = class(TObject)
  constructor Create;
end;
TV00731078 = class(TP00731078)
  Pad0: array[0..$C-$4-1] of Byte;
  FC: AnsiString;
  F10: TD0072FE14;
  F14: TD00730054;
  F18: TD007308E0;
  F1C: TD00730D04;
  F20: Integer;
  F24: array[0..3] of TD0089DD0C;
  constructor Create;
end;
var dep_0072E5FC: TD0072FE14C; dep_0072E808: TD00730054C; dep_0072EAAC: TD007308E0C;
  dep_0072ED70: TD00730D04C; dep_0072EF20: TD0089DD0CC;
implementation
constructor TD0072FE14.dep_0072FE14; begin end;
constructor TD00730054.dep_00730054; begin end;
constructor TD007308E0.dep_007308E0; begin end;
constructor TD00730D04.dep_00730D04; begin end;
constructor TD0089DD0C.dep_0089DD0C; begin end;
constructor TP00731078.Create; begin end;
constructor TV00731078.Create;
var I: Byte;
begin
  inherited Create;
  FC := '';
  F10 := dep_0072E5FC.dep_0072FE14;
  F14 := dep_0072E808.dep_00730054;
  F18 := dep_0072EAAC.dep_007308E0;
  F1C := dep_0072ED70.dep_00730D04;
  for I := 0 to 3 do
    F24[I] := dep_0072EF20.dep_0089DD0C;
end;
end.
