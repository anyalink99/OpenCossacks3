unit GB006007DC;
interface
type
TW006007DC_0 = class;
TW006007DC_1 = class;
TW006007DC_2 = class;
TW006007DC_0 = class(TObject)
  Pad0: array[0..295] of Byte;
  F12C: AnsiString;
end;
TW006007DC_1 = class(TObject)
  Pad0: array[0..75] of Byte;
  F50: TW006007DC_0;
end;
TW006007DC_2 = class(TObject)
  Pad0: array[0..71] of Byte;
  F4C: TW006007DC_1;
end;
TV006007DC = class(TObject) procedure sub_006007DC(A: Integer; B: Integer; var S0: AnsiString); end;
function dep_00705944: TW006007DC_2;
implementation
function dep_00705944: TW006007DC_2;
begin Result := nil; end;
procedure TV006007DC.sub_006007DC(A: Integer; B: Integer; var S0: AnsiString);
begin
  S0 := dep_00705944.F4C.F50.F12C;
end;
end.
