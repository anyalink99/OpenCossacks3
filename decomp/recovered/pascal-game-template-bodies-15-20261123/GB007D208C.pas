unit GB007D208C;
interface
type
TV007D208C = class;
TV007D208C = class(TObject) Pad0: array[0..107] of Byte; F70: Integer; F74: AnsiString; procedure sub_007D208C(const A: AnsiString); end;
implementation
procedure TV007D208C.sub_007D208C(const A: AnsiString);
begin F70 := -1; F74 := A; end;
end.
