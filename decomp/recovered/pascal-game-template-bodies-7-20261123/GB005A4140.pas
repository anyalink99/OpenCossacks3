unit GB005A4140;
interface
type
TV005A4140 = class;
TW005A4140 = class;
TV005A4140 = class(TObject) Pad0: array[0..7] of Byte; FX: TW005A4140; FName: AnsiString; procedure sub_005A4140(const Value: AnsiString); end;
TW005A4140 = class(TObject) Pad0: array[0..75] of Byte; FS: AnsiString;  end;
implementation
procedure TV005A4140.sub_005A4140(const Value: AnsiString);
begin FName := Value; FX.FS := Value; end;
end.
