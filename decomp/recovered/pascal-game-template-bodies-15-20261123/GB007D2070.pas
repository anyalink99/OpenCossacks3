unit GB007D2070;
interface
type
TV007D2070 = class;
TV007D2070 = class(TObject) Pad0: array[0..87] of Byte; F5C: AnsiString; Pad1: array[0..11] of Byte; F6C: Integer; procedure sub_007D2070(const A: AnsiString); end;
implementation
procedure TV007D2070.sub_007D2070(const A: AnsiString);
begin F6C := -1; F5C := A; end;
end.
