unit GB005E252C;
interface
type
TV005E252C = class;
TV005E252C = class(TObject) Pad0: array[0..55] of Byte; FS: AnsiString; procedure dep_005E2470(const S: AnsiString; K: Byte); procedure sub_005E252C; end;
implementation
procedure TV005E252C.dep_005E2470(const S: AnsiString; K: Byte);
begin end;
procedure TV005E252C.sub_005E252C;
begin if FS <> '' then dep_005E2470(FS, 7); end;
end.
