unit GB006D2BE8;
interface
type
TV006D2BE8 = class;
TW006D2BE8_1 = class;
TW006D2BE8_2 = class;
TV006D2BE8 = class(TObject)
  Pad0: array[0..15] of Byte;
  F14: AnsiString;
  F18: Integer;
  function dep_006D2B98: TW006D2BE8_1;
  procedure sub_006D2BE8(const A: AnsiString);
end;
TW006D2BE8_1 = class(TObject)
  Pad0: array[0..47] of Byte;
  F34: TW006D2BE8_2;
end;
TW006D2BE8_2 = class(TObject)
  function dep_004F0D48(const P0: AnsiString): Integer;
end;
implementation
function TV006D2BE8.dep_006D2B98: TW006D2BE8_1;
begin Result := nil; end;
function TW006D2BE8_2.dep_004F0D48(const P0: AnsiString): Integer;
begin Result := 0; end;
procedure TV006D2BE8.sub_006D2BE8(const A: AnsiString);
var L0: TW006D2BE8_1;
begin
  F14 := A;
  L0 := dep_006D2B98;
  if L0 <> nil then begin
F18 := L0.F34.dep_004F0D48(F14);
Exit;
end;
  F18 := 0;
end;
end.
