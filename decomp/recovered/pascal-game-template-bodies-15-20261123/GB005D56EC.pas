unit GB005D56EC;
interface
type
TV005D56EC = class;
TV005D56EC = class(TObject) Pad0: array[0..151] of Byte; F9C: AnsiString; FA0: Integer; procedure sub_005D56EC(const A: AnsiString); end;
implementation
procedure TV005D56EC.sub_005D56EC(const A: AnsiString);
begin F9C := A; FA0 := 0; end;
end.
