unit GB005E2514;
interface
type
TV005E2514 = class;
TV005E2514 = class(TObject) Pad0: array[0..51] of Byte; FS: AnsiString; procedure dep_005E2470(const S: AnsiString; K: Byte); procedure sub_005E2514; end;
implementation
procedure TV005E2514.dep_005E2470(const S: AnsiString; K: Byte);
begin end;
procedure TV005E2514.sub_005E2514;
begin if FS <> '' then dep_005E2470(FS, 4); end;
end.
