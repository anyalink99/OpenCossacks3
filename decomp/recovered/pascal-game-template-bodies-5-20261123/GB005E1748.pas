unit GB005E1748;
interface
type
TV005E1748 = class;
TV005E1748 = class(TObject) Pad0: array[0..39] of Byte; FS: AnsiString; procedure dep_005E16F4(const S: AnsiString; K: Byte); procedure sub_005E1748; end;
implementation
procedure TV005E1748.dep_005E16F4(const S: AnsiString; K: Byte);
begin end;
procedure TV005E1748.sub_005E1748;
begin if FS <> '' then dep_005E16F4(FS, 3); end;
end.
