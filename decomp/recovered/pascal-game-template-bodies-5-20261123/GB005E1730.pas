unit GB005E1730;
interface
type
TV005E1730 = class;
TV005E1730 = class(TObject) Pad0: array[0..35] of Byte; FS: AnsiString; procedure dep_005E16F4(const S: AnsiString; K: Byte); procedure sub_005E1730; end;
implementation
procedure TV005E1730.dep_005E16F4(const S: AnsiString; K: Byte);
begin end;
procedure TV005E1730.sub_005E1730;
begin if FS <> '' then dep_005E16F4(FS, 2); end;
end.
