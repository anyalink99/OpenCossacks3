unit GB005E1760;
interface
type
TV005E1760 = class;
TV005E1760 = class(TObject) Pad0: array[0..83] of Byte; FS: AnsiString; procedure dep_005E16F4(const S: AnsiString; K: Byte); procedure sub_005E1760; end;
implementation
procedure TV005E1760.dep_005E16F4(const S: AnsiString; K: Byte);
begin end;
procedure TV005E1760.sub_005E1760;
begin if FS <> '' then dep_005E16F4(FS, 5); end;
end.
