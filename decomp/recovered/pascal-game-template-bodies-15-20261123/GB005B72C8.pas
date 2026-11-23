unit GB005B72C8;
interface
type
TW005B72C8_0 = class;
TV005B72C8 = class;
TW005B72C8_0 = class(TObject) Pad0: array[0..3] of Byte; F8: AnsiString;  end;
TV005B72C8 = class(TObject) Pad0: array[0..27] of Byte; F20: TW005B72C8_0; Pad1: array[0..95] of Byte; F84: AnsiString; procedure sub_005B72C8(const A: AnsiString); end;
implementation
procedure TV005B72C8.sub_005B72C8(const A: AnsiString);
begin F20.F8 := A; F84 := A; end;
end.
