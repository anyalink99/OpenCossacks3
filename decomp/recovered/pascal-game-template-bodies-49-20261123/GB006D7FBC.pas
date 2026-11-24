unit GB006D7FBC;
interface
type
TV006D7FBC = class;
TW006D7FBC_1 = class;
TW006D7FBC_2 = class;
TW006D7FBC_3 = class;
TW006D7FBC_4 = class;
TW006D7FBC_5 = class;
TW006D7FBC_6 = class;
TW006D7FBC_7 = class;
TV006D7FBC = class(TObject)
  Pad0: array[0..11] of Byte;
  F10: TW006D7FBC_3;
  F14: Integer;
  procedure sub_006D7FBC(var A: AnsiString);
end;
TW006D7FBC_1 = class(TObject)
  Pad0: array[0..47] of Byte;
  F34: TW006D7FBC_2;
end;
TW006D7FBC_2 = class(TObject)
  function dep_00425DDC: Integer;
  function dep_004F0BE4(P0: Integer): TW006D7FBC_5;
end;
TW006D7FBC_3 = class(TObject)
  Pad0: array[0..183] of Byte;
  FBC: TW006D7FBC_1;
end;
TW006D7FBC_4 = class(TObject)
  Pad0: array[0..63] of Byte;
  F44: TW006D7FBC_7;
end;
TW006D7FBC_5 = class(TObject)
  Pad0: array[0..11] of Byte;
  F10: AnsiString;
  Pad1: array[0..3] of Byte;
  F18: TW006D7FBC_4;
end;
TW006D7FBC_6 = class(TObject)
  Pad0: array[0..55] of Byte;
  F3C: AnsiString;
end;
TW006D7FBC_7 = class(TObject)
  Pad0: array[0..19] of Byte;
  F18: TW006D7FBC_6;
end;
implementation
function TW006D7FBC_2.dep_00425DDC: Integer;
begin Result := 0; end;
function TW006D7FBC_2.dep_004F0BE4(P0: Integer): TW006D7FBC_5;
begin Result := nil; end;
procedure TV006D7FBC.sub_006D7FBC(var A: AnsiString);
var L0: Integer;
begin
  L0 := F14;
  if (L0 >= 0) and (L0 < F10.FBC.F34.dep_00425DDC) then begin
if F10.FBC.F34.dep_004F0BE4(F14).F18.F44 = nil then begin
A := F10.FBC.F34.dep_004F0BE4(F14).F10;
end else begin
A := F10.FBC.F34.dep_004F0BE4(F14).F18.F44.F18.F3C;
end;
end else begin
A := '';
end;
end;
end.
