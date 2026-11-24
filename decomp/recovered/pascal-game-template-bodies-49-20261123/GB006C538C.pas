unit GB006C538C;
interface
type
TW006C538C_0 = class;
TW006C538C_1 = class;
TW006C538C_2 = class;
TW006C538C_0 = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: TW006C538C_2;
  Pad1: array[0..19] of Byte;
  F20: AnsiString;
end;
TW006C538C_1 = class(TObject)
  Pad0: array[0..75] of Byte;
  F50: TW006C538C_0;
end;
TW006C538C_2 = class(TObject)
  Pad0: array[0..15] of Byte;
  F14: AnsiString;
  function dep_00864888: Boolean;
end;
TV006C538C = class(TObject) procedure sub_006C538C(A: Integer; B: Integer; var S0: AnsiString); end;
function dep_00705944: TW006C538C_1;
implementation
function TW006C538C_2.dep_00864888: Boolean;
begin Result := False; end;
function dep_00705944: TW006C538C_1;
begin Result := nil; end;
procedure TV006C538C.sub_006C538C(A: Integer; B: Integer; var S0: AnsiString);
begin
  if (dep_00705944.F50.F8 = nil) or (not dep_00705944.F50.F8.dep_00864888) then begin
S0 := dep_00705944.F50.F20;
end else begin
S0 := dep_00705944.F50.F8.F14;
end;
end;
end.
