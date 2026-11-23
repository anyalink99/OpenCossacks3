unit GB005B5664;
interface
type
TW005B5664_0 = class;
TV005B5664 = class;
TW005B5664_0 = class(TObject) Pad0: array[0..3] of Byte; F8: AnsiString;  end;
TV005B5664 = class(TObject) Pad0: array[0..31] of Byte; F24: TW005B5664_0; procedure dep_005BAC08; procedure sub_005B5664(const A: AnsiString); end;
implementation
procedure TV005B5664.dep_005BAC08;
begin end;
procedure TV005B5664.sub_005B5664(const A: AnsiString);
begin F24.F8 := A; dep_005BAC08; end;
end.
