unit GB005E1778;
interface
type
TV005E1778 = class;
TV005E1778 = class(TObject) Pad0: array[0..83] of Byte; FS: AnsiString; procedure dep_005E16F4(const S: AnsiString; K: Byte); procedure sub_005E1778; end;
implementation
procedure TV005E1778.dep_005E16F4(const S: AnsiString; K: Byte);
begin end;
procedure TV005E1778.sub_005E1778;
begin if FS <> '' then dep_005E16F4(FS, 6); end;
end.
