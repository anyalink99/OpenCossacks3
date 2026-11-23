unit GB0057DC54;
interface
type
TV0057DC54 = class;
TV0057DC54 = class(TObject) Pad0: array[0..3] of Byte; FS: AnsiString; Pad1: array[0..19] of Byte; FX: Integer; procedure sub_0057DC54(const S: AnsiString); end;
implementation
procedure TV0057DC54.sub_0057DC54(const S: AnsiString);
begin FS := S; FX := 0; end;
end.
