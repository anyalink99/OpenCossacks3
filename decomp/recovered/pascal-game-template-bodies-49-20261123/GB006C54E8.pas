unit GB006C54E8;
interface
type
TW006C54E8_0 = class;
TW006C54E8_0 = class(TObject)
  F4: AnsiString;
end;
TV006C54E8 = class(TObject) procedure sub_006C54E8(A: Integer; B: Integer; S0: TW006C54E8_0; var S1: AnsiString); end;
implementation
procedure TV006C54E8.sub_006C54E8(A: Integer; B: Integer; S0: TW006C54E8_0; var S1: AnsiString);
begin
  if S0 <> nil then begin
S1 := S0.F4;
end else begin
S1 := '';
end;
end;
end.
