unit GB006160D8;
interface
type
TV006160D8 = class;
TW006160D8_1 = class;
TW006160D8_2 = class;
TV006160D8 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: AnsiString;
  F10: Integer;
  function dep_006160C4: TW006160D8_1;
  procedure sub_006160D8(const A: AnsiString);
end;
TW006160D8_1 = class(TObject)
  Pad0: array[0..19] of Byte;
  F18: TW006160D8_2;
end;
TW006160D8_2 = class(TObject)
  function dep_00865338(const P0: AnsiString): Integer;
end;
implementation
function TV006160D8.dep_006160C4: TW006160D8_1;
begin Result := nil; end;
function TW006160D8_2.dep_00865338(const P0: AnsiString): Integer;
begin Result := 0; end;
procedure TV006160D8.sub_006160D8(const A: AnsiString);
begin
  FC := A;
  if Pointer(dep_006160C4) <> nil then begin
F10 := dep_006160C4.F18.dep_00865338(FC);
Exit;
end;
  F10 := -1;
end;
end.
